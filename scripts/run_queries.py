"""Run the six queries with Saxon (XQuery 3.1) and save the output.

Usage: python scripts/run_queries.py                  uses queries/pubmed50.xml, writes to output/
       python scripts/run_queries.py --sample         uses the four invented records in sample/
"""
import shutil
import sys
import tempfile
from pathlib import Path

from saxonche import PySaxonProcessor

ROOT = Path(__file__).resolve().parents[1]
data = ROOT / ("sample/pubmed_sample.xml" if "--sample" in sys.argv else "queries/pubmed50.xml")
if not data.exists():
    sys.exit("No data yet. Run: python scripts/fetch_records.py")
out = ROOT / "output"
out.mkdir(exist_ok=True)

with tempfile.TemporaryDirectory() as tmp, PySaxonProcessor(license=False) as saxon:
    shutil.copy(data, Path(tmp) / "pubmed50.xml")          # the queries open doc("pubmed50.xml")
    for query in sorted((ROOT / "queries").glob("Q*.xq")):
        xq = saxon.new_xquery_processor()
        xq.set_query_base_uri(Path(tmp).as_uri() + "/")
        xq.set_query_content(query.read_text(encoding="utf-8"))
        result = xq.run_query_to_string()
        if result is None:
            sys.exit(f"{query.name}: no result")
        target = out / (query.stem + (".html" if "html" in query.stem else ".xml"))
        target.write_text(result, encoding="utf-8")
        print(f"{query.name:26} -> {target.relative_to(ROOT)}")
