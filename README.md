## step 1

```
git clone https://github.com/SolomonBlevalvtaz/nixos-config ~/nixos-config
sudo cp -r ~/nixos-config/* /etc/nixos/
```
change `_module.args.username` in `/etc/nixos/configuration.nix` if needed
## step 2

```
sudo nixos-rebuild switch
```

## step 3

```
reboot
```
