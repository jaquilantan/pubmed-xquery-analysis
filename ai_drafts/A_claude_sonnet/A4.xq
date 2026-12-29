for $j in distinct-values(/PubmedArticleSet/PubmedArticle/MedlineCitation/Article/Journal/Title)
let $articles := /PubmedArticleSet/PubmedArticle[MedlineCitation/Article/Journal/Title = $j]
order by count($articles) descending, $j
return
  <journal name="{$j}" count="{count($articles)}">{
    for $t in $articles/MedlineCitation/Article/ArticleTitle
    return <title>{normalize-space($t)}</title>
  }</journal>
