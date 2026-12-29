for $a in /PubmedArticleSet/PubmedArticle
let $refs := count($a/PubmedData/ReferenceList/Reference)
return
  <article pmid="{$a/MedlineCitation/PMID}">
    <title>{normalize-space($a/MedlineCitation/Article/ArticleTitle)}</title>
    <references>{$refs}</references>
    <category>{
      if ($refs = 0) then "No references listed"
      else if ($refs < 30) then "Short reference list"
      else "Well referenced"
    }</category>
  </article>
