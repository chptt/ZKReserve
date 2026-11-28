pragma circom 2.1.6;

include "circomlib/circuits/comparators.circom";
include "circomlib/circuits/poseidon.circom";

template Solvency() {
    signal input reserveCommitment;
    signal input liabilityCommitment;
    signal input reserve;
    signal input liability;
    signal input reserveSalt;
    signal input liabilitySalt;

    component reserveRange = Num2Bits(64);
    component liabilityRange = Num2Bits(64);
    reserveRange.in <== reserve;
    liabilityRange.in <== liability;

    component reserveHash = Poseidon(2);
    reserveHash.inputs[0] <== reserve;
    reserveHash.inputs[1] <== reserveSalt;
    reserveHash.out === reserveCommitment;

    component liabilityHash = Poseidon(2);
    liabilityHash.inputs[0] <== liability;
    liabilityHash.inputs[1] <== liabilitySalt;
    liabilityHash.out === liabilityCommitment;

    component insolvent = LessThan(64);
    insolvent.in[0] <== reserve;
    insolvent.in[1] <== liability;
    insolvent.out === 0;
}

component main {public [reserveCommitment, liabilityCommitment]} = Solvency();
