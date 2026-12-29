for $a in doc("pubmed50.xml")//PubmedArticle
let $doi := $a/PubmedData/ArticleIdList/ArticleId[@IdType="doi"]
return <article pmid="{$a/MedlineCitation/PMID}">
  {
    if (exists($doi))
    then <doi>{string($doi)}</doi>
    else <note>No DOI listed</note>
  }
</article>
