(: Q1. Which studies were written by large research teams
       (10 or more authors)? Largest teams first. :)
for $article in doc("pubmed50.xml")/PubmedArticleSet/PubmedArticle
let $citation := $article/MedlineCitation
let $authors  := $citation/Article/AuthorList/Author
let $size     := count($authors)
where $size >= 10
order by $size descending, $citation/PMID ascending
return
  <team pmid="{$citation/PMID}" authors="{$size}"
        firstAuthor="{$authors[1]/LastName}"
        lastAuthor="{$authors[last()]/LastName}">
    <title>{string($citation/Article/ArticleTitle)}</title>
  </team>
