# Remote access (Tailscale + SSH)

SSH into an Ubuntu machine from anywhere, without exposing it to the internet.
Replace `<placeholders>` with your own values.

## On the Linux machine

1. Install [Tailscale](https://tailscale.com/download/linux) and the SSH server, then sign in:

    ```bash
    sudo apt install openssh-server
    sudo tailscale up
    ```

1. Allow SSH through Tailscale only (assumes `ufw` is active):

    ```bash
    sudo ufw allow in on tailscale0 to any port 22 proto tcp
    ```

1. Disable key expiry for the machine in the [admin console](https://login.tailscale.com/admin/machines).

1. Print the host fingerprint, to compare on first connect:

    ```bash
    ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
    ```

## On the laptop

1. Install Tailscale and sign in with the same account.

1. Create a key if there isn't one: `ssh-keygen -t ed25519`

1. Add to `~/.ssh/config`:

    ```
    Host <nickname>
        HostName <tailscale-machine-name>
        User <linux-username>
        IdentityFile ~/.ssh/id_ed25519
    ```

1. Copy the key over, then connect:

    ```bash
    ssh-copy-id -i ~/.ssh/id_ed25519.pub <nickname>
    ssh <nickname>
    ```

    Detach from local tmux first (`Ctrl-b d`) to avoid nesting.

## Turn off password login

Only after key login works. Keep one connection open while testing.

```bash
printf 'PasswordAuthentication no\nKbdInteractiveAuthentication no\nPermitRootLogin no\n' | sudo tee /etc/ssh/sshd_config.d/10-keys-only.conf
sudo sshd -t && sudo systemctl restart ssh
```

From the laptop, this should now fail with `Permission denied (publickey)`:

```bash
ssh -o PubkeyAuthentication=no <nickname>
```

## If the laptop is lost

Remove it in the Tailscale admin console, and delete its line from `~/.ssh/authorized_keys` on the Linux machine.
