alias bvm := build-vm
alias rvm := run-vm


name := "vynix"

build-vm:
    nixos-rebuild build-vm --flake .#{{name}}

run-vm: clean-vm
    QEMU_KERNEL_PARAMS=console=ttyS0 ./result/bin/run-{{name}}-vm --nographic; reset

clean-vm:
    rm vynix.qcow2
