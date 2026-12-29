(: Q6. Turn pubmed50.xml into an HTML report page. :)
declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "html";
declare option output:html-version "5";
declare option output:indent "yes";

declare variable $articles := doc("pubmed50.xml")//PubmedArticle;

declare function local:date($d as element()) as xs:date {
  xs:date(string-join(($d/Year,
                       format-number(xs:integer($d/Month), "00"),
                       format-number(xs:integer($d/Day), "00")), "-"))
};

<html lang="en">
  <head>
    <meta charset="UTF-8"/>
    <title>PubMed 50 - Article Explorer</title>
    <style>
      body {{ font-family: "Segoe UI", Arial, sans-serif;
              margin: 24px 32px; color: #1f2933; }}
      h1 {{ margin: 0 0 4px; color: #0b3c5d; }}
      .sub {{ color: #52606d; margin: 0 0 14px; }}
      table {{ border-collapse: collapse; width: 100%;
              font-size: 13px; }}
      th {{ background: #0b3c5d; color: #fff; text-align: left;
            padding: 7px 9px; }}
      td {{ border-bottom: 1px solid #d9e2ec; padding: 6px 9px;
            vertical-align: top; }}
      tr:nth-child(even) td {{ background: #f5f7fa; }}
      a {{ color: #0b6fb8; text-decoration: none; }}
      .badge {{ display: inline-block; padding: 2px 8px;
                font-weight: 600; border-radius: 10px;
                white-space: nowrap; }}
      .fast {{ background: #d3f9d8; color: #1b5e20; }}
      .typical {{ background: #fff3bf; color: #7a5b00; }}
      .slow {{ background: #ffd8d8; color: #8a1c1c; }}
      .muted {{ color: #7b8794; }}
    </style>
  </head>
  <body>
    <h1>PubMed 50 &#8212; Article Explorer</h1>
    <p class="sub">{count($articles)} PLoS ONE articles &#183;
      {count($articles//Author)} authors &#183;
      {count($articles[.//GrantList])} with grant funding &#183;
      sorted by peer-review time (received &#8594; accepted)</p>
    <table>
      <tr><th>#</th><th>PMID</th><th>Title</th><th>Team</th>
          <th>Review time</th><th>Subjects</th>
          <th>Major MeSH topics</th></tr>
      {
        for $a in $articles
        let $c       := $a/MedlineCitation
        let $doi     := $a//ArticleId[@IdType = "doi"]
        let $authors := $c/Article/AuthorList/Author
        let $h       := $a/PubmedData/History
        let $days    := days-from-duration(
            local:date($h/PubMedPubDate[@PubStatus = "accepted"])
          - local:date($h/PubMedPubDate[@PubStatus = "received"]))
        let $mesh    := $c/MeshHeadingList/MeshHeading/DescriptorName
        let $major   := $c//MeshHeading[.//@MajorTopicYN = "Y"]
                          /DescriptorName
        order by $days ascending, $c/PMID
        count $rank
        return
          <tr>
            <td class="muted">{$rank}</td>
            <td><a href="https://pubmed.ncbi.nlm.nih.gov/{$c/PMID}/">{
                  string($c/PMID)}</a></td>
            <td><a href="https://doi.org/{$doi}">{
                  string($c/Article/ArticleTitle)}</a></td>
            <td>{string($authors[1]/LastName)}{
                  if (count($authors) > 1) then " et al." else ""}
                <span class="muted"> ({count($authors)})</span></td>
            <td><span class="badge {if ($days <= 90) then 'fast'
                  else if ($days <= 180) then 'typical'
                  else 'slow'}">{
                  $days} days</span></td>
            <td>{if ($mesh = "Humans" and $mesh = "Animals")
                 then "Humans + animals"
                 else if ($mesh = "Humans") then "Humans"
                 else if ($mesh = "Animals") then "Animals"
                 else "Other"}</td>
            <td>{string-join(distinct-values($major), "; ")}</td>
          </tr>
      }
    </table>
  </body>
</html>
