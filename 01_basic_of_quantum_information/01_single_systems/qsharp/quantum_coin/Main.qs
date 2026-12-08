// Este algoritmo simula o lançamento de uma moeda 1000 vezes e utilizando o qubit para representar o estado da moeda.
// Quantas vezes a moeda cai em cara ou coroa (Zero ou Um)?
namespace QuantumCoin {
    import Std.Convert.IntAsDouble;

    @EntryPoint()
    operation Main() : Unit {
        Message("Quantum coin flip");

        let shots = 1000;
        mutable zeros = 0;
        mutable ones = 0;

        for shot in 1..shots {
            // Cria um qubit
            use qbit = Qubit();

            // Coloca o qubit em superposição aplicando uma tranformação de Hadammard
            H(qbit);

            // Mede o qubit. Há uma probabilidade de 50% de medir Zero ou Um
            let result = M(qbit);

            if (result == Zero) {
                set zeros += 1;
            } else {
                set ones += 1;
            }

            // Reseta o qubit, pois, após a medição, ele colapsa para o estado medido.
            // Colapso da função de onda (https://pt.wikipedia.org/wiki/Colapso_da_função_de_onda)
            Reset(qbit);
        }

        Message($"Número de execuções: {shots}");
        Message($"Zeros: {zeros}");
        Message($"Uns: {ones}");

        let pZero = IntAsDouble(zeros) / IntAsDouble(shots);
        let pOne = IntAsDouble(ones) / IntAsDouble(shots);

        Message($"P(0): {pZero * 100.0}%");
        Message($"P(1): {pOne}");
    }
}
