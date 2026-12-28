# Pinduoduo Cloud Collector: Emuly 2-core experiment

This repository is the experiment workspace for testing Emuly on a 2-core GitHub Codespaces machine.

## Scope and safeguards
- Upstream: https://github.com/codewarnab/emuly
- Source is cloned into a separate `emuly/` directory. Existing repository files are not overwritten.
- Upstream revision is pinned to `fc2d5dc14abf9caae4ff6c413e023df7868299d7`.
- Target machine: `basicLinux32gb`, 2 cores, 8 GB RAM, 32 GB storage.
- Free-only. No paid APIs, proxies, or services.
- No purchases, checkout, payment, or credential collection.
- Never store passwords, OTPs, cookies, access tokens, or delivery personal data here.

## Prepare the patched source
Run from this repository root in Linux with Git and Bash:

```bash
bash scripts/prepare-emuly-2core.sh
```

The script clones the pinned upstream revision, verifies the expected original settings, applies the patch, then verifies both CPU/memory declarations.

## Verification boundary
A successful script run proves only that source configuration was patched consistently. It does not prove Android boots, KVM is available, or Pinduoduo performs acceptably on 2 cores.

## Next sequence
1. Check current Codespaces free quota and whether `basicLinux32gb` is available for this repository.
2. Prepare patched Emuly source.
3. Check `nproc`, RAM, and `/dev/kvm`.
4. Start Android and measure boot time, UI responsiveness, and stability.
5. Stop the Codespace after the test and confirm persisted state.
6. Only after the emulator test passes, proceed to manual Pinduoduo sign-in and collector integration.

Never bypass GitHub account limits, Pinduoduo anti-bot controls, TLS protections, or app security checks.
