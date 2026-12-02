{
  fetchFromGitHub,
  buildUBoot,
  platform ? "zynqmp",
  xlnxVersion ? "2026.2",
}:

let
  ubootVersion =
    {
      "2024.1" = "2024.01";
      "2025.1" = "2025.01";
      "2026.2" = "2026.02";
    }
    .${xlnxVersion};
in

buildUBoot {
  version = "${ubootVersion}-xilinx-v${xlnxVersion}";

  src = fetchFromGitHub {
    owner = "Xilinx";
    repo = "u-boot-xlnx";
    rev =
      {
        "2024.1" = "xlnx_rebase_v2024.01_2024.1";
        "2025.1" = "xlnx_rebase_v2025.01_2025.1";
        "2026.2" = "xilinx_v2026.2";
      }
      .${xlnxVersion};
    hash =
      {
        "2024.1" = "sha256-G6GOcazwY4A/muG2hh4pj8i9jm536kYhirrOzcn77WE=";
        "2025.1" = "sha256-RTcd7MR37E4yVGWP3RMruyKBI4tz8ex7mY1f5F2xd00=";
        "2026.2" = "sha256-F1FeS//Wzw6KZt9jGupQsUHfvIn6abAMuZGLm/fst7s=";
      }
      .${xlnxVersion};
  };

  defconfig = "xilinx_${platform}_virt_defconfig";
  extraMeta.platforms = if platform == "zynq" then [ "armv7l-linux" ] else [ "aarch64-linux" ];

  filesToInstall = [ "u-boot.elf" ];
}
