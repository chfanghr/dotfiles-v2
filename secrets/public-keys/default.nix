let
  inherit
    (builtins)
    readDir
    readFile
    substring
    stringLength
    filter
    removeAttrs
    listToAttrs
    attrNames
    attrValues
    mapAttrs
    toString
    ;

  # Utils stolen from https://github.com/nix-community/nixpkgs.lib/tree/master
  filterAttrs = pred: set:
    removeAttrs set (filter (name: !pred name set.${name})
      (attrNames set));
  hasSuffix = suf: str: let
    sufLen = stringLength suf;
    sLen = stringLength str;
  in
    suf == substring (sLen - sufLen) sufLen str;
  nameValuePair = name: value: {inherit name value;};
  mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
  mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
  removeSuffix = suf: str: let
    sufLen = stringLength suf;
    strLen = stringLength str;
  in
    if sufLen <= strLen && suf == substring (strLen - sufLen) sufLen str
    then substring 0 (strLen - sufLen) str
    else str;

  pubkeyFileSuffix = ".pub";

  pwd = toString ./.;

  allFiles = readDir pwd;
  pubkeyFiles = filterAttrs (name: fileType: hasSuffix pubkeyFileSuffix name && fileType == "regular") allFiles;
in
  mapAttrs' (name: _: nameValuePair (removeSuffix pubkeyFileSuffix name) (readFile "${pwd}/${name}")) pubkeyFiles
