
namespace QuantumGatesExplorer {
    @EntryPoint()
    operation Main() : Unit {
        Message("=== QUANTUM GATES EXPLORER ===");

        RunExperiment("IDENTIDADE", I);
        RunExperiment("PAULI X", X);
        RunExperiment("PAULI Y", Y);
        RunExperiment("PAULI Z", Z);
        RunExperiment("HADAMARD", H);
        RunExperiment("S", S);
        RunExperiment("T", T);
    }

    operation RunExperiment(
        gateName : String,
        gate : (Qubit => Unit is Adj + Ctl)
    ) : Unit {
        use q = Qubit();

        gate(q);

        let result = M(q);

        Message($"{gateName}: {result}");

        Reset(q);
    }
}
