#!/bin/bash
BASTION_IP=$(ansible-inventory -i aws_ec2.yaml --host 184.73.95.121 2>/dev/null | grep -oE "\b([0-9]{1,3}\.){3}[0-9]{1,3}\b" | head -n 1)

if [ -z "$BASTION_IP" ]; then
    BASTION_IP=$(ansible-inventory -i aws_ec2.yaml --list 2>/dev/null | jq -r '.bastion.hosts[0]' 2>/dev/null)
fi

exec ssh -i ~/abdo-key -W "$1:$2" -q "ubuntu@$BASTION_IP"
