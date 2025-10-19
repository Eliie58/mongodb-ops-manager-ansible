#!/bin/bash
set -e

NODES="SRVRMONGOD01 SRVRMONGOD02 SRVRMONGOD03 SRVPMONGOO01 SRVPMONGOO02 SRVPMONGOO03 SRVPMONGOW01"
for NODE in $NODES; do
  echo "Adding SSH key for $NODE..."
  sshpass -p password ssh-copy-id administrator@$NODE
done

echo "All nodes added. Launching bash..."
exec bash
