return {
  version = 5,
  dependencies = {
    compose = "compose@1621d12813d6f78ab6d1e483099d14a3523e513d",
    execute = "execute@cebdffa21029a2b452b30c5d95391028150e491d",
    facet = "facet@e3d2ea29a10c99e6c6a52a3df9d31dc93e7f7690",
    verify = "verify@db6eab2a92ee20f5ecd9c33d9dc84e8a8795e131",
  },
  packages = {
    ["compose@1621d12813d6f78ab6d1e483099d14a3523e513d"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@7bfac0428daec350c2ce818313c1f07a92b91dcff9cdf5325cb800d52bc94b07/.",
      name = "compose",
      rev = "1621d12813d6f78ab6d1e483099d14a3523e513d",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.8.12"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@39fd93d1d086c48d7aeac26b3f3f0e96f9861d6c7b00a7df70abf093f2a57871/.",
      name = "compose",
      rev = "v0.8.12",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@cebdffa21029a2b452b30c5d95391028150e491d"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@8ac5af2edd528d5133f203907d3da20cd593d3160afdb4d31a30a540ee77cd30/.",
      name = "execute",
      rev = "cebdffa21029a2b452b30c5d95391028150e491d",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@df26a386e0f40501dd030821542486537af9ac94",
      },
    },
    ["facet@e3d2ea29a10c99e6c6a52a3df9d31dc93e7f7690"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@ab257c5cce0a2c999bbf1348c1683d7bf5031a92ab89b7fbf0d9a902c8d46096/src",
      name = "facet",
      rev = "e3d2ea29a10c99e6c6a52a3df9d31dc93e7f7690",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.8.12",
      },
    },
    ["verify@db6eab2a92ee20f5ecd9c33d9dc84e8a8795e131"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@98898b426baf2caa8685b39652ead98bb3be0dc29cd95a4ebf0aaaf2a999c15d/.",
      name = "verify",
      rev = "db6eab2a92ee20f5ecd9c33d9dc84e8a8795e131",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@df26a386e0f40501dd030821542486537af9ac94"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@0f7aa5fb17cecd258ba83526fc4e044090890bb8525d68e465331e30e3723407/.",
      name = "verify",
      rev = "df26a386e0f40501dd030821542486537af9ac94",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
