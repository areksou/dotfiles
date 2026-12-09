{
  xdg.configFile = {
    "rex/init.lua".text = ''
      rex.unbind("cmd+k")
      
      -- Send a literal Ctrl+K to the terminal (replaces `bind C-k send-prefix`)
      rex.bind("ctrl+k>ctrl+k", "pane.send_key", { key = "ctrl+k" })
      
      -- Create a new tab (tmux "window")
      rex.bind("ctrl+k>j", "client.tab.new")
      
      -- Navigate tabs
      rex.bind("ctrl+k>h", "client.tab.previous")
      rex.bind("ctrl+k>l", "client.tab.next")
      
      rex.host{ label = "gondor", endpoint = "ssh://gondor" }
      rex.host{ label = "mordor", endpoint = "ssh://mordor" }
    '';
  };
}
