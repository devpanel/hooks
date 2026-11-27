# DevPanel Action Hooks

## Convention

Hooks are **shell scripts that live in the customer's application repository**, under:

```
$APP_ROOT/.devpanel/hooks/<originBranch>/<hook_name>.sh
```

- `<originBranch>` – the git branch deployed as this application (passed via `--extra-var originBranch=...` to Ansible).
- `<hook_name>` – the action event name (see table below).
- If the file does not exist the hook is silently skipped — no error.

### Installation

1. Access the **Code-server** of your application on DevPanel.
2. Open a terminal and run:

```bash
cd $APP_ROOT/.devpanel
git clone https://github.com/devpanel/devpanel-node-cli hooks
```

3. The `hooks/` directory is now available at `$APP_ROOT/.devpanel/hooks/`.  
   Customize the scripts inside the branch sub-directory that matches your deployment (e.g. `hooks/main/`).

### Example

For an application running branch `main`, the EXPORT_DATABASE post-hook lives at:

```
$APP_ROOT/.devpanel/hooks/main/post_export_database.sh
```
- In the $APP_ROOT/.devpanel/hooks/main/post_export_database.sh file, you can use environment variables that are set on the container to make the scripts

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
