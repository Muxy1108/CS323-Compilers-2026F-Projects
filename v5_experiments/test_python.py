"""Run the fixed judge script with its temporary home under the experiment tree."""
import runpy
import sys
from pathlib import Path

sys.argv.pop(0)
script = Path(sys.argv[0]).resolve()
if script.name == "local_test.py":
    Path.home = classmethod(lambda cls: script.parents[1] / "target" / "test-home")
sys.path.insert(0, str(script.parent))
runpy.run_path(str(script), run_name="__main__")
