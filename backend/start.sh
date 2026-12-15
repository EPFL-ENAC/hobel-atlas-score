if [ -n "$SSH_PRIVATE_KEY" ]; then
	mkdir -p "$HOME/.ssh"
	chmod 700 "$HOME/.ssh"
	echo "$SSH_PRIVATE_KEY" > "$HOME/.ssh"/id_ed25519
	chmod 600 "$HOME/.ssh"/id_ed25519
	unset SSH_PRIVATE_KEY
fi

uvicorn --host=0.0.0.0 --timeout-keep-alive=0 api.main:app --reload
