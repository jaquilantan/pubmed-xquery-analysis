for $y in distinct-values(//PubDate/Year)
order by $y
return <year value="{$y}"
  articles="{count(//PubmedArticle[MedlineCitation/Article/Journal/JournalIssue/PubDate/Year = $y])}"/>
