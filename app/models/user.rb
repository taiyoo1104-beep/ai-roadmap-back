class User < ApplicationRecord
  # これを追加するだけで、暗号化・認証機能が使えるようになります
  has_secure_password

  # バリデーション（空欄チェックや重複チェック）も追加しておくと安心です
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
end