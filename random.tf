resource "random_string" "auth_key" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "secure_auth_key" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "logged_in_key" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "nonce_key" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "auth_salt" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "secure_auth_salt" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "logged_in_salt" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
}

resource "random_string" "nonce_salt" {
  length  = 64
  special = true
  override_special = "!@#$%^&*()-_=+[]{}<>:?"
} 