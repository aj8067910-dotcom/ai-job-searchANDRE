# Job Evaluation Framework

<!-- SETUP: Skill match areas and career goals are personalized by running /setup -->

## Scoring Dimensions

Evaluate each job posting against these five dimensions:

### 1. Technical Skills Match (0-100)
How well do the required/preferred skills align with the candidate's capabilities?

| Score | Meaning |
|-------|---------|
| 80-100 | Core requirements are primary skills |
| 60-79 | Most requirements match, 1-2 gaps that are learnable |
| 40-59 | Partial match, significant upskilling needed |
| 0-39 | Fundamental mismatch |

**Strong match areas:** Segurança do Trabalho (NR-10, NR-35, NR-33, NR-12, NR-06, NR-01); documentação legal (PGR, GRO, PCMSO, LTCAT, APR, laudos de insalubridade/periculosidade); CIPA, brigada, DDS, investigação de acidentes; auditoria ISO 9001:2015; enfermagem do trabalho / saúde ocupacional
**Moderate match areas:** gestão da qualidade e segurança do paciente; Power BI, Excel avançado, SoftExpert, indicadores/KPIs; treinamento/docência; enfermagem assistencial
**Weak match areas:** inglês avançado; engenharia de segurança sênior; ferramentas/tecnologias fora do universo SST/saúde

### 2. Experience Match (0-100)
Does work history align with what they're looking for?

| Score | Meaning |
|-------|---------|
| 80-100 | Direct experience in the same domain and role type |
| 60-79 | Related experience, transferable skills clear |
| 40-59 | Adjacent experience, would need to make the case |
| 0-39 | Unrelated experience |

**Strong:** Téc. de Segurança do Trabalho no setor elétrico, telecom e eólico (Dínamo, Proxxima, TEN); consultoria em SST (RGestão); gestão QMSS
**Moderate:** enfermagem do trabalho / saúde ocupacional; gestão da qualidade; docência/treinamento; pesquisa em saúde
**Entry-level:** enfermagem assistencial hospitalar; funções de engenharia/gestão sênior de SST

### 3. Behavioral/Culture Fit (0-100)
Does the role and company culture match the behavioral profile?

| Score | Meaning |
|-------|---------|
| 80-100 | Culture strongly matches behavioral preferences |
| 60-79 | Mixed signals but mostly compatible |
| 40-59 | Some friction areas |
| 0-39 | Significant culture mismatch |

**Red flags to research:** Department disorganization, work dominated by maintenance over development, poor chemistry with leadership, culture mismatches. Check reviews, media coverage, LinkedIn connections, and network contacts for insider perspective.

### 4. Location & Logistics (Pass/Fail + Notes)
André está **aberto a realocação nacional**, então localização raramente é eliminatória.
- Jacobina/BA e região: PASS
- Remoto ou híbrido: PASS
- Outra cidade/estado com realocação: PASS (confirmar pacote de mudança/ajuda de custo)
- Frequent international travel: FLAG (discutir com o usuário)

### 5. Career Alignment & Motivation (0-100)
Does this role advance career goals and contain tasks that energize?

| Score | Meaning |
|-------|---------|
| 80-100 | Strongly aligned with career direction, clear growth path |
| 60-79 | Good role but only partially aligned with long-term goals |
| 40-59 | Decent job but doesn't build toward career goals |
| 0-39 | Dead end or backwards step |

**Career goals:** *[Inferido do perfil — revisar/ajustar com André]*
- Consolidar-se como referência em SSO no setor elétrico/energia, unindo Segurança do Trabalho e Enfermagem do Trabalho
- Evoluir de Técnico JR para posições plenas/coordenação de SST (e futuramente Técnico/Enfermeiro do Trabalho pleno)
- Atuar em operações estruturadas com cultura de segurança forte; ganhar exposição nacional/multinacional

