# Python with PyTorch for the deep learning course. Libraries go in this list
# rather than being installed with pip. It adds to the systemPackages list in
# packages.nix, because lists set by several modules are joined.
{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.python3.withPackages (
      ps: with ps; [
        torch
        numpy
        # TODO: add the other libraries your course uses here.
      ]
    ))
  ];
}
