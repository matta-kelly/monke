root := justfile_directory()

# The check set: scripts/check.sh, on a machine and in checks.yml. It runs only the sets a change touches.
check:
    scripts/check.sh

# shellcheck on every script, in a pinned image, never on the host.
shellcheck_image := "docker.io/koalaman/shellcheck:v0.11.0@sha256:b9389b73c8f26f710a7171cb7d8848a34a9c1e07a7865e727c9ec4ce99f9a83f"

shellcheck:
    @podman run --rm --security-opt label=disable -v "{{root}}:/mnt" -w /mnt {{shellcheck_image}} bin/monke libexec/monke-model-fetch scripts/*.sh .tests/*.sh
