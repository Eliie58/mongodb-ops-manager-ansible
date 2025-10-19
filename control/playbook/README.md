# Install MongoDB and Ops Manager on Prem

### 0. Validate connectivity to all hosts
```ansible-playbook -i inventory.yaml 00-conf-pretest.yaml```

### 1. Configure Hosts to run MongoDB
```ansible-playbook -i inventory.yaml 01-configure-mongodb-servers.yaml```

### 2. Install Backing DBs
```ansible-playbook -i inventory.yaml 02-install-opsmanager.yaml```

### 3. Configure Backing DBs
```ansible-playbook -i inventory.yaml 03-configure-backing-dbs.yaml --ask-vault-pass```

### 4. Install Ops Manager
```ansible-playbook -i inventory.yaml 04-install-opsmanager.yaml --ask-vault-pass```
