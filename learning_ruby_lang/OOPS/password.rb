module Password
  require 'bcrypt'

  # users = [
  #           {username:'Tuasli', password: '124' },
  #           {username: 'malli', password:'12'},
  #           {username:'bharathi', password:'1'}
  #         ]

  #def Password.create_hash_digest(password)
  def create_hash_digest(password)
    BCrypt::Password.create(password)
  end

  def verify_hash_digest(password)
    BCrypt::Password.new(password)
  end

  def create_secure_users(users)
    users.each do |user_record|
      user_record[:password] = create_hash_digest(user_record[:password])
    end
  end

  # create_secure_users(users)

  def authenticate_user(username,password,users)
    users.each do |user_record|
      if user_record[:username]==username && verify_hash_digest(user_record[:password])==password
        return user_record
      end
    end
    "Credentials are invalid"
  end

  # puts authenticate_user("malli","123",users)
end