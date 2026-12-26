return {
  version = 5,
  dependencies = {
    compose = "compose@92884bcc3ccb9aa2ac170207664956acebc91e5b",
    execute = "execute@264410e2c45a83b0046bdf519a328cfb2441032e",
    facet = "facet@35de254f639d5885cf13363c2cc771d9d882e76c",
    verify = "verify@a9e3aeb90be52aef29b3656957bd19b8778b7539",
  },
  packages = {
    ["compose@92884bcc3ccb9aa2ac170207664956acebc91e5b"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@eab52ba6af2ba034b3e274d5bf8bd2c17e3cb4ca4dfb0c6ec458fa3505214df0/.",
      name = "compose",
      rev = "92884bcc3ccb9aa2ac170207664956acebc91e5b",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.11.0"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@51ac5f9fbf92fc2403bc0d5676c92b5999c2920cd521c818cd5f56c3e8cfe940/.",
      name = "compose",
      rev = "v0.11.0",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@264410e2c45a83b0046bdf519a328cfb2441032e"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@359afc0525797ab0dc053be72289bc6677f2ef8ad8746a21d38c2e480c69db85/.",
      name = "execute",
      rev = "264410e2c45a83b0046bdf519a328cfb2441032e",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.25.0",
      },
    },
    ["facet@35de254f639d5885cf13363c2cc771d9d882e76c"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@f9f577f7dc5021112c0a774eca3fd30fd7496c71b8e6dd6acd871402f969c6d8/src",
      name = "facet",
      rev = "35de254f639d5885cf13363c2cc771d9d882e76c",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.11.0",
      },
    },
    ["verify@a9e3aeb90be52aef29b3656957bd19b8778b7539"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@8a456bf8daa6981a02b6736088188b54d2b8549a58539cde0cf9c3753b991417/.",
      name = "verify",
      rev = "a9e3aeb90be52aef29b3656957bd19b8778b7539",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.25.0"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@ba1d14912f54674c8558db9a31c6e701dd52ae156cd58af79fc9ba6b15df83cd/.",
      name = "verify",
      rev = "v0.25.0",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
