"""Offline replay, with no reliance on Python assertion statements."""
import ast
from pathlib import Path
import subprocess
import sys
import json

root = Path(__file__).resolve().parent
scripts = ("verify.py","crosscheck.py","negative_controls.py")
for name in scripts+("replay.py",):
    tree = ast.parse(root.joinpath(name).read_bytes())
    for node in ast.walk(tree):
        if isinstance(node,(ast.Div,ast.Assert)) or (
            isinstance(node,ast.Constant) and type(node.value).__name__ in ("float","complex")) or (
            isinstance(node,ast.Name) and node.id in ("float","complex")):
            raise RuntimeError(name)
print("PASS exact source audit on four scripts")
for name in scripts:
    result = subprocess.run([sys.executable,"-I","-S","-O","-B",name],
                            cwd=root,check=True,stdout=subprocess.PIPE)
    print(result.stdout.decode("ascii"),end="")
obj = json.loads(root.joinpath("CERTIFICATE.json").read_bytes())
print("Order exponent, normal budget, elementary rank:",obj["order"],obj["budget"],obj["rank"])
print("Moment:",*obj["moment"],sep=" ")
print("Minimum-order strata:",len(obj["strata"]))
print("Budgets 6 through 81:",len(obj["staircase"]),"witnesses,",sum(r[6] for r in obj["staircase"]),"strata")
print("Exceptional cap exclusions:",len(obj["exclusions"]))
print("PASS")
