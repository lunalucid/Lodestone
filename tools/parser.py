import argparse
import util as u

parser = argparse.ArgumentParser(description='Process some CSV files.')
parser.add_argument(
  '--target',
  default='retail',
  help='Target environment (e.g., retail, forever)',
  choices=u.PROJECT_IDS.keys()
)