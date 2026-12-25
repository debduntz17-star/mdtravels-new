set -e
S=mdtravels.website
W=https://w.app/newbook
curl -fsSL "https://$S/" -o live.html
curl -fsSL "https://$S/logo.svg" -o logo.svg
awk '/^<!-- Google tag - locked to/{skip=1;next} skip&&/^<\/script>$/{skip=0;next} !skip' live.html > live2.html && mv live2.html live.html
sed -e "s#https://tapwachat.com/r/spsales?s=$S#__WA__#g" -e "s#https://wazap.lt/w/qp9pev#__WA__#g" -e "s#$W#__WA__#g" -e "s#$S#__DOMAIN__#g" -e "s#S=[0-9]*;#S=__LIVE__;#" live.html > tpl.html
echo "7b57ee7b231c9f93054d362be1614f19fa90b0acd3d109784bded85622c8ee91  tpl.html" | sha256sum -c
D=${VERCEL_PROJECT_PRODUCTION_URL}
O=$W
if [ "$D" = "mdtravellife.site" ]; then O="https://tapwachat.com/r/spsales?s=mdtravellife.site"; fi
sed -e "s#__WA__#$O#g" -e "s#__DOMAIN__#$D#g" -e "s#__LIVE__#$(date +%s)000#" tpl.html > index.html
test $(grep -c __ index.html) -eq 0
grep -q "https://$D/" index.html
! grep -q googletag index.html
printf 'User-agent: *\nAllow: /\n' > robots.txt
sed -i "s#https://wazap.lt/w/qp9pev#$O#g" tag-*.sh 2>/dev/null || true
if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
if grep -q wazap index.html; then echo WAZAP-LEFT; exit 1; fi
grep -q "$O" index.html
rm -f live.html tpl.html build.sh tag-*.sh
echo BUILD-OK $D
