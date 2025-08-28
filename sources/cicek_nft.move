/*
/// Module: cicek_nft
module cicek_nft::cicek_nft;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


//module paket_isim::modul_isim;

module cicek_nft::cicek_nft;

use std::string::String;

public struct NFT has key, store {
    id: UID,
    name: String,
    url: String
}

public entry fun mint(name: String, ctx: &mut TxContext){
    let nft = NFT{
        id: object::new(ctx),
        name: name,
        url: url
    };

    transfer::public_transfer(nft, ctx.sender());
}

