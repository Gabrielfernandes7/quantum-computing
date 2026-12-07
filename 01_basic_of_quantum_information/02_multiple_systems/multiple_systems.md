# Sistemas quânticos múltiplos

Nesta seção iremos explorar sistemas quânticos com mais de 1 qubit.

Vamos sair da ideia de um único qubit e explorar sistemas com múltiplos qubits.

## Como combinar sistemas?

$$X = \{0,1\}$$

$$Y = \{0,1\}$$

$$
X \times Y = \{00,01,10,11\}
$$

Perceba, 2 qubits podem representar 4 estados diferentes, 3 qubits representam 8 estados diferentes, 4 qubits representam 16 estados diferentes e assim por diante.

---

### Química computacional

<div style="display: flex; align-items: center; gap: 24px; padding: 18px; margin: 16px 0; border: 1px solid #88888855; border-radius: 12px; ">

<img  src="image.png"  alt="Representação de uma estrutura molecular"  style="  width: 130px;  height: 130px;    object-fit: contain;    flex-shrink: 0;  " />

<div style="flex: 1;">
&#x20;   A combinação de sistemas quânticos permite representar matematicamente interações entre múltiplos elétrons e simular estruturas moleculares.

Essa abordagem é utilizada em métodos como **Hartree-Fock** e em algoritmos quânticos como **VQE (Variational Quantum Eigensolver)**, que busca estimar a energia fundamental de sistemas quânticos.

</div>

</div>

---

## Produto tensorial

O produto cartesiano é uma forma de combinar os estados de um sistema clássico, no entanto, o produto tensorial é
a forma de combinar os estados de sistemas quânticos.

$$
|0\rangle =
\begin{bmatrix}1\\0\end{bmatrix}
\qquad
|1\rangle =
\begin{bmatrix}0\\1\end{bmatrix}
$$

Imangine que cada qubit esteja no estado:

$$
|+\rangle = \frac{1}{\sqrt{2}}(|0\rangle+|1\rangle)
$$

Quando combinamos os dois qubits fazemos:

$$
|+\rangle\otimes|+\rangle
$$

Aplicando a propriedade distributiva do produto tensorial, temos:

$$
=\frac{1}{2}(
|0\rangle\otimes|0\rangle+
|0\rangle\otimes|1\rangle+
|1\rangle\otimes|0\rangle+
|1\rangle\otimes|1\rangle)
$$

Portanto:

$$
\boxed{
|\psi\rangle =
\frac{1}{2}(|00\rangle+|01\rangle+|10\rangle+|11\rangle)
}
$$

O resultadoé um vetor de 4 aplitudes:

$$
|\psi\rangle =
\begin{bmatrix}
1/2\\
1/2\\
1/2\\
1/2
\end{bmatrix}
$$

> [!NOTE]
> o produto tensorial não está simplesmente somando os estados. Ele constrói um novo espaço vetorial, combinando as amplitudes dos sistemas individuais.

É essa operação que permite representar matematicamente sistemas com vários qubits.



## Depois do produto tensorial, os estados do produto:

Aqui surge uma distinção fundamental.

Nem todo estado de dois qubits pode ser separado em dois estados individuais.

Um estado que pode ser escrito como:

$$
|\psi\rangle=|\phi\rangle\otimes|\varphi\rangle
$$

é chamado de estado produto.

Exemplo:

$$
|\psi\rangle =
\frac{1}{2}(|00\rangle+|01\rangle+|10\rangle+|11\rangle)
$$

Pode ser separado em:
$$
|\psi\rangle=|+\rangle\otimes|+\rangle
$$

Isso significa que o estado conjunto pode ser descrito a partir dos estados individuais.

Essa ideia prepara você para compreender o conceito mais importante que vem a seguir: emaranhamento quântico.

## Emaranhamento quântico

