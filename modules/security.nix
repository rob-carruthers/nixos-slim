{
  users.mutableUsers = true;
  users.users.root = {
    hashedPassword = "!";
  };
  security.sudo.enable = true;
}
