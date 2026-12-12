{ pkgs, ... }:
{
  services.hypridle =
  let
    lockCommand = "swaylock -fF";
    dpms = action: "hyprctl dispatch 'hl.dsp.dpms({ action = \"${action}\" })'";
    notifyCommand = "notify-send";
    noAgents = pkgs.writeShellScript "no-agents-running" ''
      export PATH=${pkgs.lib.makeBinPath [ pkgs.procps pkgs.gawk ]}:$PATH
      pgrep -x 'antigravity.*' >/dev/null && exit 1
      pgrep -a -x '\.claude-wrapped' \
        | awk '$2 ~ /(^|\/)claude$/ && $3 !~ /^(bg-|daemon)/ { found = 1 } END { exit found }'
    '';
  in
  {
    enable = true;
    package = pkgs.hypridle;
    systemdTarget = "hyprland-session.target";

    settings = {
      general = {
        lock_cmd = "${lockCommand}";

        on_unlock_cmd = "${notifyCommand} 'Welcome Back !' -t 3000";

        after_sleep_cmd = dpms "enable";
      };

      listener = [
        {
          timeout = 295;
          on-timeout = "${notifyCommand} 'Locking in 5 seconds' -t 5000";
        }
        {
          timeout = 300;
          on-timeout = "${lockCommand}";
        }
        {
          timeout = 480;
          on-timeout = "sleep 1 && ${noAgents} && ${dpms "disable"}";
          on-resume = dpms "enable";
        }
        {
          timeout = 900;
          on-timeout = "${noAgents} && systemctl suspend";
        }
      ];

    };

  };
}
