#[allow(lint(public_entry))]
module hello_sui::hello_sui {

    public struct HelloMessage has key, store {
        id: UID,
        message: vector<u8>,
    }

    public entry fun create_hello(
        message: vector<u8>,
        ctx: &mut TxContext
    ) {
        let hello = HelloMessage {
            id: object::new(ctx),
            message,
        };

        transfer::public_transfer(hello, tx_context::sender(ctx));
    }
}
