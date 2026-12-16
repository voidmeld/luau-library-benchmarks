return {
  version = 5,
  dependencies = {
    compose = "compose@7ea08dbce13fd8caee2bf65476085001fe27b757",
    execute = "execute@cebdffa21029a2b452b30c5d95391028150e491d",
    facet = "facet@0117a5371f4306e37d1aa7060ef474630abfe035",
    verify = "verify@2e8cedeb260dd61d29b6f4be51a5fc250254e80b",
  },
  packages = {
    ["compose@7ea08dbce13fd8caee2bf65476085001fe27b757"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@681dd2db056cabe9355c0bc9a4b629b9f24799548e1fc0e19fca8cb9b85f2c52/.",
      name = "compose",
      rev = "7ea08dbce13fd8caee2bf65476085001fe27b757",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.8.6"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@b5513db40d80a4a1b02303b74ba7a61f10f16dd93cf6aef3e59593710148cfe8/.",
      name = "compose",
      rev = "v0.8.6",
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
    ["facet@0117a5371f4306e37d1aa7060ef474630abfe035"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@4f12d911b9368ea0d4497a4aa75649db1e2ff0c03a09d39abd7aeeb09e1d5e4d/src",
      name = "facet",
      rev = "0117a5371f4306e37d1aa7060ef474630abfe035",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.8.6",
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
