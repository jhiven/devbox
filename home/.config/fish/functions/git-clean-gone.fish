function git-clean-gone --description 'Fetch and delete local branches that are gone from remote'
    git fetch -p
    # Store the gone branches in a local variable
    set -l gone_branches (git for-each-ref --format '%(refname) %(upstream:track)' refs/heads | awk '$2 == "[gone]" {sub("refs/heads/", "", $1); print $1}')
    
    if test -n "$gone_branches"
        for branch in $gone_branches
            git branch -D $branch
        end
        echo "Cleanup complete."
    else
        echo "No gone branches to remove."
    end
end
