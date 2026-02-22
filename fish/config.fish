# SSH-Agent auto-start
if status is-login
    if not set -q SSH_CONNECTION
        eval (ssh-agent -c)
        ssh-add ~/.ssh/mainkey
    end
end
