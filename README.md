# Who writes, funds and reviews fifty PLOS ONE papers?

Six XQuery programs that question 50 PubMed records, plus a test of whether two AI models could write the same queries.

![Three pages of the paper](report/preview.png)

**[Read the paper (PDF)](report/PubMed_XQuery_Paper.pdf)** (a portfolio paper, not peer reviewed)

## What I found

- Peer review took **22 to 413 days**. Thirty of the 50 papers were accepted in three to six months.
- NIH institutes awarded **52 of the 57 grants** listed.
- Two AI models wrote 12 queries. **Ten ran, and four gave a useful answer.** One silently dropped every funder outside NIH.

## The queries

| File | Question |
|---|---|
| `Q1_large_teams.xq` | Which papers had 10 or more authors? |
| `Q2_review_speed.xq` | How long did peer review take? |
| `Q3_top_mesh.xq` | Which subjects appear most? |
| `Q4_funders.xq` | Who paid for the research? |
| `Q5_study_subjects.xq` | Did it study people, animals, both or neither? |
| `Q6_html_report.xq` | Turn the XML into a web page |

The AI-written versions are in `ai_drafts/`, unedited, including the ones that fail.

## Run it

```bash
pip install -r requirements.txt
python scripts/run_queries.py --sample     # four invented records, no download
python scripts/fetch_records.py            # the 50 real records from PubMed
python scripts/run_queries.py              # results go to output/
```

The queries also run in Oxygen XML Editor with `pubmed50.xml` in the same folder.

**Your grant counts will differ from mine.** PubMed keeps updating its records. In December 2026 the same 50 papers listed 83 grants, compared with 57 in the file I used. Authors, review times and human and animal tags still matched. My original output is in `results/`.

## Credits

Records come from the [National Library of Medicine](https://www.ncbi.nlm.nih.gov/books/NBK25501/). They are downloaded, not stored here.

I wrote and tested the six queries, using Claude Sonnet and Claude Haiku as described in the paper. I also used Claude to design the paper, write the Python scripts and draft this page. Code is under the MIT License.
