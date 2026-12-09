#!/usr/bin/env bash


while true; do
    echo
    echo "====== SSH Setup ======"
    echo "1) Generate SSH Key"
    echo "2) Authorize SSH Key"
    echo "q) Quit"
    echo

    read -rp "Choose an option: " CHOICE

    case "${CHOICE}" in
        1)
            read -rp "Username: " USERNAME
            read -rp "SSH Key: " SSH_KEY

            # Make the main user's home directory not readable by others
            chmod 700 ${HOME}

            # Define home directory
            USER_HOME="/Users/${USERNAME}"
            sudo mkdir -p "${USER_HOME}/.ssh"

            # Generate the new SSH key
            sudo ssh-keygen -t ed25519 \
              -f "/${USER_HOME}/.ssh/${SSH_KEY}" \
              -C "${USERNAME}@macos"

            # Adjust permissions
            sudo chown -R "${USERNAME}" "${USER_HOME}/.ssh"
            sudo chmod 700 "${USER_HOME}/.ssh"
            ;;
        2)
            read -rp "Username: " USERNAME
            read -rp "SSH Key: " SSH_KEY

            # Make the main user's home directory not readable by others
            chmod 700 ${HOME}

            # Define home directory
            USER_HOME="/Users/${USERNAME}"
            sudo mkdir -p "${USER_HOME}/.ssh"

            # Add the SSH public key to the user's authorized keys list
            sudo cp "${HOME}/.ssh/${SSH_KEY}.pub" \
                "${USER_HOME}/.ssh/authorized_keys"

            # Adjust permissions
            sudo chown -R "${USERNAME}" "${USER_HOME}/.ssh"
            sudo chmod 700 "${USER_HOME}/.ssh"
            ;;
        q|Q)
            echo "Exiting."
            break
            ;;
        *)
            echo "Invalid option: ${CHOICE}"
            ;;
    esac
done
