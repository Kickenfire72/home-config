# Add Git Bash profile (Open Json File Profile Setting)
```json
{
  "commandline": "C:\\Program Files\\Git\\bin\\bash.exe -i -l",
  "elevate": false,
  "guid": "{af47f2ad-a247-4b8c-a3e2-21234dccc260}",
  "hidden": false,
  "icon": "C:\\Program Files\\Git\\mingw64\\share\\git\\git-for-windows.ico",
  "name": "Bash",
  "startingDirectory": "%USERPROFILE%"
}
```

# Setup SSH key
```
$ ssh-keygen -t ed25519-<name> -C "<email>"
$ eval "$(ssh-agent -s)"
$ ssh-add ~/.ssh/id_ed25519-<name>
$ cat ~/.ssh/id_ed25519-<name>.pub
```
Github > Settings > SSH and GPG keys

# Setup Symlink for .bashrc using Command Prompt (Run as Administrator)
```
> mklink "%USERPROFILE%\.bashrc" "%USERPROFILE%\home-config\.bashrc"
> mklink "%USERPROFILE%\.gitconfig" "%USERPROFILE%\home-config\.gitconfig"
```

# Install Chocolatey
https://chocolatey.org/install

# Setup workdir and fzf
```
$ mkdir projects
[Bash as Admin] $ choco fzf
```
