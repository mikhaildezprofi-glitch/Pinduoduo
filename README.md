# Pinduoduo Cloud Collector: Emuly 2-core experiment

This repository is the workspace for a free-only Emuly experiment. The server workspace and the Android phone Codespace must both use the 2-core `basicLinux32gb` machine. No 4-core fallback is allowed.

## Scope and safeguards
- Upstream: https://github.com/codewarnab/emuly
- Source revision pinned to `fc2d5dc14abf9caae4ff6c413e023df7868299d7`.
- The upstream source is cloned into the ignored `emuly/` directory; existing workspace files are preserved.
- Target machine for each Codespace: `basicLinux32gb`, 2 cores, 8 GB RAM, 32 GB storage.
- Free-only. No paid APIs, proxies, trials that require payment details, or paid services.
- No purchases, checkout, payment, or credential collection.
- Never store passwords, OTPs, cookies, access tokens, or delivery personal data.

## Architecture

Emuly has two separate Codespaces:
1. The server/workspace Codespace created from this repository. It runs the self-hosted Emuly control server on 2 cores.
2. The Android phone Codespace created by that server. Its devcontainer must also come from a patched Emuly template repository configured for 2 cores.

The existing patch changes both the phone devcontainer's host requirements and Emuly's `PHONE_MACHINE` selection to `basicLinux32gb`. A separate patched template repository is required for the phone Codespace. The server must not use the unmodified upstream template, because upstream selects 4 cores.

## Prepare the workspace

The Codespace configuration requests 2 CPUs, 8 GB RAM and 32 GB storage, and installs Node 26 plus GitHub CLI. After creation, verify the actual machine before doing any work:

```bash
nproc
free -h
test -e /dev/kvm && ls -l /dev/kvm || echo "KVM unavailable"
```

The post-create script clones the pinned upstream source and applies the 2-core patch:

```bash
bash scripts/prepare-emuly-2core.sh
```

It also enables pnpm 12.8.1. To install server dependencies later:

```bash
cd emuly
pnpm install --frozen-lockfile
```

Do not start the server until the patched template repository is available and its repository ID and branch are known.

## Verification boundary

A successful patch check proves only that the source configuration was changed consistently. It does not prove that GitHub offers the requested 2-core machine, KVM is available, Android boots, or Pinduoduo performs acceptably on 2 cores. The Emuly maintainer reports that Android performance on 2 cores was too slow, so this is an intentional experiment, not a guaranteed supported configuration.

## Next sequence

1. Check the current free Codespaces allowance and confirm `basicLinux32gb` is selectable.
2. Create the server Codespace from this repository using exactly 2 cores.
3. Verify CPU, RAM and KVM; stop if GitHub provisions a larger machine or KVM is unavailable.
4. Prepare a separate fork/template repository containing the patched phone devcontainer and matching phone scripts.
5. Configure self-hosted Emuly to use that patched template repository.
6. Start one Android phone, measure boot time, UI responsiveness and stability, then stop it.
7. Only after the emulator test passes, proceed to manual Pinduoduo sign-in and collector integration.

Never bypass GitHub account limits, Pinduoduo anti-bot controls, TLS protections, or app security checks. Never create an order or press final purchase/checkout controls.
