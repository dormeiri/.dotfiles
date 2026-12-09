# Post the review to the PR

Use the findings from the report. `{owner}/{repo}` below is filled in by `gh` from the current repo; for a PR in another repo, write its `<owner>/<repo>` instead. Never approve or request changes unless asked, even for a Blocker: either one overwrites the PR's standing review decision.

1. Read the existing threads (`gh api repos/{owner}/{repo}/pulls/<n>/comments`). Don't raise a point again; refer to the thread instead.
2. Take the head SHA from the PR (`gh pr view <n> --json headRefOid`), not from an earlier review.
3. Anchor each finding on a line the diff touches at that SHA (`side: "RIGHT"`). Find the line by grepping the file at that SHA for a distinctive fragment; don't count lines out of the hunks. If the fragment is gone, the head moved: re-read the hunk and drop findings already fixed.
4. Post **one** review with `event: "COMMENT"`: a body plus one inline comment per anchored finding. Write the payload to a file and send it with `gh api repos/{owner}/{repo}/pulls/<n>/reviews --method POST --input <file>`; a 422 posts nothing.
   - **Inline comment**: the labels (`**Should fix** · Clear`), the finding, the rule it breaks, and the corrected snippet.
   - **Body**: a verdict paragraph, spec fit (with the task link), a count per severity level, the findings that didn't anchor, and what's good. No `file:line` or snippets for findings that are already inline.
   - Start the body and every inline comment with `> 🤖 **AI generated**` on its own line.
5. List the review's comments (`select(.pull_request_review_id == <id>)`) to confirm where they landed, then print the review in the terminal with its link.
