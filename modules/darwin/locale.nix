{
  flake.modules.darwin.locale =
    { config, ... }:
    {
      time.timeZone = config.profile.locale.timezone;
    };
}
