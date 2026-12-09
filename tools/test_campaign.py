"""Static checks for committed campaign resources; no Minecraft install required."""
import hashlib
import json
import re
import subprocess
import sys
import unittest
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
RES = TOOLS.parent / 'src/main/resources'
DATA = RES / 'data/wotw'
FUNCTIONS = DATA / 'function'


class CampaignResources(unittest.TestCase):
    def test_generator_matches_committed_assets(self):
        def snapshot():
            return {p.relative_to(RES): hashlib.sha256(p.read_bytes()).hexdigest()
                    for p in RES.rglob('*') if p.is_file()}
        before = snapshot()
        subprocess.run([sys.executable, str(TOOLS / 'generate_campaign.py')], check=True)
        self.assertEqual(before, snapshot(), 'Regenerate and commit the current resources.')

    def test_function_targets(self):
        for path in FUNCTIONS.rglob('*.mcfunction'):
            for name in re.findall(r'\bfunction wotw:([a-z0-9_/]+)', path.read_text(encoding='utf-8')):
                self.assertTrue((FUNCTIONS / f'{name}.mcfunction').is_file(), (path, name))
        load = json.loads((RES / 'data/minecraft/tags/function/load.json').read_text())
        self.assertEqual(load['values'], ['wotw:load'])

    def test_stages_are_reachable_and_persist_their_index(self):
        update = (FUNCTIONS / 'story/update.mcfunction').read_text(encoding='utf-8')
        stages = sorted((FUNCTIONS / 'story/stage').glob('*.mcfunction'))
        self.assertEqual(len(stages), 29)
        start = (FUNCTIONS / 'story/start.mcfunction').read_text()
        self.assertIn('function wotw:story/stage/00', start)
        interactions = '\n'.join(p.read_text() for p in (FUNCTIONS / 'story/interact').glob('*.mcfunction'))
        for index, path in enumerate(stages):
            self.assertEqual(path.stem, f'{index:02}')
            self.assertEqual(path.read_text(encoding='utf-8').splitlines()[0],
                             f'scoreboard players set #stage wotw1953 {index}')
            if index:
                self.assertRegex(update + '\n' + interactions,
                                 fr'#(?:old|stage) wotw1953 matches {index-1}(?: .+)? run function wotw:story/stage/{index:02}\b')
        self.assertNotIn('run function wotw:story/stage/29', update)

    def test_2005_stages_and_interaction_routes(self):
        bay = FUNCTIONS / 'bay'
        stages = sorted((bay / 'stage').glob('*.mcfunction'))
        self.assertEqual(len(stages), 40)
        control = (bay / 'update.mcfunction').read_text() + '\n'.join(
            path.read_text() for path in (bay / 'interact').glob('*.mcfunction'))
        for idx, stage in enumerate(stages):
            self.assertEqual(stage.read_text().splitlines()[0], f'scoreboard players set #stage wotw05 {idx}')
            if idx:
                self.assertIn(f'run function wotw:bay/stage/{idx:02}', control)

    def test_translations_are_complete(self):
        languages = RES / 'assets/wotw/lang'
        ru = json.loads((languages / 'ru_ru.json').read_text(encoding='utf-8'))
        en = json.loads((languages / 'en_us.json').read_text(encoding='utf-8'))
        self.assertEqual(ru.keys(), en.keys())
        for path in FUNCTIONS.rglob('*.mcfunction'):
            for key in re.findall(r'"translate":"([^"]+)"', path.read_text(encoding='utf-8')):
                self.assertIn(key, ru, path)

    def test_map_chunks_and_foundation(self):
        prepare = (FUNCTIONS / 'story/prepare.mcfunction').read_text()
        bounds = re.search(r'forceload add (-?\d+) (-?\d+) (-?\d+) (-?\d+)', prepare)
        x0, z0, x1, z1 = (int(n) // 16 for n in bounds.groups())
        self.assertLessEqual((x1-x0+1)*(z1-z0+1), 256)
        build = (FUNCTIONS / 'story/build.mcfunction').read_text()
        def check(x, z):
            self.assertTrue(x0 <= int(x)//16 <= x1 and z0 <= int(z)//16 <= z1, (x,z))
        for x, z in re.findall(r'(?:fill|setblock) (-?\d+) -?\d+ (-?\d+) ', build):
            check(x, z)
        for x, z in re.findall(r'fill -?\d+ -?\d+ -?\d+ (-?\d+) -?\d+ (-?\d+) ', build):
            check(x, z)


if __name__ == '__main__':
    unittest.main()
