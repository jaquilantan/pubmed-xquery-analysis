"""Download the 50 PubMed records (PMIDs 23593281 to 23593330) to queries/pubmed50.xml."""
import re
import urllib.request
from pathlib import Path

ids = ",".join(str(i) for i in range(23593281, 23593331))
url = f"https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=pubmed&retmode=xml&id={ids}"
out = Path(__file__).resolve().parents[1] / "queries" / "pubmed50.xml"
xml = urllib.request.urlopen(url, timeout=60).read()
out.write_bytes(re.sub(rb"<!DOCTYPE[^>]*>", b"", xml))      # no need to download the DTD
print("saved", out, f"({out.stat().st_size // 1024} KB)")
