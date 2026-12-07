# Resumo do FitPro

## O que é
Plataforma online (SaaS) para várias academias. Cada dono cadastra sua academia e recebe um código de convite. Alunos e equipe entram com esse código. Os dados de uma academia ficam isolados das outras.

Perfis: Dono, Admin, Personal e Aluno. Cada um vê apenas o que pode acessar.

## O que já tem
- Página inicial de apresentação, login, cadastro (academia ou membro por convite) e recuperação de senha
- Painel com indicadores
- Alunos, planos, matrículas e recepção (controle de entrada)
- Financeiro: mensalidades, geradas automaticamente todo dia 1º, além do botão manual
- Caixa (PDV) com controle de estoque seguro e vendas registradas
- Biometria e reconhecimento facial
- Treinos com controle de carga, avaliação física, medidas e fotos de evolução
- Plano alimentar, grade de aulas com reservas
- Ranking com pontos e conquistas
- Relatórios em CSV, auditoria e configurações da academia
- Recursos com IA
- Limite de 5 tentativas de cadastro por hora

## Bugs e pendências conhecidos
1. Ainda existem 3 academias antigas no banco ("Xtreme workout" x2 e "Xtrme"). Se forem testes, devem ser removidas.
2. As contas de teste da FitPro Matriz usam senhas conhecidas. Não devem ir para uso real.
3. Há um alerta de segurança aceito: a função que finaliza vendas do caixa fica disponível a usuários logados. Ela confere as permissões sozinha.
4. A geração automática de mensalidades ainda não foi vista rodando. A primeira execução será em 1º de dezembro.
5. Não há pagamento online real: hoje o pagamento é só marcado como pago.
6. Exclusões são definitivas, sem lixeira nem histórico.
7. Faltam testes do fluxo completo (cadastro, matrícula, pagamento e entrada).
Hoje o sistema compila sem erros e não há falhas registradas na tela.

## O que pode ser implementado
1. Cobrança online (Pix, cartão e assinatura) com baixa automática
2. Lembretes de vencimento e cobrança por e-mail ou WhatsApp
3. Painel financeiro com receita, inadimplência, ticket médio e comparação entre meses
4. Assistente de boas-vindas para o dono de uma nova academia
5. Ficha completa do aluno numa única tela, alerta de aniversário, trancamento e cancelamento com motivo
6. Aulas: reservas futuras, lista de espera e aulas recorrentes
7. Relatórios em PDF
8. Lixeira para exclusões
9. Tema claro e escuro
10. Cobrança da mensalidade do próprio FitPro às academias (planos SaaS)
11. Testes automáticos do fluxo principal

## Ordem sugerida
Limpar as academias antigas, depois pagamentos online e lembretes, depois o painel financeiro, depois a ficha do aluno e o assistente de boas-vindas.
