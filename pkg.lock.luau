return {
  version = 5,
  dependencies = {
    compose = "compose@92884bcc3ccb9aa2ac170207664956acebc91e5b",
    execute = "execute@87447adfccb6c47d75445e5b93c3adcaea4e081f",
    facet = "facet@25155e5d27433cab8f70c46baf510dd514512033",
    verify = "verify@abb049b88f749aa4374045233cc0715fa70b243e",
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
    ["execute@87447adfccb6c47d75445e5b93c3adcaea4e081f"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@40b05beebfc11eb35e2e81e606adf626b196f569f48a17d6899805362d6318dc/.",
      name = "execute",
      rev = "87447adfccb6c47d75445e5b93c3adcaea4e081f",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.23.0",
      },
    },
    ["facet@25155e5d27433cab8f70c46baf510dd514512033"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@bf3870112a2055f72280c032805b02a6887ebe645e3a68ab158b60644a52bfb4/src",
      name = "facet",
      rev = "25155e5d27433cab8f70c46baf510dd514512033",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.11.0",
      },
    },
    ["verify@abb049b88f749aa4374045233cc0715fa70b243e"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@3d383d18e658a269a8c1b4fd7cf9e16ea08b24388561b6b1e8282338e41614a2/.",
      name = "verify",
      rev = "abb049b88f749aa4374045233cc0715fa70b243e",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.23.0"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@2b09d15c30186577aa07166706a9fd85e705730e0a07713d1806955a667cf48f/.",
      name = "verify",
      rev = "v0.23.0",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
