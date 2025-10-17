#[starknet::interface]
pub trait IPaymentContract<TContractState> {
    fn register_username(ref self: TContractState, username_hash: felt252);
    fn deposit(ref self: TContractState, amount: u256);
    fn send_payment_by_username(ref self: TContractState, recipient_username_hash: felt252, amount: u256);
    fn get_balance(self: @TContractState, address: starknet::ContractAddress) -> u256;
    fn get_address_by_username(self: @TContractState, username_hash: felt252) -> starknet::ContractAddress;
    fn get_username_by_address(self: @TContractState, address: starknet::ContractAddress) -> felt252;
}

#[starknet::contract]
mod PaymentContract {
    use starknet::{ContractAddress, get_caller_address};
    use starknet::storage::{Map, StorageMapReadAccess, StorageMapWriteAccess};
    use core::num::traits::Zero;

    #[storage]
    struct Storage {
        // Maps username hash to wallet address
        username_to_address: Map<felt252, ContractAddress>,
        // Maps address to username hash  
        address_to_username: Map<ContractAddress, felt252>,
        // Balances
        balances: Map<ContractAddress, u256>,
    }

    #[event]
    #[derive(Drop, starknet::Event)]
    enum Event {
        UsernameRegistered: UsernameRegistered,
        PaymentSent: PaymentSent,
        Deposit: Deposit,
    }

    #[derive(Drop, starknet::Event)]
    struct UsernameRegistered {
        #[key]
        user: ContractAddress,
        username_hash: felt252,
    }

    #[derive(Drop, starknet::Event)]
    struct PaymentSent {
        #[key]
        from: ContractAddress,
        #[key]
        to: ContractAddress,
        amount: u256,
    }

    #[derive(Drop, starknet::Event)]
    struct Deposit {
        #[key]
        user: ContractAddress,
        amount: u256,
    }

    #[constructor]
    fn constructor(ref self: ContractState) {
        // Initialize contract
    }

    #[abi(embed_v0)]
    impl PaymentContractImpl of super::IPaymentContract<ContractState> {
        // Register a username for the caller
        fn register_username(ref self: ContractState, username_hash: felt252) {
            let caller = get_caller_address();
            
            // Check username not already taken
            let existing_address: ContractAddress = self.username_to_address.read(username_hash);
            assert(existing_address.is_zero(), 'Username already taken');
            
            // Check user doesn't already have a username
            let existing_username = self.address_to_username.read(caller);
            assert(existing_username == 0, 'User already has username');
            
            // Register username
            self.username_to_address.write(username_hash, caller);
            self.address_to_username.write(caller, username_hash);
            
            self.emit(UsernameRegistered { user: caller, username_hash });
        }

        // Deposit funds into contract
        fn deposit(ref self: ContractState, amount: u256) {
            let caller = get_caller_address();
            let current_balance = self.balances.read(caller);
            self.balances.write(caller, current_balance + amount);
            
            self.emit(Deposit { user: caller, amount });
        }

        // Send payment by username
        fn send_payment_by_username(ref self: ContractState, recipient_username_hash: felt252, amount: u256) {
            let caller = get_caller_address();
            
            // Get recipient address from username
            let recipient: ContractAddress = self.username_to_address.read(recipient_username_hash);
            assert(!recipient.is_zero(), 'Username not found');
            
            // Check sender has enough balance
            let sender_balance = self.balances.read(caller);
            assert(sender_balance >= amount, 'Insufficient balance');
            
            // Transfer
            self.balances.write(caller, sender_balance - amount);
            let recipient_balance = self.balances.read(recipient);
            self.balances.write(recipient, recipient_balance + amount);
            
            self.emit(PaymentSent { from: caller, to: recipient, amount });
        }

        // Get balance
        fn get_balance(self: @ContractState, address: ContractAddress) -> u256 {
            self.balances.read(address)
        }

        // Get address by username
        fn get_address_by_username(self: @ContractState, username_hash: felt252) -> ContractAddress {
            self.username_to_address.read(username_hash)
        }

        // Get username by address
        fn get_username_by_address(self: @ContractState, address: ContractAddress) -> felt252 {
            self.address_to_username.read(address)
        }
    }
}
