for $a in /PubmedArticleSet/PubmedArticle
let $major := $a/MedlineCitation/MeshHeadingList/MeshHeading
                [QualifierName/@MajorTopicYN = "Y" or DescriptorName/@MajorTopicYN = "Y"]
where exists($major)
return
  <result pmid="{$a/MedlineCitation/PMID}">
    <title>{normalize-space($a/MedlineCitation/Article/ArticleTitle)}</title>
    <majorTopics>{
      string-join(
        for $m in $major
        return concat($m/DescriptorName,
                      if ($m/QualifierName) then concat(" / ", string-join($m/QualifierName, ", ")) else ""),
        "; ")
    }</majorTopics>
    <authors>{
      string-join(
        for $au in $a/MedlineCitation/Article/AuthorList/Author
        return normalize-space(concat($au/ForeName, " ", $au/LastName)),
        ", ")
    }</authors>
  </result>
