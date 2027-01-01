{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ast-grep
    hyperfine
    llama-cpp
    mise
    pi-coding-agent
    # toot pins python-dateutil<3.0, nixpkgs has 4.0.0 — same relax as nixpkgs' own fix PRs
    (toot.overrideAttrs (old: {
      pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "python-dateutil" ];
    }))
    yt-dlp
    # Build currently failing on macos
    # zf
  ];
}
