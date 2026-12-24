# Diagnóstico Básico de Rede e Sistema (Ambiente Local)

Conjunto simples de verificações em linha de comando para inspecionar interfaces de rede, portas em escuta e uso de disco na própria máquina ou em laboratório local.

## 📌 Objetivo
Praticar comandos fundamentais de administração de sistemas e redes úteis para suporte técnico, troubleshooting e segurança defensiva.

## ▶️ Como executar (Linux / WSL)
1. Dê permissão de execução ao script na sua máquina local:

chmod +x diagnostico_local.sh

2. Execute o script:

./diagnostico_local.sh

## 🛠️ Conceitos praticados
- Identificação de endereços IP e interfaces de rede
- Leitura de portas e serviços em escuta no sistema local
- Verificação básica de espaço em disco e ambiente do usuário

#!/usr/bin/env bash
# Script simples de diagnóstico local em ambiente autorizado.

echo "=== Data e Hora ==="
date

echo -e "\n=== Usuário e Hostname ==="
whoami
hostname

echo -e "\n=== Interfaces de Rede e Endereços IP ==="
ip -br addr 2>/dev/null || ifconfig 2>/dev/null

echo -e "\n=== Portas e Sockets em Escuta (Local) ==="
ss -tuln 2>/dev/null || netstat -tuln 2>/dev/null

echo -e "\n=== Uso de Disco ==="
df -h --total | tail -n 5
