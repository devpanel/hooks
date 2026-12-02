# DevPanel Action Hooks

## Convention

Hooks are **shell scripts that live in the customer's application repository**. There are two locations DevPanel checks for each hook event:

| Priority | Path | Runs on |
|----------|------|---------|
| 1st | `$APP_ROOT/.devpanel/hooks/common/<hook_name>.sh` | **All branches** |
| 2nd | `$APP_ROOT/.devpanel/hooks/<originBranch>/<hook_name>.sh` | Specific branch only |

Both scripts are executed if they exist — `common` runs first, then the branch-specific one.  
If neither file exists the hook is silently skipped — no error.

- `<originBranch>` – the git branch deployed as this application (passed via `--extra-var originBranch=...` to Ansible).
- `<hook_name>` – the action event name (see table below).

### Installation

1. Access the **Code-server** of your application on DevPanel.
2. Open a terminal and run:

```bash
cd $APP_ROOT/.devpanel
git clone https://github.com/devpanel/hooks hooks
```

3. The `hooks/` directory is now available at `$APP_ROOT/.devpanel/hooks/` with the following structure:

```
$APP_ROOT/.devpanel/hooks/
  common/                        # runs on ALL branches
    post_deploy_application.sh
    post_export_database.sh
    ...
  main/                          # runs only when branch = main
    post_deploy_application.sh
    ...
  develop/                       # runs only when branch = develop
    post_deploy_application.sh
    ...
```

4. Place shared logic in `common/` and branch-specific logic in the corresponding branch folder.

### Example

**Branch-specific hook** — only runs when branch is `main`:
```
$APP_ROOT/.devpanel/hooks/main/post_export_database.sh
```

**Common hook** — runs on every branch when EXPORT_DATABASE is triggered:
```
$APP_ROOT/.devpanel/hooks/common/post_export_database.sh
```

If both files exist, `common` runs first, then `main`.  
You can use any environment variable already set in the container (e.g. `$APP_ROOT`, `$DB_HOST`, etc.) inside these scripts.

### Exit code

A **non-zero exit code from a pre-hook aborts the action** (unless the action is UNDEPLOY_APPLICATION, which always proceeds).
Post-hook failures are logged but do not fail the action.

---

## Hook events per action

| DevPanel action       | Pre hook                   | Post hook                   |
|-----------------------|----------------------------|-----------------------------|
| DEPLOY_APPLICATION    | –                          | `post_deploy_application`   |
| UPGRADE_APPLICATION   | `pre_update_application`   | `post_update_application`   |
| UNPAUSE_APPLICATION   | –                          | `post_unpause_application`  |
| UNDEPLOY_APPLICATION  | `pre_destroy_application`  | –                           |
| EXPORT_DATABASE       | –                          | `post_export_database`      |
| EXPORT_FILE           | –                          | `post_export_files`         |
| EXPORT_SOURCECODE     | –                          | `post_export_source`        |
| SYNC_APPLICATION      | `pre_sync_application`     | `post_sync_application`     |
| RESTORE_BACKUP        | `pre_restore_backup`       | `post_restore_backup`       |
| TRIGGER_WEBHOOK       | `pre_trigger_githook`      | `post_trigger_githook`      |

---

## Sample scripts

See `samples/` for commented examples of each hook.
Copy the relevant file into your application repo at the path shown above and make it executable.
