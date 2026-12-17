<?php

// 15082004

require_once "common.php";
//if (!$session[user][loggedin] && !$_GET[url]) redirect("http://home.tiscali.de/anpera/downloads/LoGD097extGER.exe");

// Die Startseite darf ohne Dateiauswahl geöffnet werden; Listenwerte werden nur als Text angenommen.
$url = (isset($_GET['url']) && is_string($_GET['url'])) ? $_GET['url'] : '';
// Gäste oder neue Spielstände besitzen diese optionalen Werte noch nicht.
$playerDonation = isset($session['user']['donation']) ? (int)$session['user']['donation'] : 0;
$playerDragonKills = isset($session['user']['dragonkills']) ? (int)$session['user']['dragonkills'] : 0;
$activeSpecial = isset($session['user']['specialinc']) ? $session['user']['specialinc'] : '';
$dir = str_replace("\\","/",dirname($url)."/");
$subdir = str_replace("\\","/",dirname($_SERVER['SCRIPT_NAME'])."/");
//echo "<pre>$url  $dir  $subdir</pre>";
$legal_dirs = array(
	$subdir."" => 1,
  $subdir."special/"  => 1
);

$illegal_files = array(
	($subdir=="//"?"/":$subdir)."dbconnect.php"=>"X",
	($subdir=="//"?"/":$subdir)."topwebvote.php"=>"X", // hide completely
	($playerDonation>500?"none":($subdir=="//"?"/":$subdir)."lodge.php")=>"Spiele und sammle 500 Donationpoints, um dieses Script zu sehen ;)",
	($subdir=="//"?"/":$subdir)."translator_de.php"=>"Hol dir lieber die vollständige Datei von <a href='http://www.anpera.net/forum/viewtopic.php?t=341' target='_blank'>hier</a>!",
	($subdir=="//"?"/":$subdir)."translator_it.php"=>"Noch nicht veröffentlicht.",
	($subdir=="//"?"/":$subdir)."source.php"=>"uh, da stehen ein paar Sachen drin, ich sag dir.... ;)",
	($subdir=="//"?"/":$subdir)."anticheat.php"=>"X",
	//($subdir=="//"?"/":$subdir)."common.php"=>"momentan wegen Tests nicht verfügbar",
	(getsetting("vendor",0)==1?($subdir=="//"?"/":$subdir)."vendor.php":"none")=>"Der Wanderhändler ist heute in der Stadt! ;)",
	($subdir=="//"?"/":$subdir)."chat.php"=>"X",
	($subdir=="//"?"/":$subdir)."translator_de(komplett).php"=>"X",
	($subdir=="//"?"/":$subdir)."test.php"=>"X",
	($playerDragonKills?"none":($subdir=="//"?"/":$subdir)."dragon.php")=>"Wenn du das Drachenskript lesen willst, schlage ich vor, du besiegst erst den Drachen!",
	($subdir=="//"?"/":$subdir)."special/alice.php"=>"Servergebunden! ein sprechender Felsen mit künstlicher Intelligenz",
	($activeSpecial=="vampire.php"?($subdir=="//"?"/":$subdir)."special/vampire.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="gladiator.php"?($subdir=="//"?"/":$subdir)."special/gladiator.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="alter.php"?($subdir=="//"?"/":$subdir)."special/alter.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="darkhorse.php"?($subdir=="//"?"/":$subdir)."special/darkhorse.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="necromancer.php"?($subdir=="//"?"/":$subdir)."special/necromancer.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="sacrificealtar.php"?($subdir=="//"?"/":$subdir)."special/sacrificealtar.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="stonehenge.php"?($subdir=="//"?"/":$subdir)."special/stonehenge.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="castle.php"?($subdir=="//"?"/":$subdir)."special/castle.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="randdragon.php"?($subdir=="//"?"/":$subdir)."special/randdragon.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="forestlake.php"?($subdir=="//"?"/":$subdir)."special/forestlake.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="remains.php"?($subdir=="//"?"/":$subdir)."special/remains.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="wannabe.php"?($subdir=="//"?"/":$subdir)."special/wannabe.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($activeSpecial=="graeultat.php"?($subdir=="//"?"/":$subdir)."special/graeultat.php":"none")=>"Du kannst diese Datei JETZT nicht lesen!",
	($subdir=="//"?"/":$subdir)."remotebackup.php"=>"X" // hide completely
);

$legal_files=array();

echo "LoGD Standardrelease steht <a href='http://sourceforge.net/projects/lotgd'>hier zum Download</a> zur Verfügung!<br><br>";
// echo "Home-Adresse dieser Version: <a href='http://www.anpera.net/logd'>anpera.net/logd</a><br>";
// echo "<b>Anfragen nach dieser Version bitte an: logd@anpera.de</b><br>";
// echo "<br><font color='#FF0000'><b>Hinweis:</b> Einige Files hier sind noch in der Entwicklung! Alle fertigen Dateien gibt es <a href='http://home.tiscali.de/anpera/downloads/LoGD097extGER.exe' target='_blank'>hier</a>!</font><br>";
echo "<h1>Zeige Source: ", htmlentities($url), "</h1>";
echo "<a href='#source'>Hier klicken für den Source,</a> ODER<br>";
echo "<b>Weitere Dateien, von denen du den Quelltext sehen kannst:</b><br>(Das Lesen des Source, um sich spielerische Vorteile zu verschaffen, ist nicht erlaubt.
 Solltest du Schwachstellen oder Fehler entdecken, bist du als Spieler verpflichtet, diese zu melden.)<ul>";
