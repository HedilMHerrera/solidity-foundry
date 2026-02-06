## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

# Hello World con Foundry (Solidity)

Este repositorio corresponde al **Desafío 1: Hello World con Foundry**, cuyo objetivo es configurar el ambiente de desarrollo y comprender los fundamentos de **Foundry**, una de las herramientas más modernas para el desarrollo de smart contracts en **Solidity**.

El proyecto fue desarrollado empleando únicamente Solidity y las herramientas incluidas en Foundry.

---

## Objetivo del Desafío

* Inicializar correctamente un proyecto con Foundry
* Crear un smart contract básico en Solidity
* Implementar tests básicos usando Solidity
* Desplegar el contrato en una blockchain local
* Documentar todo el proceso en un README

---

## Tecnologías Utilizadas

* **Solidity** ^0.8.20
* **Foundry**

  * `forge` → compilación y testing
  * `anvil` → blockchain local
  * `cast` → interacción con contratos
* **WSL 2 (Ubuntu)**
* **VS Code** con extensión **WSL**

---

## Estructura del Proyecto

```
hello-world-foundry/
├── src/
│   └── HelloWorld.sol        # Smart contract principal
├── test/
│   └── HelloWorld.t.sol      # Tests escritos en Solidity
├── script/
│   └── HelloWorld.s.sol      # Script de despliegue
├── foundry.toml              # Configuración de Foundry
└── README.md                 # Documentación del proyecto
```

---

## Requisitos Previos

* Windows con **WSL 2** habilitado
* Distribución **Ubuntu** instalada en WSL
* Foundry instalado (`forge`, `anvil`, `cast`)
* VS Code con la extensión **WSL**

---

## Inicialización del Proyecto

```bash
forge init hello-world-foundry
cd hello-world-foundry
```

Este comando crea la estructura base del proyecto Foundry.

---

## Smart Contract: HelloWorld

Ubicación: `src/HelloWorld.sol`

El contrato `HelloWorld`:

* Inicializa un mensaje con el valor **"Hello World"**
* Permite leer el mensaje almacenado
* Permite actualizar el mensaje

Funciones principales:

```solidity
function getMessage() public view returns (string memory);
function setMessage(string memory _newMessage) public;
```

---

## Tests en Solidity

Ubicación: `test/HelloWorld.t.sol`

Se implementaron tests básicos utilizando `forge-std`:

* Verificación del mensaje inicial
* Verificación de la actualización del mensaje

Ejecución de los tests:

```bash
forge test
```

Resultado esperado:

```
[PASS] testInitialMessage()
[PASS] testSetMessage()
```

---

## Blockchain Local con Anvil

Se utilizó **Anvil** para simular una blockchain local.

```bash
anvil
```

Anvil proporciona:

* Cuentas con ETH de prueba
* Claves privadas locales
* Red con Chain ID `31337`

---

## Script de Despliegue

Ubicación: `script/HelloWorld.s.sol`

El script permite desplegar el contrato en la blockchain local usando `forge script`.

---

## Despliegue Local del Contrato

Con Anvil en ejecución:

```bash
forge script script/HelloWorld.s.sol \
  --rpc-url http://127.0.0.1:8545 \
  --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
  --broadcast
```

Resultado:

* Contrato desplegado correctamente
* Transacción confirmada
* Gas pagado exitosamente

---

## Dirección del Contrato (Local)

Ejemplo de contrato desplegado:

```
0x5FbDB2315678afecb367f032d93F642f64180aa3
```

> La dirección puede variar en cada despliegue.

---

## Interacción con el Contrato

Leer el mensaje:

```bash
cast call <CONTRACT_ADDRESS> "getMessage()(string)"
```

Actualizar el mensaje:

```bash
cast send <CONTRACT_ADDRESS> \
  "setMessage(string)" "Hola desde Foundry" \
  --private-key <PRIVATE_KEY>
```

---

## Resultados Obtenidos

* Proyecto Foundry inicializado correctamente
* Smart contract funcional en Solidity
* Tests ejecutados exitosamente
* Despliegue local exitoso

---

## Conclusión

Este proyecto demuestra el flujo completo de desarrollo de un smart contract utilizando **Foundry**, desde la creación del contrato hasta su testeo y despliegue en una red local, empleando únicamente **Solidity** y herramientas modernas del ecosistema Ethereum.

---

## Próximos Pasos

* Implementación de eventos
* Manejo de errores y validaciones
* Fuzz testing con Foundry
* Despliegue en una testnet pública (Sepolia)

---

**Desafío 1 completado exitosamente** 


## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
