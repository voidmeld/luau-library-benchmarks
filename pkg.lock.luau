return {
  version = 5,
  dependencies = {
    compose = "compose@3747c897ca82b1a744e0b5f8e384fc8dce0f52ad",
    execute = "execute@cebdffa21029a2b452b30c5d95391028150e491d",
    facet = "facet@dd4309df7aed142f5dc7c90332c365e0512c585c",
    verify = "verify@2e8cedeb260dd61d29b6f4be51a5fc250254e80b",
  },
  packages = {
    ["compose@3747c897ca82b1a744e0b5f8e384fc8dce0f52ad"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@67828d2aba276e0297998f66fa235f3dadbaeddd8ade3793fd09baa3c12f9809/.",
      name = "compose",
      rev = "3747c897ca82b1a744e0b5f8e384fc8dce0f52ad",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.8.1"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@c5cbaa9865c08f57239d1d170e3efde8c7aa9149ad95739c00d804592ff6821b/.",
      name = "compose",
      rev = "v0.8.1",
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
    ["facet@dd4309df7aed142f5dc7c90332c365e0512c585c"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@3617fc4c693e74f1ea02c196ef6cf4f2eaeb0df49ef148337e4d8ef9a61a9139/src",
      name = "facet",
      rev = "dd4309df7aed142f5dc7c90332c365e0512c585c",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.8.1",
      },
    },
    ["verify@2e8cedeb260dd61d29b6f4be51a5fc250254e80b"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@30a7c3a98986d9f51557a1a68a3363a610dec1a29d861b8412d5c8a73811dba7/.",
      name = "verify",
      rev = "2e8cedeb260dd61d29b6f4be51a5fc250254e80b",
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
