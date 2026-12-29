for $a in doc("pubmed50.xml")//PubmedArticle
let $n := count($a/MedlineCitation/Article/AuthorList/Author)
where $n >= 10
return <large-team pmid="{$a/MedlineCitation/PMID}" authors="{$n}">
  {string($a/MedlineCitation/Article/ArticleTitle)}
</large-team>
