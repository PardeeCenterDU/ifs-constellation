# IFs Constellation

Local skill harness for International Futures development and analysis. Skills live under .agent/skills/. Shared documentation and curated inputs live under references/.

## Setup

Open this repository as the active workspace. Supply the top-level IFs development directory once and run the workspace-setup skill, or copy config.example.json to config.local.json and set ifs_dev_root. The IFs_DEV_ROOT environment variable can supply the root for a session. Use ifs_data_dir, ifs_runfiles_dir, and ifs_scenario_dir only when the corresponding directories use a different layout. Absolute paths and paths relative to the IFs root are supported for overrides.

| Input | Path under the IFs root |
| --- | --- |
| Source tree | Code.Ifs-Translation/ |
| Model source | Code.Ifs-Translation/src/IFs.Core/Models/ |
| Core data | DATA/ |
| Existing runs | RUNFILES/ |
| Existing scenarios | Scenario/ |

From PowerShell in the harness repository, inspect the layout with:

~~~powershell
./scripts/Resolve-IFsWorkspace.ps1 -IfsRoot '<path to IFs>'
./scripts/Resolve-IFsWorkspace.ps1 -RequireSource
~~~

The second command reads the configured root or IFs_DEV_ROOT. Omit -RequireSource for an installation-only analysis workflow. Setup discovers project candidates. The build, test, and scenario commands must be verified against the supplied development tree before use.

For Python analysis, create a local environment with python -m venv .venv and install requirements.txt with ./.venv/Scripts/python.exe -m pip install -r requirements.txt. Graphviz is needed only when rendering DOT diagrams.

## Workflow

Start with master-orchestrator. It routes tasks to skills using verified local inputs and file-based handoffs. Baseline databases and existing run files are read-only inputs. Authorized source changes go into the development checkout. Stage generated scenarios and keep experiment outputs, extracts, and briefs under workspace_artifacts/. Optional legacy archives and derived analysis datasets can be configured separately.

See [workspace rules](GEMINI.md) and the [reference index](references/index.md).
