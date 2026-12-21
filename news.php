<?php
require_once "common.php";

if ($session['user']['slainby']!=""){
	page_header("Du wurdest besiegt!");
		output("`\$Du wurdest in ".$session['user']['killedin']."`\$ von `%".$session['user']['slainby']."`\$ besiegt und um alles Gold beraubt, das du bei dir hattest. Das kostet dich 5% deiner Erfahrung. Meinst du nicht es ist Zeit für Rache?");
	addnav("Weiter",$REQUEST_URI);
	$session['user']['slainby']="";
	page_footer();
}else{
	
	if ($session['user']['loggedin']) checkday();


	$newsperpage=50;
		
	page_header("LoGD News");
	if ($session['user']['superuser']==3){
		output("`0<form action=\"news.php\" method='POST'>",true);
		output("[Admin] Meldung manuell eingeben? <input name='meldung' size='40'> ",true);
		output("<input type='submit' class='button' value='Eintragen'>`n`n",true);
		addnav("","news.php");
		// Beim ersten Aufruf ist noch keine Meldung abgeschickt worden.
		if (isset($_POST['meldung']) && is_string($_POST['meldung']) && $_POST['meldung'] !== ''){
$sql = "INSERT INTO news(newstext,newsdate,accountid) VALUES (?,NOW(),0)"; // Der News-Text wird als Datenwert gebunden, auch wenn er Anfuehrungszeichen enthaelt.
db_query_params($sql,array(db_unquote_legacy_input($_POST['meldung'])));
			$_POST['meldung']="";
		}
		addnav("","news.php");
	}
	if (!$session['user']['loggedin']) {
		addnav("Login", "index.php");
	} else if ($session['user']['alive']){
		addnav("Dorfplatz","village.php");
	}else{
		if($session['user']['sex'] == 1) {
			addnav("`!`bDu bist tot, Jane!`b`0");
		} else {
			addnav("`!`bDu bist tot, Jim!`b`0");
		}
		addnav("Profil","prefs.php");
		addnav("Land der Schatten","shades.php");
		addnav("Log out","login.php?op=logout");
		//addnav("News");
	}
		addnav("Über das Spiel","about.php");
	if ($session['user']['superuser']){
		addnav("Neuer Tag","newday.php");
	}
	// Ohne Offset zeigen wir die heutigen News; ungueltige Werte werden wie 0 behandelt.
	$offset = (isset($_GET['offset']) && is_scalar($_GET['offset'])) ? max(0, (int)$_GET['offset']) : 0;
	$timestamp=strtotime((0-$offset)." days");
	$sql = "SELECT count(newsid) AS c FROM news WHERE newsdate='".date("Y-m-d",$timestamp)."'";
	$result = db_query($sql);
	$row = db_fetch_assoc($result);
	$totaltoday=$row['c'];
	// Seitenzahlen beginnen bei 1; fehlt die Zahl, starten wir automatisch auf der ersten Seite.
	$requestedPage = (isset($_GET['page']) && is_scalar($_GET['page'])) ? (int)$_GET['page'] : 1;
	$pageoffset = max(0, $requestedPage - 1) * $newsperpage;
	$sql = "SELECT * FROM news WHERE newsdate='".date("Y-m-d",$timestamp)."' ORDER BY newsid DESC LIMIT $pageoffset,$newsperpage";
	$result = db_query($sql) or die(db_error(LINK));
	$date=date("D, M j, Y",$timestamp);
	
	output("`c`b`!News für $date".($totaltoday>$newsperpage?" (Meldungen ".($pageoffset+1)." - ".min($pageoffset+$newsperpage,$totaltoday)." von $totaltoday)":"")."`c`b`0");
	
	for ($i=0;$i<db_num_rows($result);$i++){
		$row = db_fetch_assoc($result);
		output("`c`2-=-`@=-=`2-=-`@=-=`2-=-`@=-=`2-=-`0`c");
		if ($session['user']['superuser']>=3){
			output("[ <a href='superuser.php?op=newsdelete&newsid=$row[newsid]&return=".URLEncode($_SERVER['REQUEST_URI'])."'>Del</a> ]&nbsp;",true);
			addnav("","superuser.php?op=newsdelete&newsid=$row[newsid]&return=".URLEncode($_SERVER['REQUEST_URI']));
		}
		output("$row[newstext]`n");
	}
	if (db_num_rows($result)==0){
		output("`c`2-=-`@=-=`2-=-`@=-=`2-=-`@=-=`2-=-`0`c");
		output("`1`b`c Es ist nichts erwähnenswertes passiert. Alles in allem bisher ein langweiliger Tag. `c`b`0");
	}
	output("`c`2-=-`@=-=`2-=-`@=-=`2-=-`@=-=`2-=-`0`c");
	if ($totaltoday>$newsperpage){
		addnav("Heutige News");
		for ($i=0;$i<$totaltoday;$i+=$newsperpage){
			addnav("Seite ".($i/$newsperpage+1),"news.php?offset=$offset&page=".($i/$newsperpage+1));
		}
		//addnav("Sonstiges");
	}
/*
	if (!$session[user][loggedin]) {
		addnav("Login", "index.php");
	} else if ($session[user][alive]){
		addnav("Dorfplatz","village.php");
	}else{
		if($session['user']['sex'] == 1) {
			addnav("`!`bDu bist tot, Jane!`b`0");
		} else {
			addnav("`!`bDu bist tot, Jim!`b`0");
		}
		addnav("Profil","prefs.php");
		addnav("Land der Schatten","shades.php");
		addnav("Log out","login.php?op=logout");
		addnav("News");
	}
*/
	addnav("Vorherige News","news.php?offset=".($offset+1));
	if ($offset>0){
		addnav("Nächste News","news.php?offset=".($offset-1));
	}
/*
	addnav("Über das Spiel","about.php");
	if ($session[user][superuser]){
		addnav("Neuer Tag","newday.php");
	}
*/

	page_footer();
}
?>
