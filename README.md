# LINC Python Continuation – workshops

| Föreläsning | Notebook |
|---|---|
| Förra: tradingstrategier | [`trading.ipynb`](trading.ipynb) |
| Nuvarande: Monte Carlo | [`monte_carlo/apw3_live.ipynb`](monte_carlo/apw3_live.ipynb) |

---


## workshop trading strategier

Denna workshop så testade vi tre tradingstrategier på data, mean reversion, trend och pairs trading. Vi tränade och utvärderade (på olik data då).
Resultatet blev att mean reversion fungerade dåligt, men trend fungerade bra.

Mean reversion såg okej ut på träningsdatan men föll ihop på testdatan (Sharpe ca -1.1), så den var bara överanpassad.
Pairs trading fungerade inte heller när man satsade på att paren skulle gå ihop igen, men när man vände på det och följde trenden i paret blev det bra.
Att kombinera topp 5 istället för att bara ta den bästa gav ett stabilare resultat. Trend och pair trend ihop gav en Sharpe på ca 1 på testdatan.

- Testa en trendstrategi på riktiga index, t.ex. OMXS30, och jämföra med att bara köpa och hålla.
- Pairs trading på svenska aktier som rör sig lika, t.ex. storbankerna.


## Nuvarande föreläsning: Monte Carlo

Notebooken ligger i [`monte_carlo/`](monte_carlo/)

## Sammanfattning

Denna workshop så gick vi igenom Monte Carlo, alltså att man skattar ett väntevärde genom att ta medelvärdet av massa slumpdragningar. Felet minskar som 1/√n, så man behöver 100 gånger fler dragningar för att få 10 gånger mindre fel.
Först skattade vi pi genom att slumpa punkter i en kvadrat och kolla hur många som hamnade i kvartscirkeln, det gav ca 3.14 med 100 000 punkter.
Sen prissatte vi en köpoption genom att simulera slutkursen med GBM. Monte Carlo gav ca 7.12 och Black–Scholes ger 7.13, så det stämde bra.
Sist körde vi ett partikelfilter för att följa ett dolt tillstånd från brusiga mätningar, och jämförde med Kalmanfiltret som är det exakta svaret när modellen är linjär. Partikelfiltret hamnade nära Kalman.

## Modell till slutprojektet

Jag tänker använda ett Kalmanfilter.
Priserna är brusiga, men under bruset finns en dold trend, och det är precis det ett Kalmanfilter skattar. Förra föreläsningen var det trend som fungerade, så då är det rimligt att försöka mäta trenden bättre istället för att bara summera gamla avkastningar.
Filtret använder bara data fram till idag, så det blir ingen look-ahead. Signalen blir också jämnare, vilket betyder färre affärer och lägre trading-kostnader.
Jag tar Kalman och inte partikelfiltret, eftersom modellen är linjär. Då ger Kalman det exakta svaret och är mycket snabbare, och partikelfiltret gav ungefär samma resultat i notebooken.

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
