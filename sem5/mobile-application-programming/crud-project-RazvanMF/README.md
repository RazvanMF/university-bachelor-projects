# APPLICATION DRAFT: CHAT APP, AnonPager

INFO: This idea might undergo some modifications, or be scrapped entirely for another runner-up idea.

## Description

The main idea behind this application is to provide the user with a possibility to create several chat rooms, to use for communicating with others.
The app would try to achieve full anonimity, as an account would only be composed of an username and a password (although this would mean that account loss is irreversible). A user would be able to create an infinite number of chat rooms (or finite, with the option to expand via monetization, but that option shouldn't breach anonimity), then invite other people via links or codes to chat within rooms. All messages would be encrypted.

## Domain

- USER: a client's means to access the application
  - id: guid (unique identifier for each user)
  - username: string (parameter for user authentication)
  - tag: integer (generated randomly, would allow multiple usernames)
  - password: string (parameter for user authentication)

  usernames and passwords will be hashed before insertion.

- MESSAGE: the basic unit of communication within a chatroom
  - id: guid (unique identifier for each message)
  - contents: string (the message itself)
  - sender: USER, navigation variable, will reference ID (who sent this message)
  - timestamp: datetime (when it was sent, mainly for ordering purposes)
  - chatroom: CHAT_ROOM, navigation variable, will reference ID (in which chatroom does this message belong)

  the contents will be encrypted, probably via RSA

- CHAT_ROOM: the place where the clients will send messages
  - id: guid (unique identifier for each chat room)
  - name: string (the chatroom's name, not unique, there could be several chats named "hangout" inside the db, as the guid will be the identifier)
  - members: USER[] (all members inside the chatroom, if empty, the chatroom is erased)
  - messages: MESSAGE[] (all messages inside the chatroom)

## CRUD

- CREATE:
  - CREATE `user`: this is a register operation within the app, available to all clients.

  _PERSISTENCE AND OFFLINE USE_: server only, offline access will throw an error.

  - CREATE `chatroom`: if authenticated, the `user` is able to create a `chatroom` inside the app.

  _PERSISTENCE AND OFFLINE USE_: server and local, but unable to add people to the room until server connection is reestablished. a prompt will be displayed if the user tries to share the `chatroom` if it was not sent to the server just yet (this is more to give the `user` the possibility to create a chatroom whenever).

  - CREATE `message`: inside any `chatroom`, a `user` is able to create a `message` and send it.

  _PERSISTENCE AND OFFLINE USE_: server and local, but unable to send until server connection is reestablished (i.e. think of the "waiting to send message" inside whatsapp).

- READ:
  - READ `user`: this is a login operation within the app, which would check the hashed input against the table's contents.

  _PERSISTENCE AND OFFLINE USE_: server only for login, but the currently logged in account will be cached for offline use. offline use of the login function will throw an error.

  - READ[] `chatroom`: retrieve all `chatrooms` that the `user` is a part of. take only names for display.

  _PERSISTENCE AND OFFLINE USE_: server and local, cached. when offline, the app will use the cache.

  - READ `chatroom`: retrieve a `chatroom` on click, mainly for further access, updates and deletes.

  _PERSISTENCE AND OFFLINE USE_: server and local, cached. when offline, the app will use the cache.

  - READ[] `message`: retrieve all messages inside a `chatroom`.

  _PERSISTENCE AND OFFLINE USE_: server and local, cached. when offline, the app will use the cache.

  - READ `message`: retrieve a specific message, mainly for updates (max. 15 minutes from sending) and deletes.

  _PERSISTENCE AND OFFLINE USE_: server and local, cached. when offline, the app will use the cache.

- UPDATE:
  - UPDATE `user`: modify the `user's` password. requires old password.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.

  - UPDATE `chatroom`: modify a `chatroom's` name, message list and member's list.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.

  - UPDATE `message`: modify a `message's` contents.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.

- DELETE:
  - DELETE `user`: a client is able to delete its account within the app. operation is irreversible, and all referenced messages would have the `user` replaced by a "default" `user` account.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.

  - DELETE `chatroom`: delete a `chatroom`. all `messages` will be deleted.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.
  
  - DELETE `message`: delete a `message` from the server.

  _PERSISTENCE AND OFFLINE USE_: server only. offline use will throw an error.

## PROPOSED DESIGN:

![Screenshot 2024-10-11 183930](https://github.com/user-attachments/assets/8fa5d28e-3f28-4425-b23f-d2f6d9305cad)
![Screenshot 2024-10-11 183919](https://github.com/user-attachments/assets/539357a2-e79e-49c4-a130-d272b745c340)
![Screenshot 2024-10-11 183857](https://github.com/user-attachments/assets/5da018bf-3e04-4aae-9758-2efff5b67aa2)
