declare option output:method "html";
declare option output:indent "yes";

<html>
  <head>
    <meta charset="utf-8"/>
    <title>PubMed Articles</title>
    <style>
      body { font-family: Arial, sans-serif; margin: 2em; }
      table { border-collapse: collapse; width: 100%; }
      th, td { border: 1px solid #999; padding: 6px 10px; text-align: left; vertical-align: top; }
      th { background: #2c5282; color: white; }
      tr:nth-child(even) { background: #f2f2f2; }
    </style>
  </head>
  <body>
    <h1>PubMed Articles ({count(/PubmedArticleSet/PubmedArticle)} records)</h1>
    <table>
      <tr>
        <th>PMID</th><th>Title</th><th>Journal</th><th>Year</th><th>Authors</th><th>DOI</th>
      </tr>
      {
        for $a in /PubmedArticleSet/PubmedArticle
        let $c   := $a/MedlineCitation
        let $doi := $a/PubmedData/ArticleIdList/ArticleId[@IdType = "doi"]
        order by $c/Article/Journal/Title, $c/Article/ArticleTitle
        return
          <tr>
            <td>{string($c/PMID)}</td>
            <td>{normalize-space($c/Article/ArticleTitle)}</td>
            <td>{string($c/Article/Journal/Title)}</td>
            <td>{string($c/Article/Journal/JournalIssue/PubDate/Year)}</td>
            <td>{
              string-join(
                for $au in $c/Article/AuthorList/Author
                return normalize-space(concat($au/LastName, " ", $au/Initials)),
                ", ")
            }</td>
            <td>{
              if (exists($doi))
              then <a href="https://doi.org/{$doi}">{string($doi)}</a>
              else "n/a"
            }</td>
          </tr>
      }
    </table>
  </body>
</html>
