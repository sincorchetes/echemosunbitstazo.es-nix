{ pkgs, lib, config, ... }:

{
  services.postgres = {
    enable = true;
    package = pkgs.postgresql_17;
    port = 5432;
    listen_addresses = "localhost";
    initialDatabases = [
      {
        "name" = "fastapi_db";
        "user" = "fastapi";
        "pass" = "fastapi_password";
      }
    ];
    initialScript = "CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\";";
  };

  languages.python = {
    enable = true;
    version = "3.14";
    venv = {
      enable = true;
      requirements = ./requirements.txt;
    };
  };

  packages = [
    pkgs.stdenv.cc.cc
  ];

  env = {
    LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";
    DATABASE_URL = "postgresql://fastapi:fastapi_password@localhost:5432/fastapi_db";
  };

  enterShell = ''
    echo "Comandos disponibles:"
    echo "  - start: Inicia el servidor FastAPI"
    echo "  - stop: Detiene el servidor FastAPI"
    echo "  - dbcon: Conecta a la base de datos"
  '';
  scripts = {
    start.exec = ''
        uvicorn main:app --host 127.0.0.1 --port 8000
    '';
    stop.exec = ''
        pkill -f "uvicorn main:app"
    '';
    dbcon.exec = ''
        psql $DATABASE_URL
    '';
  };

  dotenv.enable = true;
}
