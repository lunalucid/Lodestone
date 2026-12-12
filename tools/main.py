import argparse
import subprocess, sys
from pathlib import Path
import parser as p
import util as u

versions = u.PROJECT_IDS.keys()

PROCESSES = [
  'locales.py',
  'pins.py'
]

PER_VERSION_PROCESSES = [
  'dynamicSky.py',
  'gameData.py'
]

total_processes = len(PROCESSES) + (len(PER_VERSION_PROCESSES) * len(versions))
current_process = 0

for version in versions:
  csv_path = Path('csv') / version
  with open(csv_path / 'files.txt', 'w', encoding='utf-8') as out:
    files = [item.name for item in csv_path.iterdir() if item.is_file()]
    out.write(f'Required files to generate the organized data by running the Python scripts:\n----------------------------------------------------------------------------\n')

    for file in files:
      if '.csv' in file:
        out.write(f'{file}\n')

for version in versions:
  print(f'Processing version: {version.title()}')
  for i, process in enumerate(PER_VERSION_PROCESSES):
    current_process += 1
    print(f'Process [{current_process}/{total_processes}]')
    subprocess.run(
      [sys.executable, process, '--target', version]
    )

for i, process in enumerate(PROCESSES):
  current_process += 1
  print(f'Process [{current_process}/{total_processes}]')
  subprocess.run(
    [sys.executable, process]
  )