# ZKReserve

An experimental proof-of-solvency circuit. It checks that a privately supplied reserve is at least as large as a privately supplied liability and that both values open the public Poseidon commitments supplied to the verifier. Both amounts are constrained to unsigned 64-bit integers in the same unit.

## Inputs

- Public: reserve and liability commitments.
- Private: the two amounts and their independent secret salts.

The commitments must come from an independently trusted source for the result to say anything about real reserves or liabilities. Use independently generated high-entropy salts. The circuit does not establish asset ownership, liability completeness, freshness, or data provenance.

## Compile

Install Circom 2.1.6 or later and run the following from this repository:

```sh
npm install
circom solvency.circom --r1cs --wasm --sym -l node_modules
```

This repository contains the circuit source. Proof generation, verifier integration, and audited input handling are future work.
