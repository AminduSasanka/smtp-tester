require 'net/smtp'

smtp_server_host = 'smtp.gmail.com'
address = 'from@example.com'
port = 587
username = 'username_here'
password = 'password_here'
auth = :login

message = <<-END.split("\n").map!(&:strip).join("\n")
From: Private Person <from@example.com>
To: A Test User <to@example.com>
Subject: Hello world!

This is a test e-mail message.
END

begin
  smtp = Net::SMTP.new(address, port)
  smtp.enable_starttls
  smtp.read_timeout = 60
  smtp.open_timeout = 10

  smtp.start(smtp_server_host, username, password, auth) do |s|
    s.send_message(message, 'from@example.com', 'to@example.com')
  end

  puts "SUCCESS: Email sent successfully!"

rescue Net::SMTPAuthenticationError => e
  puts "AUTHENTICATION ERROR: #{e.message}"

rescue Net::SMTPServerBusy => e
  puts "SERVER BUSY ERROR: #{e.message}"

rescue Net::ReadTimeout => e
  puts "TIMEOUT ERROR: #{e.message}"

rescue => e
  puts "OTHER ERROR: #{e.class} - #{e.message}"
end
