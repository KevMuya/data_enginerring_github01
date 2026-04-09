#!/bin/sh
#
# The post-db-copy hook is run to switch the code to the desired tag
#
# Configure acli on local environment https://docs.acquia.com/acquia-cli/start/
# Usage:
# cd kitkat-global/scripts
# bash switch-tag.sh or ./switch-tag.sh
#

# Read tag from user
echo "Enter the tag:"
read tag

# Read environment from user
echo "Enter the environment [dev|test|prod]:"
read env

# Switch code on acquia using acli
for ((i=1;i<=17;i++));
do
    acli api:environments:code-switch "@kitkat$i.$env" $tag
done
wait
echo "Done switching code to $tag on kitkat $env environment"

# Clear drush caches
for ((i=1;i<=17;i++));
do
    # If database updates are required, run them and clear caches.
    if ! drush "@kitkat$i.$env" updatedb:status --no-interaction --format=string 2>&1 | grep -q 'No pending updates'; then
        echo ""@kitkat$i.$env": There are outstanding database updates. Running updates..."
        drush "@kitkat$i.$env" updatedb --no-interaction
        drush "@kitkat$i.$env" cache:rebuild --no-interaction
    fi
done
wait
echo "Done clearing caches on kitkat $env environment"

# Clear acquia caches
if [[ $env == 'dev' ]]; then
    echo Clearing acquia caches on dev environments
    acli api:environments:domain-clear-caches @kitkat1.dev kitkat1dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat2.dev kitkat2dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat3.dev kitkat3dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat4.dev kitkat4dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat5.dev kitkat5dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat6.dev kitkat6dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat7.dev dev-origin-kitkat.nestle.jp
    acli api:environments:domain-clear-caches @kitkat7.dev dev-origin-kitkat.nestle.jp
    acli api:environments:domain-clear-caches @kitkat8.dev kitkat8dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat9.dev kitkat9dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat10.dev kitkat10dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat11.dev kitkat11dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat12.dev kitkat12dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat13.dev kitkat13dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat14.dev kitkat14dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat15.dev kitkat15dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat16.dev kitkat16dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat17.dev kitkat17dev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatchile.dev kitkatchiledev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatperu.dev kitkatperudev.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @nestlecocoaplan.dev nestlecocoaplandev.prod.acquia-sites.com

elif [[ $env == 'test' ]]; then
    echo Clearing acquia caches on test environments
    acli api:environments:domain-clear-caches @kitkat1.test kitkat1stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat2.test kitkat2stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat3.test kitkat3stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat4.test kitkat4stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat5.test kitkat5stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat6.test kitkat6stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat7.test kitkat7stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat7.test stage-origin-kitkat.nestle.jp
    acli api:environments:domain-clear-caches @kitkat7.test staging.nestle.jp
    acli api:environments:domain-clear-caches @kitkat8.test kitkat8stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat8.test kitkat9stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat10.test kitkat10stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat11.test kitkat11stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat12.test kitkat12stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat13.test kitkat13stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat14.test kitkat14stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat15.test kitkat15stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat16.test kitkat16stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat17.test kitkat17stg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatchile.test kitkatchilestg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatperu.test kitkatperustg.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @nestlecocoaplan.test nestlecocoaplanstg.prod.acquia-sites.com

elif [[ $env == 'prod' ]]; then
    echo Clearing acquia caches on prod environments
    acli api:environments:domain-clear-caches @kitkat1.prod www.kitkat.it
    acli api:environments:domain-clear-caches @kitkat2.prod www.kitkatarabia.com
    acli api:environments:domain-clear-caches @kitkat3.prod www.kitkat.in
    acli api:environments:domain-clear-caches @kitkat4.prod www.kitkat.com.vn
    acli api:environments:domain-clear-caches @kitkat5.prod www.kitkat.com.mx
    acli api:environments:domain-clear-caches @kitkat6.prod www.kitkat.co.uk
    acli api:environments:domain-clear-caches @kitkat7.prod kitkat7.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat7.prod kitkat7.factory.kitkat.com
    acli api:environments:domain-clear-caches @kitkat7.prod www-origin-kitkat.nestle.jp
    acli api:environments:domain-clear-caches @kitkat7.prod www.nestle.jp
    acli api:environments:domain-clear-caches @kitkat8.prod www.kitkat.gr
    acli api:environments:domain-clear-caches @kitkat9.prod www.kitkat.de
    acli api:environments:domain-clear-caches @kitkat10.prod www.kitkat.co.za
    acli api:environments:domain-clear-caches @kitkat11.prod kitkat11.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat12.prod www.kitkat.co.th
    acli api:environments:domain-clear-caches @kitkat13.prod kitkat13.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat14.prod kitkat14.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat15.prod kitkat15.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat16.prod kitkat16.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkat17.prod kitkat17.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatchile.prod kitkatchile.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @kitkatperu.prod kitkatperu.prod.acquia-sites.com
    acli api:environments:domain-clear-caches @nestlecocoaplan.prod nestlecocoaplan.prod.acquia-sites.com

else
    echo Not a VALID ENVIRONMENT
fi