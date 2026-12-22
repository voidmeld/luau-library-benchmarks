return {
  version = 5,
  dependencies = {
    compose = "compose@10f2f9ef2a8a09fda6574959a99f5c1cc78f925e",
    execute = "execute@11c6fdc11880dd5d3f129154870084c64cc12ec6",
    facet = "facet@bf7f9a1661863e155aec10476252d908970fb1c6",
    verify = "verify@e44ca89910bc03d59805d161654a412d5c555882",
  },
  packages = {
    ["compose@10f2f9ef2a8a09fda6574959a99f5c1cc78f925e"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@cfd49e4b69a98c89c32e760810dbd70cb8dfd18812b8f9d193cc541aceb08ab4/.",
      name = "compose",
      rev = "10f2f9ef2a8a09fda6574959a99f5c1cc78f925e",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.9.1"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@75e7e1677206ba6e5652b4b4fc450aeb9690c3034c5db9f0e9818cabc4207447/.",
      name = "compose",
      rev = "v0.9.1",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@11c6fdc11880dd5d3f129154870084c64cc12ec6"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@230c569dd149d384fd61233d4927ebe15014ef52c40a945748bc5d13f1822626/.",
      name = "execute",
      rev = "11c6fdc11880dd5d3f129154870084c64cc12ec6",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.21.1",
      },
    },
    ["facet@bf7f9a1661863e155aec10476252d908970fb1c6"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@1b35fe70ea8473bd3d8314a9e535e973c30aff862f20a64c773eb61bc439f8a5/src",
      name = "facet",
      rev = "bf7f9a1661863e155aec10476252d908970fb1c6",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.9.1",
      },
    },
    ["verify@e44ca89910bc03d59805d161654a412d5c555882"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@4ffd5c7644813bd1861dfabdcae74de5534ab14c46fada5d797b395c7f2b4ab4/.",
      name = "verify",
      rev = "e44ca89910bc03d59805d161654a412d5c555882",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.21.1"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@73481d44b1ca591cbcc26dc901d53c942b4bc5abe585b736977be658396bfd60/.",
      name = "verify",
      rev = "v0.21.1",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
