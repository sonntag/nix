{
  # Deliberately leaves `onActivation.cleanup` alone. Removing undeclared
  # packages is only safe on a machine whose Homebrew is fully managed here, so
  # that policy belongs to `personal`.
  den.aspects.homebrew.darwin.homebrew.enable = true;
}
