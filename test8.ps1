$h='='*54;$pc="PSConfEU";$w="Visited";$p="GitHub";$a="COVID";$v='Hannover';$n='N/A'
function p($t){'';$h;(' '*9+"$pc - "+$t.ToUpper()).PadRight(54);$h}
function g($o,$p,$d){if($o){$o.$p}else{$d}}
function s($l,$v){"{0,-21}: {1}"-f$l,$v}
$co='Country';$po='Population';$ar='Area_km2';$cu='Currency';$cm="${cu}Name";$la='Languages';$b='Edition';$ed="${b}s"
$e=@(
@{y=0;c=$v;o='Inaugural European event';a='DEU'}
@{y=1;c=$v;o='-';a='DEU'}
@{y=2;c=$v;o="Core repositories archived on $p";a='DEU'}
@{y=3;c=$v;o="Held at $v Congress Centrum";a='DEU'}
@{y=4;c='Online';o="Online due to $a-19";a=$null}
@{y=5;c='No Conf';o="No conference in 2021";a=$null}
@{y=6;c='Vienna';o="First in-person event post-$a";a='AUT'}
@{y=7;c='Prague';b='Czech Republic';o='-';a='CZE'}
@{y=8;c='Antwerp';o="Core files hosted on $pc $p";a='BEL'}
@{y=9;c='Malmo';o="Held in late June";a='SWE'}
@{y=10;c='Wiesbaden';o="10th Anniversary Edition";a='DEU'}
)
$m=foreach($c in $e.a|?{$_}|select -u){
Write-Host "Fetching: $c..." -f Cyan
$d=irm "https://restcountries.com/v3.1/alpha/$c"
$p=$d.currencies.PSObject.Properties.Name
@{a=$c;b=$d.name.common;c=$d.capital;d=[int]$d.population;e=[int]$d.area;f=$p-join', ';j=($p|%{"$_ ($($d.currencies.$_.name))"})-join', ';k=[string]($d.languages.PSObject.Properties.Value-join' / ')}
}
$r=foreach($f in $e){
$t=$m|?{$_.a-eq$f.a}
[pscustomobject]@{Year=2016+$f.y;City=$f.c;$co=if($f.b){$f.b}else{g $t b $n};Notes=$f.o;Capital=g $t c $n;$po=g $t d 0;$ar=g $t e 0;$cu=g $t f $n;$cm=g $t j $n;$la=g $t k $n}
}
p "All $ed Report"
$r|ft -a Year,City,$co,Capital,$po,$ar,$cu
$x=$r|?{$_.$co -ne $n}
$q=foreach($j in $x|group $co){
$g=$j.Group[0]
$u=$j.Group.City|select -u
[pscustomobject]@{$co=$j.Name;$ed=$j.Count;Cities=$u-join', ';$po=$g.$po;$ar=$g.$ar;$cu=$g.$cu;$cm=$g.$cm;$la=$g.$la}
}
$q=$q|sort @{E=$ed;Descending=$true},$co
p "$co Statistics"
$q|ft -a $co,$ed,Cities,$po,$ar,$cu
p "Language & $cu Details"
$q|ft -a $co,$cu,$cm,$la
p 'Edition Notes'
$r|ft -a Year,City,$co,Notes
$z=$q[0]
$o=@($r|?{$_.City -eq 'Online'}).Count
$i=@($r|?{$_.City -eq 'No Conf'}).Count
p 'SUMMARY'
s "Most $w $co" "$($z.$co) ($($z.$ed) editions)"
s "Cities $w" $z.Cities
s "Physical $ed" $x.Count
s "Online $ed" $o
s "No Conference" $i
s "Total $ed" $r.Count
s 'Unique Countries' $q.Count
$h