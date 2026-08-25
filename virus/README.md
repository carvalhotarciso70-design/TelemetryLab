# 🧪 Linux Security PoC

> **Proof of Concept desenvolvido em Go para pesquisa e estudo de segurança em sistemas Linux.**

Este projeto é um **PoC (Proof of Concept)** desenvolvido para estudar como determinadas operações realizadas através de ferramentas e recursos nativos do Linux podem produzir comportamentos classificados como suspeitos por mecanismos de segurança.

O projeto **não tem como objetivo causar danos, roubar informações ou comprometer sistemas de terceiros**.

---

## 🎯 Objetivo

O objetivo principal é investigar:

* 🔐 Manipulação de permissões de arquivos;
* 📁 Operações sobre dados do usuário;
* 🐧 Utilização de recursos nativos do Linux;
* 🧩 Comportamentos semelhantes aos observados em malware;
* 🛡️ Como mecanismos de detecção classificam esses comportamentos;
* 🤖 Diferenças entre detecção por assinatura e modelos de Machine Learning.

---

## 🛠️ Tecnologias

| Tecnologia | Utilização                   |
| ---------- | ---------------------------- |
| **Go**     | Desenvolvimento do PoC       |
| **Linux**  | Ambiente principal de testes |
| **ELF**    | Formato do binário compilado |
| **Git**    | Controle de versão           |

---

## 🔬 Metodologia

O PoC utiliza recursos disponíveis no próprio sistema Linux para reproduzir determinados comportamentos de segurança em um **ambiente controlado**.

A intenção é observar como diferentes mecanismos de segurança respondem ao comportamento do programa.

### Fluxo experimental

```text
┌───────────────┐
│    Código Go  │
└───────┬───────┘
        │
        ▼
┌───────────────┐
│  Build Linux  │
│     ELF       │
└───────┬───────┘
        │
        ▼
┌───────────────┐
│  Ambiente de   │
│     Teste      │
└───────┬───────┘
        │
        ▼
┌───────────────┐
│ Análise por    │
│ mecanismos AV  │
└───────────────┘
```

---

## 🛡️ Resultado experimental

Durante os testes, o binário foi submetido a uma análise através do **VirusTotal**.

Resultado observado:

```text
Detecções: 1 / 63

```

O mecanismo que apresentou detecção foi o **Microsoft Defender**, classificando o arquivo como:

```text
Trojan:Script/Wacatac.C!ml
```

### ⚠️ Interpretação

Essa classificação **não significa necessariamente que o projeto seja um trojan tradicional**.

O sufixo `!ml` é compatível com uma classificação baseada em **Machine Learning**, portanto o resultado pode estar relacionado às características e aos comportamentos apresentados pelo binário.

O resultado é utilizado neste projeto como parte do estudo de **detecção comportamental**.

---

## 🧪 Ambiente de testes

Os testes devem ser realizados exclusivamente em:

* Máquina virtual;
* Sistema descartável;
* Arquivos de teste;
* Dados que não sejam pessoais;
* Ambiente sem acesso desnecessário a sistemas externos.

> ⚠️ **Não execute o PoC em computadores de terceiros ou em sistemas contendo dados importantes.**

---

## 📚 Conceitos estudados

Este projeto serve como laboratório para estudar conceitos como:

* Linux permissions;
* Processos e execução de programas;
* ELF;
* Go;
* Segurança de arquivos;
* Detecção heurística;
* Machine Learning aplicado à segurança;
* Análise de malware;
* **Living off the Land (LotL)**;
* Engenharia reversa e análise de binários.

---

## 🚧 Status

**🟡 Experimental / Research**

O projeto está em desenvolvimento e pode sofrer alterações significativas.

---

## ⚖️ Aviso de responsabilidade

Este projeto foi desenvolvido exclusivamente para **pesquisa, aprendizado e testes controlados de segurança**.

O autor não se responsabiliza pelo uso do código em sistemas sem autorização.

**Nunca execute o PoC contra sistemas, arquivos ou dados que não pertençam ao ambiente autorizado de testes.**

---

## 👨‍💻 Autor

Desenvolvido como projeto experimental de estudo em:

**Cybersecurity • Linux • Go • Malware Analysis**

---

### ⭐ Objetivo do projeto

> **Entender como sistemas de segurança detectam comportamentos suspeitos — e não ensinar como contorná-los.**

