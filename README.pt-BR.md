# BerkleOS GNU/Linux

**Free by design.**

BerkleOS é um projeto independente de distribuição GNU/Linux baseado no GNU Guix, com a proposta de incluir exclusivamente software livre. O projeto prioriza a liberdade dos usuários, configurações reproduzíveis, segurança e desenvolvimento transparente.

[Read in English](README.md)

## Estado do projeto

Em desenvolvimento inicial. Ainda não existe uma imagem de instalação publicada. Linux-libre 7.4 é a série de kernel prevista; ainda são necessários build autenticado exclusivamente com GNU Guix, auditoria de dependências e testes de instalação e inicialização. BerkleOS busca atender às [diretrizes GNU para distribuições livres](https://www.gnu.org/distros/free-system-distribution-guidelines.html). O projeto ainda não possui endosso da Free Software Foundation.

## Princípios

- Respeitar as quatro liberdades essenciais do software livre.
- Distribuir somente programas, firmwares e dados funcionais livres; auditar dependências e recursos incluídos.
- Não incluir recomendações ou mecanismos de instalação de software não livre.
- Fornecer fontes, procedimentos de build e configurações reproduzíveis com entradas autenticadas.
- Documentar limitações de hardware e segurança com transparência.

Materiais originais do projeto são licenciados sob GPL-3.0-or-later, salvo indicação em contrário. Componentes de terceiros mantêm suas respectivas licenças livres. Consulte [LICENSE](LICENSE) e [CONTRIBUTING.md](CONTRIBUTING.md).

### Identidade no terminal

O candidato live exibe por padrão **Berkle OS Gnu+Linux System** no Fastfetch e Pfetch, com a arte original da Security Ops sob [CC BY-SA 4.0](modules/berkle-os/terminal-art/ARTWORK-LICENSE.md). As ferramentas mostram o kernel e o hardware reais. Ainda faltam a build da ISO exclusivamente GNU Guix e a validação do sistema instalado.

Reporte possíveis conteúdos não livres pela [política de comunicação e correção](CONTRIBUTING.md#reporting-nonfree-content).
