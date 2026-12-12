{
  den.aspects.fli-mcp.homeManager = {pkgs, ...}: {
    programs.mcp.servers.fli = {
      command = "${pkgs.uv}/bin/uvx";
      args = ["--from" "flights" "fli-mcp"];
    };
  };
}
