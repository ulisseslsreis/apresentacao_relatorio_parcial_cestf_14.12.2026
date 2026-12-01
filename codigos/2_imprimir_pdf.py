"""Imprime a apresentação reveal.js em PDF pelo protocolo DevTools do Chrome.

Uso: python codigos/2_imprimir_pdf.py http://localhost:PORTA/index.html?print-pdf SAIDA.pdf
Requer o pacote websocket-client e o Google Chrome instalado no macOS.
Abre a URL com ?print-pdf, espera as fontes e o layout de impressão do
reveal.js e chama Page.printToPDF com preferCSSPageSize (uma página por slide).
"""
import base64, json, subprocess, sys, tempfile, time, urllib.request
import websocket

URL, SAIDA = sys.argv[1], sys.argv[2]
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
PORTA = 9333
perfil = tempfile.mkdtemp(prefix="perfil_chrome_")
proc = subprocess.Popen([CHROME, "--headless=new", "--disable-gpu", f"--remote-debugging-port={PORTA}",
                         f"--user-data-dir={perfil}", "about:blank"],
                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
try:
    for _ in range(50):
        try:
            alvos = json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORTA}/json"))
            break
        except Exception:
            time.sleep(0.2)
    pagina = [a for a in alvos if a["type"] == "page"][0]
    ws = websocket.create_connection(pagina["webSocketDebuggerUrl"], timeout=120)
    contador = [0]

    def chamar(metodo, **params):
        contador[0] += 1
        ws.send(json.dumps({"id": contador[0], "method": metodo, "params": params}))
        while True:
            msg = json.loads(ws.recv())
            if msg.get("id") == contador[0]:
                if "error" in msg:
                    raise RuntimeError(msg["error"])
                return msg.get("result", {})

    def avaliar(expr):
        return chamar("Runtime.evaluate", expression=expr, awaitPromise=True, returnByValue=True)["result"].get("value")

    chamar("Page.enable")
    chamar("Page.navigate", url=URL)
    # espera o reveal.js montar as páginas de impressão e as fontes carregarem
    for _ in range(120):
        time.sleep(0.5)
        pronto = avaliar("document.readyState === 'complete' && document.fonts.status === 'loaded' "
                         "&& document.querySelectorAll('.pdf-page').length")
        if pronto:
            break
    time.sleep(2)
    n = avaliar("document.querySelectorAll('.pdf-page').length")
    print("páginas de impressão:", n)
    r = chamar("Page.printToPDF", printBackground=True, preferCSSPageSize=True,
               displayHeaderFooter=False, marginTop=0, marginBottom=0, marginLeft=0, marginRight=0)
    open(SAIDA, "wb").write(base64.b64decode(r["data"]))
    print("gravado:", SAIDA)
finally:
    proc.terminate()
