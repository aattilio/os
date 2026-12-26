import secrets
alpha = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
chars = "".join(secrets.choice(alpha) for _ in range(24))
print("-".join(chars[i:i+4] for i in range(0, 24, 4)))
