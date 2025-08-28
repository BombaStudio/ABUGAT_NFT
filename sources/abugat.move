

//module paket_isim::modul_isim;

module abugat::abugat;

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

