{...}: {
  flake.modules.nixos.tts = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      handy
      wtype
      (pkgs.writeShellApplication {
        name = "handy-toggle";
        runtimeInputs = [pkgs.pulseaudio];
        text = ''
          handy --toggle-transcription
          sleep 0.1
          if pactl list source-outputs | grep -qi cpal-pulseaudio; then
            noctalia msg osd-show microphone "TTS Recording"
          else
            noctalia msg osd-show '{"icon":"microphone-off","value":"TTS Transcribing","inactive":true}'
          fi
        '';
      })
    ];
  };
}
