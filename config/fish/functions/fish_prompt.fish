function fish_prompt
    set -l last_status $status
    set -l normal (set_color --reset)
    set -l status_color (set_color -o purple)
    set -l cwd_color (set_color -o cyan)
    set -l vcs_color (set_color -o blue)
    set -l prompt_status ""
    set -l repo_info ""
    set -l suffix ' ❯ '

    # Git helper functions
    function _git_branch_name
        set -l branch (git symbolic-ref --quiet HEAD 2>/dev/null)
        if set -q branch[1]
            echo (string replace -r '^refs/heads/' '' $branch)
        else
            echo (git rev-parse --short HEAD 2>/dev/null)
        end
    end

    function _is_git_dirty
        not command git diff-index --cached --quiet HEAD -- &>/dev/null
        or not command git diff --no-ext-diff --quiet --exit-code &>/dev/null
    end

    function _is_git_repo
        type -q git
        or return 1
        git rev-parse --git-dir >/dev/null 2>&1
    end

    function _repo_branch_name
        _$argv[1]_branch_name
    end

    function _is_repo_dirty
        _is_$argv[1]_dirty
    end

    function _repo_type
        if _is_git_repo
            echo git
            return 0
        end
        return 1
    end

    # Transient rendering: keep only the command symbol
    if contains -- --final-rendering $argv
        echo -n -s $status_color $suffix $normal
        return
    end

    set -q fish_prompt_pwd_dir_length
    or set -lx fish_prompt_pwd_dir_length 0

    if functions -q fish_is_root_user; and fish_is_root_user
        if set -q fish_color_cwd_root
            set cwd_color (set_color $fish_color_cwd_root)
        end
        set suffix '#'
    end

    if test $last_status -ne 0
        set status_color (set_color -o $fish_color_error)
        set prompt_status $status_color "(" $last_status ")" $normal
    end

    if set -l repo_type (_repo_type)
        set -l repo_branch (_repo_branch_name $repo_type)
        set repo_info "$vcs_color$repo_type:($(set_color red)$repo_branch"

        if _is_repo_dirty $repo_type
            set -l dirty "$(set_color yellow) ⨯"
            set repo_info "$repo_info$dirty"
        end
        set repo_info "$repo_info$vcs_color)"
    end

    # Prompt output 
    #echo -s ' ' (set_color -o blue) (prompt_pwd) $normal ' ' $repo_info ' ' $prompt_status
    #echo -n -s $status_color $suffix ' ' $normal
    string join '' -- ' ' $cwd_color (prompt_pwd) $normal ' ' $repo_info $prompt_status
    string join '' -- $status_color $suffix $normal
end