foreach ($legal_dirs as $key => $val) {
	//echo "<pre>$key</pre>";
	$skey = substr($key,strlen($subdir));
	//echo $skey." ".$key;
	if ($key==dirname($_SERVER['SCRIPT_NAME'])) $skey="";
	$d = dir("./$skey");
	// Wenn ein Verzeichnis auf dem Server nicht lesbar ist, überspringen wir es statt es weiter zu benutzen.
	if ($d === false) continue;
	if (substr($key,0,2)=="//") $key = substr($key,1);
	if ($key=="//") $key="/";
	while (false !== ($entry = $d->read())) {
			if (substr($entry,strrpos($entry,"."))==".php"){
				$zeit=filemtime("$skey$entry");
				$zeit = gmdate("d M Y",$zeit);
				$fileKey = "$key$entry";
				$fileRestriction = isset($illegal_files[$fileKey]) ? $illegal_files[$fileKey] : '';
				if ($fileRestriction!=""){
					if ($fileRestriction=="X"){
						//we're hiding the file completely.
					}else{
						echo "<li>$zeit - $skey$entry &#151; Datei kann nicht angezeigt werden: ".$fileRestriction."</li>\n";
					}
				}else{
					echo "<li>$zeit - <a href='source.php?url=$key$entry'>$skey$entry</a></li>\n";
					$legal_files["$key$entry"]=true;
				}
			}
	}
	$d->close();
}
echo "</ul>";

echo "<h1><a name='source'>Source von: ", htmlentities($url), "</a></h1>";

$page_name = substr($url,strlen($subdir)-1);
if (substr($page_name,0,1)=="/") $page_name=substr($page_name,1);
// Nur Dateien, die oben tatsächlich aufgelistet wurden, dürfen angezeigt werden.
$requestedFileIsLegal = isset($legal_files[$url]);
$requestedFileRestriction = isset($illegal_files[$url]) ? $illegal_files[$url] : '';
if ($requestedFileIsLegal){
	show_source($page_name);
}else if ($requestedFileRestriction!="" && $requestedFileRestriction!="X"){
	echo "<p>Datei kan nicht angezeigt werden: $requestedFileRestriction</p>";
}else {
	echo "<p>Datei kann nicht angezeigt werden.</p>";
}
?>
