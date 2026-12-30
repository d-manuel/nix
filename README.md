command:

```
sudo nixos-rebuild switch --flake .
```

To get newer version of packages:
```
nix flake update
```




`nh os switch .`	Build and activate configuration (in current config dir)
`nh os test .`	Activate temporarily, without making it the boot default
`nh os boot .`	Build and make the configuration active at next boot
`nh os build .`	Build without activating
`nh os switch --update .`	Update flake inputs, then switch
`nh os build --dry .` Preview what would be built
`nh clean all`	Clean old generations and store garbage
`nh info`	List generations
`nh clean all --keep 5 --keep-since 14d` Useful Cleanup (also --dry available)
`nh search firefox` search for packages. 
`nh os rollback` rollback one generations
`nh os rollback --to 42` rollback to generation 42
