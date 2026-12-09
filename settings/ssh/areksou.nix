{
  home.file = {
    ".ssh/config".text = ''
      Include "/Users/alexandre/.config/rex/ssh_config"
      
      # Global
      Host *
        AddKeysToAgent yes
        ServerAliveCountMax 3
        ServerAliveInterval 60
        TCPKeepAlive yes
        UseKeychain yes

      # GitHub
      Host github.com
        HostName github.com
        IdentitiesOnly yes
        IdentityFile ~/.ssh/id_github
        User git
      
      # Agent: Gondor
      Host gondor
        ForwardAgent no
        HostName localhost
        IdentitiesOnly yes
        IdentityFile ~/.ssh/id_gondor
        User gondor
      
      # Agent: Mordor
      Host mordor
        ForwardAgent no
        HostName localhost
        IdentitiesOnly yes
        IdentityFile ~/.ssh/id_mordor
        User mordor
    '';
  };
}
