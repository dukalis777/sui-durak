module durak::durak {

    use sui::object;
    use sui::tx_context;
    use sui::transfer;

    /// Объект игры
    public struct Game has key {
        id: object::UID,
        owner: address,
    }

    /// Создать новую игру и передать её создателю
    public fun create(ctx: &mut tx_context::TxContext) {
        let sender = tx_context::sender(ctx);
        let game = Game {
            id: object::new(ctx),
            owner: sender,
        };

        transfer::transfer(game, sender);
    }
}
