return {
  version = 5,
  dependencies = {
    compose = "compose@06b599f9fe2ae0c5edf18794ea2ef4f7e1a4173f",
    execute = "execute@ae167919e55dac4373997cc510df924d09bf816a",
    facet = "facet@466879adf05b943fa15e183b12721f3758cf3e9a",
    verify = "verify@bfbf8a45e1b95dc64e4b5585edf3ed377afb6f6f",
  },
  packages = {
    ["compose@06b599f9fe2ae0c5edf18794ea2ef4f7e1a4173f"] = {
      installPath = "@pkg/compose--github-a04f32d297dd9cf9c6e1182bab94cee63dc6e2138951f625c4f86ec371008fee@2047d5c7c4976fea0ad4997190e49603fbc679562d511204a3fbf1e5d02dd072/.",
      name = "compose",
      rev = "06b599f9fe2ae0c5edf18794ea2ef4f7e1a4173f",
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
    ["execute@ae167919e55dac4373997cc510df924d09bf816a"] = {
      installPath = "@pkg/execute--github-8b3d9d9d4ed386a6a60b9efe7dc80eb794accd6cb4f595d8754b6931cb6efe64@1cc8ebe8bcd5ca95568e92e87da5cd6c0614c5c016d21d326edd7c621f507e1f/.",
      name = "execute",
      rev = "ae167919e55dac4373997cc510df924d09bf816a",
      source = "https://github.com/voidmeld/execute",
      sourceKind = "github",
      dependencies = {
        verify = "verify@v0.32.0",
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
    ["verify@bfbf8a45e1b95dc64e4b5585edf3ed377afb6f6f"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@e4c9e611a75253f433de60acf45887d04cc5f8b465d9f93611197a74a4834053/.",
      name = "verify",
      rev = "bfbf8a45e1b95dc64e4b5585edf3ed377afb6f6f",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
    ["verify@v0.32.0"] = {
      installPath = "@pkg/verify--github-9b95307317cbb8ffea90a54d89adef426bcfff213e68a31456b46de292b7e2b6@611d65bf37796f737ed0dbab3fa6b1ce6fc486f81911fce20dfda1d0c522130c/.",
      name = "verify",
      rev = "v0.32.0",
      source = "https://github.com/voidmeld/verify",
      sourceKind = "github",
      dependencies = {},
    },
  },
}
