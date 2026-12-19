class Message {

final String sender;

final String email;

final String subject;

final String body;

final String time;

final bool unread;


const Message({

    required this.sender, 
    required this.email, 
    required this.subject, 
    required this.body, 
    required this.time, 
    this.unread = false,

    
});
}


