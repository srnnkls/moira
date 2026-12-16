let loqui = import loqui in
{
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
    },
  },
}
& loqui.common
& {
  license.terms = 'MitOrApache2 { holder = "Sören Nikolaus", year = "2026" },
}
& loqui.ci
& { github-actions.workflow.jobs.gate.strategy.matrix.os = ["macos-latest"] }
& loqui.zig
& {
  mise.tasks."test:zig" = {
    description = "Run the Zig build's tests in Debug and ReleaseSafe",
    run = ["zig build test", "zig build test -Doptimize=ReleaseSafe"],
  },
  hk.layers.moira.heavy.scrut = {
    glob = ["**/*.zig", "build.zig.zon", "tests/scrut/**", "rules/fas/**"],
    check = "mise run test:scrut",
  },
}
& loqui.cli
