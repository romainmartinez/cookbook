#!/usr/bin/awk -f
# Delta for lazygit: side-by-side on wide panes unless every file in the diff is added or deleted, compact headers for one file on narrow ones.
/^(\033\[[0-9;]*m)*diff --/ { files++ }
/^(\033\[[0-9;]*m)*(new|deleted) file mode / { one_sided++ }
{ lines[NR] = $0 }
END {
  cmd = "exec delta --paging=never --wrap-max-lines unlimited"
  if (width > 160 && files > one_sided) cmd = cmd " --side-by-side --line-numbers-left-format= --line-numbers-right-format=│"
  if (width <= 84 && files <= 1) cmd = cmd " --file-style=omit --hunk-header-decoration-style=none"
  for (i = 1; i <= NR; i++) print lines[i] | cmd
}
