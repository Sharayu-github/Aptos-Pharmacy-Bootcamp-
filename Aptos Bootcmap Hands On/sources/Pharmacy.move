module MyModule::PharmaCostTransparency {
    use aptos_framework::signer;
    use std::string::String;
    use aptos_framework::table::{Self, Table};
    use std::vector;

    /// Struct representing drug pricing information
    struct DrugPricing has store, key {
        drug_prices: Table<String, u64>,  // Maps drug name to price in cents
        total_drugs: u64,                 // Total number of drugs registered
    }

    /// Error codes
    const E_DRUG_NOT_FOUND: u64 = 1;
    const E_INVALID_PRICE: u64 = 2;

    /// Function to initialize the pricing registry for a pharmaceutical company
    public fun initialize_pricing_registry(pharma_company: &signer) {
        let pricing_registry = DrugPricing {
            drug_prices: table::new(),
            total_drugs: 0,
        };
        move_to(pharma_company, pricing_registry);
    }

    /// Function to publish or update drug pricing information
    public fun publish_drug_price(
        pharma_company: &signer, 
        drug_name: String, 
        price_in_cents: u64
    ) acquires DrugPricing {
        assert!(price_in_cents > 0, E_INVALID_PRICE);
        
        let company_address = signer::address_of(pharma_company);
        let pricing_registry = borrow_global_mut<DrugPricing>(company_address);
        
        // Check if drug already exists
        if (!table::contains(&pricing_registry.drug_prices, drug_name)) {
            pricing_registry.total_drugs = pricing_registry.total_drugs + 1;
        };
        
        // Add or update the drug price
        table::upsert(&mut pricing_registry.drug_prices, drug_name, price_in_cents);
    }

    /// Function to query drug price from a specific pharmaceutical company
    public fun get_drug_price(
        pharma_company_address: address, 
        drug_name: String
    ): u64 acquires DrugPricing {
        let pricing_registry = borrow_global<DrugPricing>(pharma_company_address);
        
        assert!(
            table::contains(&pricing_registry.drug_prices, drug_name), 
            E_DRUG_NOT_FOUND
        );
        
        *table::borrow(&pricing_registry.drug_prices, drug_name)
    }
}