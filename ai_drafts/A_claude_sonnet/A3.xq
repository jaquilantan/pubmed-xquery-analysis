for $a in /PubmedArticleSet/PubmedArticle
let $grants := $a/MedlineCitation/Article/GrantList/Grant[contains(Agency, "NIH")]
where exists($grants)
return
  <fundedArticle pmid="{$a/MedlineCitation/PMID}">
    <title>{normalize-space($a/MedlineCitation/Article/ArticleTitle)}</title>
    {
      for $g in $grants
      return <grant id="{$g/GrantID}" agency="{$g/Agency}" country="{$g/Country}"/>
    }
  </fundedArticle>
