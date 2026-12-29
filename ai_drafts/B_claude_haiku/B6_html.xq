declare option output:method "html";
declare option output:html-version "5";

<html>
  <head>
    <meta charset="UTF-8"/>
    <title>PubMed Export</title>
    <style>
      body {font-family: sans-serif; margin: 16px;}
      table {border-collapse: collapse;}
      th, td {border: 1px solid #999; padding: 4px 8px; text-align: left;}
    </style>
  </head>
  <body>
    <h1>PubMed Articles</h1>
    <table>
      <tr><th>PMID</th><th>Year</th><th>Title</th><th>First author</th><th>DOI</th></tr>
      {
        for $a in doc("pubmed50.xml")//PubmedArticle
        let $art := $a/MedlineCitation/Article
        order by $art/Journal/JournalIssue/PubDate/Year descending
        return
          <tr>
            <td>{string($a/MedlineCitation/PMID)}</td>
            <td>{string($art/Journal/JournalIssue/PubDate/Year)}</td>
            <td>{string($art/ArticleTitle)}</td>
            <td>{string-join(($art/AuthorList/Author[1]/ForeName, $art/AuthorList/Author[1]/LastName), " ")}</td>
            <td>{string($a/PubmedData/ArticleIdList/ArticleId[@IdType="doi"])}</td>
          </tr>
      }
    </table>
  </body>
</html>
