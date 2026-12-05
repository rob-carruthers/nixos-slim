{ config, lib, ... }:

let
  avatarDir = ../files/avatars;

  avatarFor =
    name:
    let
      own = avatarDir + "/${name}.png";
    in
    if builtins.pathExists own then own else avatarDir + "/default.png";

  normalUsers = lib.attrNames (lib.filterAttrs (_: u: u.isNormalUser) config.users.users);
in
{
  systemd.tmpfiles.rules = lib.concatMap (u: [
    "L+ /var/lib/AccountsService/icons/${u} - - - - ${avatarFor u}"
    "f+ /var/lib/AccountsService/users/${u} 0600 root root - [User]\\nIcon=/var/lib/AccountsService/icons/${u}\\n"
  ]) normalUsers;
}
