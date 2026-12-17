return {
  version = 5,
  dependencies = {
    compose = "compose@4271ca1849835d7e6d6909da11b5d8f270637c33",
    execute = "execute@cebdffa21029a2b452b30c5d95391028150e491d",
    facet = "facet@2c0ebbadc3865a3ced24bd9473302e8c225e0261",
    verify = "verify@db6eab2a92ee20f5ecd9c33d9dc84e8a8795e131",
  },
  packages = {
    ["compose@4271ca1849835d7e6d6909da11b5d8f270637c33"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@e775feaa876221d218c53e0889e2a52ac311bb8c5ceeb659872449071d001330/.",
      name = "compose",
      rev = "4271ca1849835d7e6d6909da11b5d8f270637c33",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.8.10"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@31cf14fcf5afaeb07272b9e51b1d630591620e5b193dad63c86c11ce67948742/.",
      name = "compose",
      rev = "v0.8.10",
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
    ["facet@2c0ebbadc3865a3ced24bd9473302e8c225e0261"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@847d311e5466c09c5d3fdea797532e9a50ff944b31a6e77293dba30f17214989/src",
      name = "facet",
      rev = "2c0ebbadc3865a3ced24bd9473302e8c225e0261",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.8.10",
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
