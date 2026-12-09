{
  home.file = {
    ".ssh/config".text = ''
      # Global
      Host *
        AddKeysToAgent yes
        ServerAliveCountMax 3
        ServerAliveInterval 60
        TCPKeepAlive yes
        UseKeychain no
      
      # GitHub
      Host github.com
        HostName github.com
        IdentitiesOnly yes
        IdentityFile ~/.ssh/id_github
        User git
    '';
  };
}
