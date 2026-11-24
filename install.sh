#!/usr/bin/env bash
wget https://starship.rs/install.sh -O /tmp/install.sh
sh /tmp/install.sh --yes

echo 'eval $(starship init bash)' >> /root/.bashrc

for file in /home/*/.bashrc; do
    echo 'eval $(starship init bash)' >> $file
done

cat > /etc/starship.toml << "EOF"
[aws]
format = "\n[$symbol($profile )(\\($region\\) )(\\[$duration\\] )]($style)"

[directory]
format = "📁 [$path]($style)[$read_only]($read_only_style) "
truncation_length = 10
truncation_symbol = "…"

[hostname]
format = "💻 [$hostname]($style) "
ssh_only = false

[nix_shell]
symbol = "❄ "

[time]
disabled = false
format = "🕑 [$time]($style) "

[username]
format = "👤 [$user]($style) "
show_always = true
EOF



