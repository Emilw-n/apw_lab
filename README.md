# Workshop: trading strategies

# Denna workshop så testade vi tre tradingstrategier på data, mean reversion, trend och pairs trading. Vi tränade och utvärderade (på olik data då). 
# Resultatet blev att mean reversion fungerade dåligt, men trend fungerade bra. Mean reversion såg okej ut på träningsdatan men föll ihop på testdatan (Sharpe ca -1.1), så den var bara överanpassad.

# Idéer till slutprojekt. Testa en trendstrategi på riktiga index, t.ex. OMXS30, och jämföra med att bara köpa och hålla.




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
