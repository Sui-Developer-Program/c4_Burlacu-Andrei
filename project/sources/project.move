/*
/// Module: project
module project::project;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module project::project;

use sui::coin::Coin;
use sui::sui::SUI;
//use sui::object::UID;

public struct Project has key, store {
    id: UID,
    owner: address,
    balance: u64,
    no_of_tips: u64,
}

fun init(ctx: &mut TxContext) {
    let project = Project {
        id: object::new(ctx),
        owner: tx_context::sender(ctx),
        balance: 0,
        no_of_tips: 0,
    };
    
    sui::transfer::share_object(project);
}

public fun tip(project: &mut Project, tip: Coin<SUI>) {
    project.balance = project.balance + sui::coin::value(&tip);
    project.no_of_tips = project.no_of_tips + 1;
    
    sui::transfer::public_transfer(tip, project.owner);
}