require_relative 'password'

users = [
          {username:'Tuasli', password: '124' },
          {username: 'malli', password:'12'},
          {username:'bharathi', password:'1'}
        ]

#need to have self. or module. in functaion name in module 
#otherwise it wont work
Password.create_secure_users(users)

puts users