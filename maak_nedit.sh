\cp -f index_bew_2.html index_bew_3.html
\cp -f index_bew_1.html index_bew_2.html
\mv -f index.html index_bew_1.html

# Zet overal <br>\ achter maar haal het weg waar dat niet mag (code)
# Verander ook _NED_ en _IT_  _ND_ en _NR_ door code
cat data_orig.html | sed 's/$/<br>\\/' | sed 's/"]<br>\\/"]/' | sed 's/]);<br>\\/]);/' | sed 's/\["\\<br>\\/\["\\/' | sed 's/data.concat(\[<br>\\/data.concat([/' | sed 's/data.length;<br>\\/data.length;/' | sed 's/"],<br>\\/"],/' | sed 's/data=\[<br>\\/data=\[/' | sed 's/"]];<br>\\/"]];/' | sed 's/_NED_<br>\\/"],\["\\/' | sed 's/_IT_CHAT_<br>\\/","\\/' | sed 's/_IT_<br>\\/","\\/' | sed 's/_ND_<br>\\/\["\\/' | sed 's/_NR_<br>\\/","\\/' > data_orig_clean.html

# Verander dubbele spaties in html spaties (&nbsp;).
cat data_orig_clean.html | sed 's/^  /\&nbsp;\&nbsp;\&nbsp;/g' | sed 's/^ /\&nbsp;/g' > data.html

echo "Hiertussen mag niets komen:"
./controleer.sh
echo "Hiertussen mag niets komen:"

echo "Controleer ook met % in vi: [ en ] plus ( en ) zie begin en einde data.html"

cat nederlandsitaliano_boven.html data.html nederlandsitaliano_onder.html > index.html

aw=$(cat data.html | grep "\[\"" | wc -l)
echo "Aantal voorbeelden: $aw"

# Het aantal "," gedeeld door 2
aux=$(cat data.html | grep "\",\"" | wc -l)
res1=$(echo "scale=0;$aux/2" | bc -l)
echo "Controle          : $res1"

res12=$(echo "scale=0;$aux" | bc -l)
aw2=$(echo "scale=0;$aw*2" | bc -l)

# Het aantal voorbeelden moet gelijk zijn aan aantal "],[" plus het aantal (aan het begin van een regel) [\ 
aux1=$(cat data.html | grep '^\["\\' | wc -l)
aux2=$(cat data.html | grep '"\],\["\\' | wc -l)
res2=$(echo "scale=0;($aux2+$aux1)/1" | bc -l)
echo "Controle          : $res2"

if [ $aw2 -ne $res12 ]; then
  echo -n "ER IS EEN FOUT OPGETREDEN:"
  echo "  Aantal voorbeelden niet gelijk aan eerste controle (aw2:$aw2, res12:$res12)"
  echo "Tip: diff index.html index_bew_1.html"
fi
if [ $aw -ne $res2 ]; then
  echo -n "ER IS EEN FOUT OPGETREDEN:"
  echo "  Aantal voorbeelden niet gelijk aan tweede controle (aw:$aw, res2:$res2)"
  echo "Tip: diff index.html index_bew_1.html"
fi
res22=$(echo "scale=0;$res2*2" | bc -l)
if [ $res12 -ne $res22 ]; then
  echo -n "ER IS EEN FOUT OPGETREDEN:"
  echo "  De controles zijn niet gelijk (res12:$res12, res22:$res22)"
  echo "Tip: diff index.html index_bew_1.html"
fi

hnc=$(tail -20 nederlandsitaliano_onder.html | grep "hoogste_nummer=" | sed 's/  hoogste_nummer=//' | sed 's/;//')
hnd=$(tail -5 data_orig.html | head -1)
if [ "$hnc" -ne "$hnd" ]; then
  echo "ER IS WAARSCHIJNLIJK EEN FOUT OPGETREDEN:"
  echo "  Hoogste nummer in code ($hnc) is niet gelijk aan hoogste nummer in data ($hnd)"
fi

\rm -r data.html