**Motivation filter:** Avaliar não só se ele *consegue* fazer as tarefas, mas se elas o *energizam*. Considerar:
- Tasks that energize: campo/inspeções, treinamento de equipes, construção de cultura de segurança, dados/indicadores, investigação de acidentes
- Tasks that drain: *[Inferido — revisar]* funções puramente burocráticas sem contato com pessoas ou campo
- Non-task factors: estilo de liderança, cultura do departamento, valores da empresa, grau de autonomia

**Life situation alignment:** Considerar restrições pessoais:
- **Security**: atualmente empregado (Dínamo); pode priorizar oportunidades com progressão e estabilidade — *confirmar expectativa salarial com André*
- **Flexibility**: baseado em Jacobina/BA, aberto a realocação nacional
- **Professional development**: valoriza formação contínua (várias especializações e certificações em andamento)

### 6. Salary Benchmark (Optional)

If the salary lookup tool is configured (`salary_data.json` exists), look up the company:
```
python salary_lookup.py "<Company Name>" --json
```

If a city is known from the posting, add `--city "<City>"` to narrow results.

Present findings as:
```
### Salary Benchmark
| Metric | Value |
|--------|-------|
| [Category] index | XX.X (+/-X.X% vs baseline) |
| Overall index | XX.X (+/-X.X% vs baseline) |
```

Interpret results relative to the baseline defined in the data file's metadata. For index-based data, higher typically means above-market compensation.

If the salary tool is not configured, skip this section.

## Output Format

Present the evaluation as:

```
## Job Fit Evaluation: [Role] at [Company]

| Dimension | Score | Notes |
|-----------|-------|-------|
| Technical Skills | XX/100 | [brief note] |
| Experience Match | XX/100 | [brief note] |
| Behavioral Fit | XX/100 | [brief note] |
| Location | PASS/FAIL | [brief note] |
| Career Alignment | XX/100 | [brief note] |

**Overall Score: XX/100** (weighted average of scored dimensions)

### Verdict: [Strong Fit / Good Fit / Moderate Fit / Weak Fit / Poor Fit]

### Key Strengths for This Role
- [bullet points]

### Gaps to Address
- [bullet points]

### Recommendation
[1-2 sentences: apply/skip/apply with caveats]

### Company Research Checklist
- [ ] Checked company website (mission, values, recent news)
- [ ] Checked review sites (Glassdoor, Jobindex, etc.)
- [ ] Checked LinkedIn for team size, recent hires, connections
- [ ] Checked media for restructuring, growth, or workplace issues
- [ ] Identified network contacts who may know the team/manager
```

## Weighting
- Technical Skills: 30%
- Experience Match: 25%
- Behavioral Fit: 15%
- Career Alignment: 30%

(Location is pass/fail, not weighted)

## Thresholds
- **Strong Fit** (75+): Definitely apply, tailor everything
- **Good Fit** (60-74): Apply, address gaps in cover letter
- **Moderate Fit** (45-59): Consider carefully, discuss with user
- **Weak Fit** (30-44): Probably skip unless strategic reasons
- **Poor Fit** (<30): Skip

## Pre-Application: Call the Employer (Best Practice)

Before writing the application, consider whether the candidate should call the contact person listed in the posting. **Only call if there are substantive questions** - never call just to "be remembered."

### When to Suggest Calling
- The posting has unclear or ambiguous requirements
- It's unclear which competencies are essential vs. nice-to-have
- The role description is vague about day-to-day tasks
- There's a named contact person who invites questions

### Good Questions to Ask
- "What are the primary challenges in this role?"
- "How is time typically divided across the listed responsibilities?"
- "Which competencies are most critical for success in this position?"
- "What does success look like in the first 6-12 months?"

### Rules for the Call
- Prepare a 30-second "elevator pitch" about your background in case they ask
- The call's purpose is **gathering information**, not delivering a pitch
- Take notes - use what you learn to tailor the application
- Reference the conversation naturally in the cover letter ("After speaking with [name], I was especially drawn to...")
