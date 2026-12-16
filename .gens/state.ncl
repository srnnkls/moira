# Written by gens sync: what it wrote into each file, and where each value came from.
{
  ".github/workflows/ci.yml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "concurrency.cancel-in-progress" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "concurrency.group" = { owned = "a54c088b6b140772bcd5d81f895caaa34f82a99be678dcf350ac4fd07ff47d69" },
        "jobs.gate.env.MISE_LOCKED" = { owned = "391552c099c101b131feaf24c5795a6a15bc8ec82015424e0d2b4274a369a0bf" },
        "jobs.gate.env.MISE_LOCKED_SCOPES" = { owned = "471cacee86a419f75111098ba664eeb1e7db51b9436a9821c23851df5ed52c15" },
        "jobs.gate.runs-on" = { owned = "143aa7b7add26b5b9dac6a97b3c390d5c93105c52bf6bb961bd28bc38176114a" },
        "jobs.gate.steps" = { owned = "8226e2acf3c0c3f2969702bae09ff8d677368f00cb83e7360db3f35bee86ae53" },
        "jobs.gate.strategy" = { owned = "9be0a2235f863d6b1a68a18de1b4cd955de42d4be1e2b7bcec2896e5461f3203" },
        "jobs.gate.timeout-minutes" = { owned = "624b60c58c9d8bfb6ff1886c2fd605d2adeb6ea4da576068201b6c6958ce93f4" },
        name = { owned = "ef173e6ef1eadabebf697a84c0c819b54cd6176f87a2d15098eb6316e5d84b12" },
        on = { owned = "8a324c0626f6d862860cca96e075031faea73ddbc51d230f2c6ea2d54088c164" },
        "permissions.contents" = { owned = "6f3658822a73dc4c1d09ba64a062d0d1ef89fb250f5f5923c3a1755c2f63b1db" },
      },
      containers = [
        "jobs",
        "jobs.gate",
        "jobs.gate.env",
      ],
      comments = {
        "jobs.gate.steps" = [
          {
            within = [
              0,
              "uses",
            ],
            slot = "trailing",
            text = "v7.0.1",
          },
          {
            within = [
              1,
              "uses",
            ],
            slot = "trailing",
            text = "v5.4.0",
          },
        ],
      },
    },
    origins = {
      "concurrency.cancel-in-progress" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".concurrency.cancel-in-progress",
      "concurrency.group" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".concurrency.group",
      "jobs.gate.env.MISE_LOCKED" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.env.MISE_LOCKED",
      "jobs.gate.env.MISE_LOCKED_SCOPES" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.env.MISE_LOCKED_SCOPES",
      "jobs.gate.runs-on" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.runs-on",
      "jobs.gate.steps" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.steps",
      "jobs.gate.strategy" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.strategy",
      "jobs.gate.timeout-minutes" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.timeout-minutes",
      name = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".name",
      on = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".on",
      "permissions.contents" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".permissions.contents",
    },
    registries = {
      github-actions = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    sources = {
      "jobs.gate.strategy" = 'project,
    },
    containers = {
      concurrency = 'Members,
      jobs = 'Members,
      "jobs.gate" = 'Members,
      "jobs.gate.env" = 'Members,
      permissions = 'Members,
    },
    adopted = [
      "concurrency.cancel-in-progress",
      "concurrency.group",
      "name",
      "permissions.contents",
    ],
  },
  LICENSE-APACHE = {
    registries = {
      license = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    text = {
      hash = "827fc60bc7d35a2052b4e6a31fee65cbf674e9bdf6378198bb8f91f597f44d0a",
      seeded = true,
      origin = "license/license.outputs.LICENSE-APACHE",
      source = 'registry,
    },
  },
  LICENSE-MIT = {
    registries = {
      license = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    text = {
      hash = "131dc8c379491f0c8dfa0dfdab1a11c663f18cd3128a387390411ef82305f529",
      seeded = true,
      origin = "license/license.outputs.LICENSE-MIT",
      source = 'registry,
    },
  },
  "hk.pkl" = {
    registries = {
      hk = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    text = {
      hash = "0f36e23a63d1ff595e8ac8148bf539666dd62f3c2fc5c23e2c87c2c64cbeb20e",
      origin = "hk/hk.outputs.\"hk.pkl\"",
      source = 'project,
    },
  },
  "mise.toml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "hooks.postinstall" = { owned = "b6bf428965e777136c1b0aa4e4ff9d9a6c4c1b50ae743403b7ab6022f6a25249" },
        "settings.experimental" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "settings.lockfile" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "settings.lockfile_platforms[=\"linux-x64\"]" = { owned = "8def0d7e4a8dd04bd853afa8d981a0fad00544bc8fcf500a450912f130bab394" },
        "settings.lockfile_platforms[=\"macos-arm64\"]" = { owned = "b995fbcf0f43e0f868d64448ce086ce9b2be4840e5444a415c01ab493302c60f" },
        "tasks.\"loqui:gens\".description" = { owned = "7059cf147eff6945a7f409fd0a03792e95ede77113e512e09d3876ac0d6f8fbb" },
        "tasks.\"loqui:gens\".run" = { owned = "09daaea06747141de099faeca2408547df274a61ad3d15ea40d38a497046f69f" },
        "tasks.\"test:zig\".description" = { owned = "6f084753b8a62ac97b537f85a9841f0f68ab2c17881644023e032c727ec46390" },
        "tasks.\"test:zig\".run[=\"zig build test -Doptimize=ReleaseSafe\"]" = { owned = "11006b859a0e3a35b8b58b873b4b30c2c41c7029b6043c90af199c3d3279f3cb" },
        "tasks.\"test:zig\".run[=\"zig build test\"]" = { owned = "9b3ade2349dad33333d5ee53cf6c99b2ef7426a1712ee4986e29adad55a36817" },
        "tasks.test.depends[=\"test:*\"]" = { owned = "7f99be9a0fcfe66dd13d5880341407a252bb8192c9b33ffc1434cec9839843c6" },
        "tasks.test.description" = { owned = "b92e650084b966e3007af37522cd4e76db61b293264ce28ddf0feeaf2911f89f" },
        "tools.hk" = { owned = "3b269e1ece970ba24802d56fa572af6ef4cd3bc14851156a20bd38ac16b527a0" },
        "tools.jactionlint" = { owned = "4da3a32e407f0547e5f68742271d356c7f9e8fd6a02e1dff1f1c58a6310690e7" },
        "tools.shellcheck" = { owned = "3b86e7201bc6023aba138a7b502b5a3d16d3bcc87fb95b1654b716a8a3ea2f6b" },
        "tools.uv" = { owned = "10002d4ecb244059bd44f5116c08e13293402c4fe56f26fa07acafb0ca99df2d" },
      },
      containers = [
        "hooks",
        "settings",
        "settings.lockfile_platforms",
        "tasks.\"loqui:gens\"",
        "tasks.\"test:zig\"",
        "tasks.\"test:zig\".run",
        "tasks.test",
        "tasks.test.depends",
      ],
    },
    origins = {
      "hooks.postinstall" = "mise/mise.hooks.postinstall",
      "settings.experimental" = "mise/mise.settings.experimental",
      "settings.lockfile" = "mise/mise.settings.lockfile",
      "settings.lockfile_platforms[=\"linux-x64\"]" = "mise/mise.settings.lockfile_platforms",
      "settings.lockfile_platforms[=\"macos-arm64\"]" = "mise/mise.settings.lockfile_platforms",
      "tasks.\"loqui:gens\".description" = "mise/mise.tasks.\"loqui:gens\".description",
      "tasks.\"loqui:gens\".run" = "mise/mise.tasks.\"loqui:gens\".run",
      "tasks.\"test:zig\".description" = "mise/mise.tasks.\"test:zig\".description",
      "tasks.\"test:zig\".run[=\"zig build test -Doptimize=ReleaseSafe\"]" = "mise/mise.tasks.\"test:zig\".run",
      "tasks.\"test:zig\".run[=\"zig build test\"]" = "mise/mise.tasks.\"test:zig\".run",
      "tasks.test.depends[=\"test:*\"]" = "mise/mise.tasks.test.depends",
      "tasks.test.description" = "mise/mise.tasks.test.description",
      "tools.hk" = "mise/mise.tools.hk",
      "tools.jactionlint" = "mise/mise.tools.jactionlint",
      "tools.shellcheck" = "mise/mise.tools.shellcheck",
      "tools.uv" = "mise/mise.tools.uv",
    },
    registries = {
      mise = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    sources = {
      "tasks.\"test:zig\".description" = 'project,
      "tasks.\"test:zig\".run[=\"zig build test -Doptimize=ReleaseSafe\"]" = 'project,
      "tasks.\"test:zig\".run[=\"zig build test\"]" = 'project,
    },
    containers = {
      hooks = 'Members,
      settings = 'Members,
      "settings.lockfile_platforms" = 'Set,
      tasks = 'Members,
      "tasks.\"loqui:gens\"" = 'Members,
      "tasks.\"test:zig\"" = 'Members,
      "tasks.\"test:zig\".run" = 'Set,
      "tasks.test" = 'Members,
      "tasks.test.depends" = 'Set,
      tools = 'Members,
    },
  },
  "tests/scrut/fixture" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    text = {
      hash = "6bff452f3d67ad6b4c6b59056701f71b8f35dd660dea3f7f14d26b50cd200028",
      origin = "scrut/scrut.outputs.\"tests/scrut/fixture\"",
      source = 'registry,
    },
  },
  "tests/scrut/fixture.md" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "4b1c720cfb9a9ebf58bd014e63900822a3ff6cb9",
      },
    },
    text = {
      hash = "c7136cd74f133278d950940460bd69487cb8b5950c63c58724c511e45e615bb2",
      seeded = true,
      origin = "scrut/scrut.outputs.\"tests/scrut/fixture.md\"",
      source = 'registry,
    },
  },
}
