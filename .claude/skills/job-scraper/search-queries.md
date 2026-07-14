# Search Queries for Job Scraper

<!-- Configurado para André M. de Jesus Júnior — SSO (Segurança + Enfermagem do Trabalho), Brasil, aberto a realocação nacional. -->

> **Nota sobre portais:** os CLIs embutidos (`jobindex`, `jobnet`, `jobbank`, `jobdanmark`) são da Dinamarca e **não se aplicam ao Brasil**. As buscas abaixo usam LinkedIn e portais brasileiros via Google `site:`. Para um CLI dedicado a um portal BR, use `/add-portal`.

## Search Sites

Primary (mercado brasileiro):
- **linkedin.com/jobs** - vagas do LinkedIn (filtro: Brasil / remoto / Bahia)
- **br.indeed.com** - maior board geral do Brasil
- **catho.com.br** - board generalista
- **gupy.io** - ATS muito usado por grandes empresas brasileiras
- **vagas.com.br** - board generalista
- **infojobs.com.br** - board generalista

Secondary (páginas de carreira de empresas do setor):
- Buscas no Google com `site:` para concessionárias de energia, empresas eólicas e de telecom

## Query Categories

As queries são agrupadas por prioridade. Combine com termos de localização quando o site permitir (Brasil, remoto, Bahia, Salvador).

### Priority 1: Segurança do Trabalho (setor elétrico/energia)

Direção principal e mais desejada.

```
site:linkedin.com/jobs "Técnico de Segurança do Trabalho" (setor elétrico OR energia OR eólica OR telecom)
site:linkedin.com/jobs "Técnico de Segurança do Trabalho" NR-10 NR-35 Brasil
site:br.indeed.com "Técnico de Segurança do Trabalho" energia
site:gupy.io "Técnico de Segurança do Trabalho" NR-35
site:vagas.com.br "Técnico Segurança do Trabalho" elétrico
```

### Priority 2: Saúde e Segurança Ocupacional / Enfermagem do Trabalho

Interseção SSO — o posicionamento híbrido de André.

```
site:linkedin.com/jobs ("Enfermeiro do Trabalho" OR "Saúde e Segurança Ocupacional" OR SSO) Brasil
site:linkedin.com/jobs ("Analista de SST" OR "Especialista em SSO") energia OR indústria
site:br.indeed.com "Enfermeiro do Trabalho"
site:gupy.io ("Saúde e Segurança do Trabalho" OR SSMA OR SSO)
site:catho.com.br "Enfermeiro do Trabalho" OR "Técnico de Segurança"
```

### Priority 3: Qualidade / Auditoria / QMSS (roles adjacentes)

Roles que André pode assumir com a base de ISO 9001, SoftExpert e Power BI.

```
site:linkedin.com/jobs ("Analista da Qualidade" OR "Auditor Interno" OR QMSS) "ISO 9001"
site:br.indeed.com ("Assistente da Qualidade" OR QMSS) eólica OR indústria
site:gupy.io ("Analista de Qualidade" OR SGI) "ISO 9001"
```

### Priority 4: Rede mais ampla (SST em geral)

Rede mais larga para funções de SST em qualquer setor.

```
site:linkedin.com/jobs ("Assistente de Segurança do Trabalho" OR "Auxiliar de SST" OR "Consultor de Segurança do Trabalho") Brasil
site:br.indeed.com "Segurança do Trabalho" (CIPA OR PGR OR PCMSO)
site:vagas.com.br "Técnico de Segurança do Trabalho"
site:infojobs.com.br "Segurança do Trabalho"
```

## Location Filter

André está **aberto a realocação nacional**, então a localização raramente elimina uma vaga. Priorize por conveniência:
- **Ideal:** Jacobina/BA e região; vagas **remotas/híbridas**
- **Aceitável:** toda a Bahia (Salvador, Feira de Santana, Camaçari, etc.)
- **Aceitável com mudança:** outros estados — confirmar auxílio-realocação/mudança
- **Sinalizar:** vagas com viagens internacionais frequentes (discutir com André)

## Date Filter

Incluir apenas vagas publicadas nos últimos 14 dias, ou com prazo de candidatura ainda aberto. Se a data não for determinável, incluir mas sinalizar como "data desconhecida".

## Adapting Queries

Se o usuário especificar um foco (ex.: `/scrape energia eólica`), selecione as queries da categoria correspondente e gere 2-3 queries customizadas para esse foco.
