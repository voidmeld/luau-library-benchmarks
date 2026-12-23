return {
  version = 5,
  dependencies = {
    compose = "compose@514fe5f76ba9e3133707976071f31a6dd8be5c8d",
    execute = "execute@63a03a9ce6b78fdd0bf05e90ea3679a17de442c3",
    facet = "facet@da40f6ab4c96ec7bc98150797572fb679577849b",
    verify = "verify@c038bb16d5cb24c69f630a7fa8c5834802fb7bcc",
  },
  packages = {
    ["compose@514fe5f76ba9e3133707976071f31a6dd8be5c8d"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@c3f38865eed71c932d18b54bf467d626cb14e333bf449e528cf70b68d2329216/.",
      name = "compose",
      rev = "514fe5f76ba9e3133707976071f31a6dd8be5c8d",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.10.2"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@4a89056fffea03340c0e79741e018f5c3079b86fce4dd478c37acf6166264088/.",
      name = "compose",
      rev = "v0.10.2",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@63a03a9ce6b78fdd0bf05e90ea3679a17de442c3"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@79667ce81c9b3244a85692e8a3a88f596cf6a03068edb6357712b769f3cbca39/.",
      name = "execute",
      rev = "63a03a9ce6b78fdd0bf05e90ea3679a17de442c3",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.22.3",
      },
    },
    ["facet@da40f6ab4c96ec7bc98150797572fb679577849b"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@3cfd2c9eed1cc44a1b952e55d4f9532737eddd5e858c7ef9c3f75457891d7dea/src",
      name = "facet",
      rev = "da40f6ab4c96ec7bc98150797572fb679577849b",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.10.2",
      },
    },
    ["verify@c038bb16d5cb24c69f630a7fa8c5834802fb7bcc"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@a88f2433d9478dfef3dd70a02234acb20487bf0ecb640bf8e9fdb4fb0e85bb92/.",
      name = "verify",
      rev = "c038bb16d5cb24c69f630a7fa8c5834802fb7bcc",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.22.3"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@5d9c940cba10ece4892b10abba5fb3ea9791030037ba1c18c2be02e31a845414/.",
      name = "verify",
      rev = "v0.22.3",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
