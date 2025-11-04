# Puppet Masterless Lab (Ubuntu 24.04 + Proxmox)

- **3 VMs**: master (192.168.3.120), agent1 (.121), agent2 (.122)  
- **Puppet 8.10.0 agent** — masterless mode  
- **Deploys Apache + custom page**

```bash
sudo puppet apply manifests/site.pp
curl http://localhost
