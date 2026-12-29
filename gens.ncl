let loqui = import loqui in
{
  gens = "0.5.1",
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
      version = "0.6",
    },
  },
}
& loqui.common
& {
  license.terms = 'MitOrApache2 { holder = "Sören Nikolaus", year = "2026" },
}
& loqui.ci
& {
  github-actions.workflow.jobs.gate.strategy.matrix.os = ["mini"],
  arbitre.self-hosted-runner.labels = ["mini", "mini-clean"],
}
& loqui.zig
& {
  mise.tasks."test:zig" = {
    description = "Run the Zig build's tests in Debug and ReleaseSafe",
    run = ["zig build test", "zig build test -Doptimize=ReleaseSafe"],
  },
  hk.hooks.check.steps.scrut = {
    glob = ["**/*.zig", "build.zig.zon", "tests/scrut/**", "rules/fas/**"],
    check = "mise run test:scrut",
  },
}
& loqui.cli
