# Pipeline DONKI: explosoes solares observadas pela NASA

Projeto de estudo para coletar, tratar e analisar eventos de explosoes solares registrados no endpoint **DONKI/FLR** da NASA.

O notebook consulta a API, salva os dados brutos em JSON, gera uma base tratada em CSV e produz analises exploratorias sobre classes solares, regioes ativas, duracao dos eventos e intensidade estimada.

## Estrutura

```text
.
├── entrada/
│   ├── donki_flr_2026_bruto.json
│   └── donki_flr_2026_tratado.csv
├── notebooks/
│   └── AULA06_DONKI_explosoes_solares_Beatriz_Bonafini.ipynb
├── scripts/
│   └── executar_notebook.ps1
├── .env.example
├── .gitattributes
├── .gitignore
├── README.md
└── requirements.txt
```

## Requisitos

- Python 3.12 ou superior
- Conta/chave da NASA opcional para evitar limite baixo do `DEMO_KEY`

## Como executar

Crie e ative um ambiente virtual:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Instale as dependencias:

```powershell
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

Opcionalmente, configure sua chave da NASA:

```powershell
$env:NASA_API_KEY = "sua_chave_aqui"
```

Execute o notebook:

```powershell
.\scripts\executar_notebook.ps1
```

Se o PowerShell bloquear scripts locais, execute com bypass apenas para este comando:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\executar_notebook.ps1
```

Ou abra manualmente:

```powershell
jupyter lab
```

## Saidas geradas

- `entrada/donki_flr_2026_bruto.json`: resposta bruta da API DONKI/FLR.
- `entrada/donki_flr_2026_tratado.csv`: base limpa e enriquecida para analise.
- Graficos e tabelas ficam registrados nas saidas do notebook executado.

## Observacoes

Por padrao, o notebook usa `DEMO_KEY` caso a variavel `NASA_API_KEY` nao esteja configurada. Essa chave publica tem limite de requisicoes menor; para uso frequente, gere uma chave em <https://api.nasa.gov/>.

Se a API estiver temporariamente indisponivel ou atingir limite de requisicoes, o notebook usa o arquivo `entrada/donki_flr_2026_bruto.json` como cache local, quando ele estiver presente.
