return {
  version = 5,
  dependencies = {
    compose = "compose@e4e8855cde2b8915b84d36f4ce8bcede9a08bbee",
    execute = "execute@9a884da3c9897cd1a7705adb50d0c125b37ac2db",
    facet = "facet@5ea5e7734e8cd25ea712a29cb0ff65d6258ae890",
    verify = "verify@44dbf35a526a023deb7114313e57eb64946658e1",
  },
  packages = {
    ["compose@e4e8855cde2b8915b84d36f4ce8bcede9a08bbee"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@dc77d31045b79edb1a065f194e9cb18f4953a1890e51c76c53db0377555fb6dc/.",
      name = "compose",
      rev = "e4e8855cde2b8915b84d36f4ce8bcede9a08bbee",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.15.2"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@b1ac741c8794cd8c90802a4ad47b19d6e395e31239eef46576bcd89db3d64cbc/.",
      name = "compose",
      rev = "v0.15.2",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["execute@9a884da3c9897cd1a7705adb50d0c125b37ac2db"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@3ff1591da24971948d4d23883a3978496f44de2562a3de3259bef92cd470cc38/.",
      name = "execute",
      rev = "9a884da3c9897cd1a7705adb50d0c125b37ac2db",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.35.0",
      },
    },
    ["facet@5ea5e7734e8cd25ea712a29cb0ff65d6258ae890"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@5e67f0dd1577b73a61711859d8d1bdb476de109a5581bc377116625520ee47ce/src",
      name = "facet",
      rev = "5ea5e7734e8cd25ea712a29cb0ff65d6258ae890",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.15.2",
      },
    },
    ["verify@44dbf35a526a023deb7114313e57eb64946658e1"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@112a7eebf304603ff692bde694a68b9cc743cd16154a5213922765116a060ccb/.",
      name = "verify",
      rev = "44dbf35a526a023deb7114313e57eb64946658e1",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.35.0"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@c657986df9186235958a15d2abb0620fba605ae7b053625cc653cb51adcd6aae/.",
      name = "verify",
      rev = "v0.35.0",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
