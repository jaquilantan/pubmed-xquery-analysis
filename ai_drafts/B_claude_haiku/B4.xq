for $d in distinct-values(//MeshHeading/DescriptorName)
let $c := count(//MeshHeading[DescriptorName = $d])
where $c >= 2
order by $c descending, $d
return <topic name="{$d}" articles="{$c}"/>
