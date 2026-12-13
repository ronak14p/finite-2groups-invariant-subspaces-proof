"""Use the same check functions as the command lines, caching only clean derivations."""
from copy import deepcopy
import json
from pathlib import Path
import runpy

def exercise():
    engines = []
    good = json.loads(Path("CERTIFICATE.json").read_bytes())
    for path in ("verify.py","crosscheck.py"):
        namespace = runpy.run_path(path)
        expected = namespace["derive"]()
        test = namespace["check"]
        test(good,expected)
        engines.append((test,expected))
    changes = [
        ("ambient dimension",("parameters",0,0),-1),
        ("paired coordinates",("parameters",0,1),-1),
        ("drop symmetric coordinate",("parameters",0,2),-1),
        ("forbidden dimension",("parameters",0,3),1),
        ("omit outer involution",("order",),-1),
        ("normal ceiling",("budget",),-1),
        ("erase strict violation",("rank",),-1),
        ("axis dimension",("strata",9,0),-1),
        ("nilpotent rank",("strata",4,1),1),
        ("flag multiplicity",("strata",7,2),1),
        ("lose axis correction",("strata",9,3),2),
        ("symmetric rank",("strata",4,4),-1),
        ("zero-rank exponent",("strata",0,5),1),
        ("moment numerator",("moment",0),1),
        ("moment denominator",("moment",1),-1),
        ("equality deemed feasible",("impossible",0,3,1),1),
        ("exception at seven",("staircase",1,3),-1),
        ("exception at nine",("staircase",3,1),1),
        ("rounded envelope",("staircase",15,5),1),
        ("missing finite stratum",("staircase",-1,6),-1),
        ("dyadic floor",("staircase",2,7),1),
        ("tail boundary",("tail",0,2),-2),
        ("parity loss",("tail",3,3),1),
        ("missed cap exclusion",("exclusions",-1,3),-1),
        ("symmetric improvement",("staircase",17,3),-2)]
    for label,keys,delta in changes:
        bad = deepcopy(good)
        target = bad
        for key in keys[:-1]:
            target = target[key]
        target[keys[-1]] += delta
        for test,expected in engines:
            try:
                test(bad,expected)
            except ValueError:
                continue
            raise RuntimeError("accepted "+label)
        print("REJECT both | "+label)
    print("PASS",len(changes),"mutations per verifier")
if __name__ == "__main__":
    exercise()
