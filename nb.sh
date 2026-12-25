set -e
D=${VERCEL_PROJECT_PRODUCTION_URL}
N=https://tapwachat.com/r/nb
for f in *.html; do sed -i -e "s#https://w.app/newbook\"\\]#$N\"]#g" -e "s#https://w.app/newbook#$N?s=$D#g" "$f"; done
if grep -q 'w.app/newbook' *.html; then echo NEWBOOK-LEFT; exit 1; fi
rm -f nb.sh
echo NB-OK $D
