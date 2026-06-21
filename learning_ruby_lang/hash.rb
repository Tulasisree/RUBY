users = [
            {username:'Tuasli', password: '124' },
            {username: 'malli', password:'12'},
            {username:'bharathi', password:'1'}
        ]

puts "welcome to authenticator"

count = 0
while count<3
    puts "Enter your username:"
    u = gets.chomp

    puts "Enter password"
    p = gets.chomp

    
    b=false;
    users.each do |h|
      if h[:username]==u && h[:password]==p
        puts h
          b=true;
          break;
        end
      end

    if(!b)
      puts "incorrect name or password"
    end

    puts "enter y to continue, any other key to exit"
    s = gets.chomp
    if(s!="y")
      break
    end
    
    count = count+1;
end

puts "Number of tries exceeded" if count==3