# Sota Connect 1.9.1 для NixOS

Работает на x86_64 и aarch64. Флейки и git не нужны: пакет скачивает
официальный `.deb` с sotacdn.com, ссылки и хеши зафиксированы в `sources.nix`.

1. Распаковать архив в `/etc/nixos`:

       sudo tar -xzf sota-connect-nix.tar.gz -C /etc/nixos

   Появится папка `/etc/nixos/sota-connect-nix`.

2. В `/etc/nixos/configuration.nix` добавить (вместо `alina` — своё имя
   пользователя):

       imports = [ ./sota-connect-nix ];   # если imports уже есть — дописать в список
       nixpkgs.config.allowUnfree = true;
       services.sota-connect = {
         enable = true;
         users = [ "alina" ];
       };

3. Применить:

       sudo nixos-rebuild switch

4. Выйти из сеанса и войти снова (без этого не будет доступа к туннелю).
   «Sota Connect» появится в меню приложений.

Проверить службу: `systemctl status sota-connect`, логи —
`journalctl -u sota-connect -b`.

Обновление: взять архив новой версии, распаковать поверх папки
`sota-connect-nix` и снова `sudo nixos-rebuild switch`.

Удалить: убрать эти строки из configuration.nix и снова
`sudo nixos-rebuild switch`.
