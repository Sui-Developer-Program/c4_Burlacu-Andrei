/*
/// Module: project2
module 0x0::project2;
*/

module 0x0::project2;

use std::string::String;
use sui::object::UID;

const MAX_MESSAGE_LENGTH: u64 = 280;

public struct Message has store {
    sender: address,
    content: String,
}

public struct Project2 has key, store {
    id: UID,
    message: vector<Message>,
    no_of_messages: u64,
}

fun init(ctx: &mut TxContext) {
    let project2 = Project2 {
        id: object::new(ctx),
        message: vector::empty<Message>(),
        no_of_messages: 0,
    };
    sui::transfer::share_object(project2);
}

public fun post_message(project2: &mut Project2, sender: address, content: Message) {
    vector::push_back(&mut project2.message, content);
    project2.no_of_messages = project2.no_of_messages + 1;
}

public fun create_message(content: String, ctx: &mut TxContext): Message {
    // assert(std::string::length(&content) <= MAX_MESSAGE_LENGTH, EinvalidMessageLength);
    Message {
        sender: ctx.sender(),
        content: content,
    }
}
    