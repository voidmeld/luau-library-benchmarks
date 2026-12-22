return {
  version = 5,
  dependencies = {
    compose = "compose@1c81978d288ffecbb4ca1bbfaef31abffc3c0067",
    execute = "execute@11c6fdc11880dd5d3f129154870084c64cc12ec6",
    facet = "facet@c301cf8dfd75994dded8d33dff6bdde0646513a9",
    verify = "verify@e44ca89910bc03d59805d161654a412d5c555882",
  },
  packages = {
    ["compose@1c81978d288ffecbb4ca1bbfaef31abffc3c0067"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@e021bb8045d2b122fb3ac752fb9dfcf829706df5d68c83d02f6abb2f599acdd2/.",
      name = "compose",
      rev = "1c81978d288ffecbb4ca1bbfaef31abffc3c0067",
      source = "https://github.com/voidmeld/compose",
      sourceKind = "github",
      dependencies = {},
    },
    ["compose@v0.9.2"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@17982ea019f4c4471cf90975b3f301733258fb44e9a63231bd94a131b12c4e47/.",
      name = "compose",
      rev = "v0.9.2",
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
    ["facet@c301cf8dfd75994dded8d33dff6bdde0646513a9"] = {
      installPath = "@pkg/Facet--github-e319eee60319a6717fd1d8179458ec97261488d70312903242dd6c00c98bf719@d350459de4b02647603c8e43a01199d2b96d39e7326ec7f3d839de9de881a5b4/src",
      name = "facet",
      rev = "c301cf8dfd75994dded8d33dff6bdde0646513a9",
      source = "https://github.com/josha/Facet",
      sourceKind = "github",
      dependencies = {
        compose = "compose@v0.9.2",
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
