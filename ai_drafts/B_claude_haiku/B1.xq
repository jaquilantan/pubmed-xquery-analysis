for $a in doc("pubmed50.xml")//PubmedArticle
let $year := $a/MedlineCitation/Article/Journal/JournalIssue/PubDate/Year
order by $year descending, $a/MedlineCitation/Article/ArticleTitle
return <article pmid="{$a/MedlineCitation/PMID}" year="{$year}">
  {string($a/MedlineCitation/Article/ArticleTitle)}
</article>
