{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  humanfriendly,
  configparser,
  libfdt,
  ruamel-yaml,
  pyyaml,
  anytree,
  packaging,
}:

buildPythonPackage rec {
  pname = "lopper";
  version = "1.7.0";

  src = fetchFromGitHub {
    owner = "devicetree-org";
    repo = "lopper";
    rev = "v${version}";
    hash = "sha256-BNAH6Mz8e/oa8hNH0qCNo7eKlgz7UUbcT0e5ZjYrUDc=";
  };

  propagatedBuildInputs = [
    humanfriendly
    configparser
    libfdt
    ruamel-yaml
    pyyaml
    anytree
    packaging
  ];

  pyproject = true;
  build-system = [ setuptools ];
  pythonImportsCheck = [ "lopper" ];

  doCheck = false;

  meta = with lib; {
    description = "System device tree (S-DT) processor";
    homepage = "https://static.linaro.org/connect/lvc20/presentations/LVC20-314-0.pdf";
    license = licenses.bsd3;
    maintainer = with maintainers; [ chuangzhu ];
  };
}
