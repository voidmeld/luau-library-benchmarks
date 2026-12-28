return {
  version = 5,
  dependencies = {
    compose = "compose@38c25d65a58f8894d571236a457efcaee6f2419f",
    execute = "execute@df15557918e481345081e90ac2dc64dfd2877413",
    facet = "facet@466879adf05b943fa15e183b12721f3758cf3e9a",
    verify = "verify@d391cef5bc6d25c9f5300708bb7f8b15ae869f3c",
  },
  packages = {
    ["compose@38c25d65a58f8894d571236a457efcaee6f2419f"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@a03901f45096af290b89c68face5e0c9e8c1670a77601c820693fa29dff08e91/.",
      name = "compose",
      rev = "38c25d65a58f8894d571236a457efcaee6f2419f",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.12.3"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@546604bc8ab2ee14189d03a9d2cda321b90d814d7b1016134a37b83f29b85534/.",
      name = "compose",
      rev = "v0.12.3",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@df15557918e481345081e90ac2dc64dfd2877413"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@d81427b299f9246b108e277eaf271f73a5340ecd3ef2b6256907aa7d7e183256/.",
      name = "execute",
      rev = "df15557918e481345081e90ac2dc64dfd2877413",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.25.4",
      },
    },
    ["facet@466879adf05b943fa15e183b12721f3758cf3e9a"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@ecd8b1c6b493301e9633f872ff4e70b26d6e48c840d8a82d721a531efa3215d1/src",
      name = "facet",
      rev = "466879adf05b943fa15e183b12721f3758cf3e9a",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.12.3",
      },
    },
    ["verify@d391cef5bc6d25c9f5300708bb7f8b15ae869f3c"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@ea36e5aaee4211cd3e8a6f670b0796ccd53406c790bb250b334213547d2bf9d4/.",
      name = "verify",
      rev = "d391cef5bc6d25c9f5300708bb7f8b15ae869f3c",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.25.4"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@ce1e35998049ce20a228d4fda124ebbde164442c8cc1eb82edaaf55c2b3a9dd5/.",
      name = "verify",
      rev = "v0.25.4",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
