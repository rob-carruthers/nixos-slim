{
  users.mutableUsers = false;
  users.users.root = {
    hashedPassword = "!";
  };
  security.sudo.enable = true;
}
