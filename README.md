# LINC Python Continuation – workshops

| Föreläsning | Notebook |
|---|---|
| Förra: tradingstrategier | [`trading.ipynb`](trading.ipynb) |
| Nuvarande: CAPM, beta och Fama–French | [`capm/capm_linreg.ipynb`](capm/capm_linreg.ipynb) |

---

# Förra föreläsningen: tradingstrategier

## Sammanfattning

Denna workshop så testade vi tre tradingstrategier på data, mean reversion, trend och pairs trading. Vi tränade och utvärderade (på olik data då).
Resultatet blev att mean reversion fungerade dåligt, men trend fungerade bra.

Mean reversion såg okej ut på träningsdatan men föll ihop på testdatan (Sharpe ca -1.1), så den var bara överanpassad.
Pairs trading fungerade inte heller när man satsade på att paren skulle gå ihop igen, men när man vände på det och följde trenden i paret blev det bra.
Att kombinera topp 5 istället för att bara ta den bästa gav ett stabilare resultat. Trend och pair trend ihop gav en Sharpe på ca 1 på testdatan.

## Idéer till slutprojekt

- Testa en trendstrategi på riktiga index, t.ex. OMXS30, och jämföra med att bara köpa och hålla.
- Pairs trading på svenska aktier som rör sig lika, t.ex. storbankerna.

---

# Nuvarande föreläsning: CAPM, beta och Fama–French

Månadsavkastning för Apple (AAPL), JPMorgan (JPM) och marknaden, feb 2015 – dec 2025. Vi skattar beta med linjär regression (OLS), testar CAPM:s krav att alfa är noll och undersöker om Fama–French-faktorerna storlek och värde förklarar mer av avkastningen.

Notebooken ligger i [`capm/`](capm/) och läser datan från `capm/data/`. Öppna den från mappen `capm`, så att sökvägarna stämmer. Den behöver även `scipy` (`pip install scipy` i `.venv`).

## Sammanfattning

*(skrivs)*

## Idéer till slutprojekt

*(skrivs)*

---

# Kom igång

## What you need first

1. **Python 3.10 or newer:** https://www.python.org/downloads/
   Check your version by running `python3 --version` in a terminal.
2. **VS Code:** https://code.visualstudio.com/
3. The **Python** and **Jupyter** extensions in VS Code. Open Extensions (⇧⌘X), search for them by name and install them.

## Install (once)

Open a terminal in this folder and run:

```bash
bash setup.sh
```

On Windows PowerShell, run:

```powershell
.\setup.ps1
```

The script:
- creates a virtual environment in `.venv`
- installs all required packages (numpy, pandas, polars, matplotlib and more)
- registers the Jupyter kernel **Trading workshop (.venv)**
- opens `trading.ipynb` in VS Code

## Run the notebook

Check that the top right corner of the notebook says **Trading workshop (.venv)**. If it doesn't, click there and select it. Then run the cells from top to bottom.

## Troubleshooting

- **"requires the ipykernel package":** the wrong kernel is selected. Select **Trading workshop (.venv)**.
- **"No Python 3.10 or newer found":** install Python from the link above and run `bash setup.sh` again.
- **Start over from scratch:** delete the `.venv` folder and run `bash setup.sh` again.
