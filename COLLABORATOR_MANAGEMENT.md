# Collaborator Management

This repository contains automation tools to add collaborators to all repositories owned by the account.

## 🚀 Quick Start

### Method 1: GitHub Actions Workflow (Recommended)

The easiest way to add a collaborator to all your repositories is using the GitHub Actions workflow:

1. Go to the **Actions** tab in this repository
2. Select **"Add Collaborator to All Repositories"** workflow
3. Click **"Run workflow"**
4. Enter the GitHub username (default: `fy23-ssvhankade-star`)
5. Select the permission level (pull, push, admin, maintain, or triage)
6. Click **"Run workflow"**

The workflow will automatically add the specified user as a collaborator to all repositories you own.

### Method 2: Command Line Script

You can also use the bash script directly:

#### Prerequisites

- `curl` installed
- `jq` installed (for JSON parsing)
- GitHub Personal Access Token with appropriate permissions

#### Setup

1. Generate a GitHub Personal Access Token:
   - Go to GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
   - Click "Generate new token (classic)"
   - Select scopes:
     - `repo` (Full control of private repositories)
     - `admin:org` (if adding to organization repositories)
   - Generate and copy the token

2. Set the token as an environment variable:
   ```bash
   export GITHUB_TOKEN=your_github_personal_access_token
   ```

#### Usage

```bash
# Basic usage (default permission: push)
./add-collaborator.sh fy23-ssvhankade-star

# Specify custom permission level
./add-collaborator.sh fy23-ssvhankade-star admin

# Available permission levels:
# - pull: Can read and clone the repository
# - push: Can read, clone, and push to the repository
# - admin: Can read, clone, push, and administer the repository
# - maintain: Can manage the repository without access to sensitive or destructive actions
# - triage: Can manage issues and pull requests without write access
```

## 🔒 Security Considerations

- **Token Security**: Never commit your GitHub token to the repository
- **Permission Levels**: Be cautious when granting `admin` permissions
- **Review Access**: Periodically review collaborator access across your repositories
- **Token Expiration**: Set an appropriate expiration date for your personal access tokens

## 📋 Features

- ✅ Adds collaborators to all repositories you own
- ✅ Configurable permission levels
- ✅ Detailed success/failure reporting
- ✅ GitHub Actions integration for easy automation
- ✅ Standalone script for command-line usage

## 🎯 Default Configuration

- **Default Username**: `fy23-ssvhankade-star`
- **Default Permission**: `push` (read and write access)

## 🐛 Troubleshooting

### "No repositories found" error
- Ensure your GitHub token has the correct permissions
- Verify the token is still valid and not expired

### "Failed to add collaborator" error
- The user may need to accept the collaboration invitation
- You must have admin access to the repository to add collaborators
- The repository may have organization-level restrictions

### Script dependencies
If `jq` is not installed:
```bash
# On Ubuntu/Debian
sudo apt-get install jq

# On macOS
brew install jq

# On RHEL/CentOS
sudo yum install jq
```

## 📝 Notes

- Collaborators will receive an invitation email and must accept it to gain access
- This script only works for repositories where you have admin permissions
- Organization repositories may have additional restrictions based on organization settings
- The script processes up to 100 repositories per run (GitHub API limit)

## 🤝 Contributing

If you find any issues or have suggestions for improvements, please feel free to open an issue or submit a pull request.

## 📄 License

This automation tool is provided as-is for managing your GitHub repositories.
