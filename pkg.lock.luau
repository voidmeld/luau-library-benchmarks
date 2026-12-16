return {
  version = 5,
  dependencies = {
    compose = "compose@9080ca951e0e0fe73a7e5f2b94934f369dee8640",
    execute = "execute@cebdffa21029a2b452b30c5d95391028150e491d",
    facet = "facet@11faa4374b0e17e6c103801538f1781cae0168d3",
    verify = "verify@2e8cedeb260dd61d29b6f4be51a5fc250254e80b",
  },
  packages = {
    ["compose@9080ca951e0e0fe73a7e5f2b94934f369dee8640"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@379cb43d23241b647b2ae7e3934c8e6cc252eaeae8f0ff3e4e0c35c8d3ea0b66/.",
      name = "compose",
      rev = "9080ca951e0e0fe73a7e5f2b94934f369dee8640",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.8.5"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@a745848b4ee5624eb29fdb8b8e0917802e2769884a7276940cc23f9155442ad0/.",
      name = "compose",
      rev = "v0.8.5",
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
    ["facet@11faa4374b0e17e6c103801538f1781cae0168d3"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@0cdcf618400895b3eaa4dd0516d85d094ee42b2924148e4e30a4d1186f5d99f5/src",
      name = "facet",
      rev = "11faa4374b0e17e6c103801538f1781cae0168d3",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.8.5",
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
