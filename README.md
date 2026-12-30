command:

```
sudo nixos-rebuild switch --flake .
```

To get newer version of packages:
```
nix flake update
```

Cleanup with nh helper
```
nh clean all --keep 5 --keep-since 14d
``
