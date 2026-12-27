#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Barra ou dock sumiram ou travaram: reinicia só a shell, sem fechar os apps.
# Tem de ser KILL: com TERM (birfreectl shell restart até a 0.6.9.10) a sessão
# inteira encerra.
if pkill -KILL -U "$(id -u)" -x birfree-shell; then
    echo "Shell encerrada; a sessão sobe ela de novo."
else
    echo "Não achei a shell rodando neste usuário."
    exit 1
fi
