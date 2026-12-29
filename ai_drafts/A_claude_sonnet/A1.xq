for $a in /PubmedArticleSet/PubmedArticle
let $title   := normalize-space($a/MedlineCitation/Article/ArticleTitle)
let $year    := $a/MedlineCitation/Article/Journal/JournalIssue/PubDate/Year/string()
let $nAuth   := count($a/MedlineCitation/Article/AuthorList/Author)
order by $nAuth descending, $title ascending
return
  <article pmid="{$a/MedlineCitation/PMID}">
    <title>{$title}</title>
    <year>{$year}</year>
    <authorCount>{$nAuth}</authorCount>
  </article>
