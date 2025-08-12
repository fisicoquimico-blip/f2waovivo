#!/usr/bin/env python3
"""
Servidor HTTP simples para WebGIS Lucélia
Execute este arquivo para iniciar o servidor local
"""

import http.server
import socketserver
import os
import webbrowser
from pathlib import Path

# Configurações do servidor
PORT = 8000
DIRECTORY = os.getcwd()

class CustomHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)
    
    def end_headers(self):
        # Adicionar headers para permitir CORS
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        super().end_headers()
    
    def log_message(self, format, *args):
        # Log personalizado
        print(f"[{self.log_date_time_string()}] {format % args}")

def main():
    """Função principal para iniciar o servidor"""
    
    # Verificar se os arquivos necessários existem
    required_files = [
        'webgis_lucelia.html',
        'webgis_lucelia_local.html',
        'test_geojson.html'
    ]
    
    print("🌍 WebGIS Lucélia - Servidor HTTP")
    print("=" * 50)
    
    # Verificar arquivos
    missing_files = []
    for file in required_files:
        if not os.path.exists(file):
            missing_files.append(file)
    
    if missing_files:
        print("⚠️  Arquivos não encontrados:")
        for file in missing_files:
            print(f"   - {file}")
        print()
    
    # Mostrar arquivos disponíveis
    print("📁 Arquivos disponíveis:")
    for file in os.listdir('.'):
        if file.endswith(('.html', '.geojson', '.md')):
            print(f"   ✅ {file}")
    
    print()
    print(f"🚀 Iniciando servidor na porta {PORT}...")
    print(f"📂 Diretório: {DIRECTORY}")
    print()
    
    try:
        # Criar o servidor
        with socketserver.TCPServer(("", PORT), CustomHTTPRequestHandler) as httpd:
            print(f"✅ Servidor iniciado com sucesso!")
            print(f"🌐 URL: http://localhost:{PORT}")
            print()
            print("📋 URLs disponíveis:")
            print(f"   • WebGIS Principal: http://localhost:{PORT}/webgis_lucelia.html")
            print(f"   • WebGIS com Upload: http://localhost:{PORT}/webgis_lucelia_local.html")
            print(f"   • Teste GeoJSON: http://localhost:{PORT}/test_geojson.html")
            print()
            print("💡 Dica: O navegador deve abrir automaticamente")
            print("🛑 Para parar o servidor, pressione Ctrl+C")
            print()
            
            # Abrir o navegador automaticamente
            try:
                webbrowser.open(f'http://localhost:{PORT}/webgis_lucelia_local.html')
                print("🌐 Navegador aberto automaticamente!")
            except:
                print("⚠️  Não foi possível abrir o navegador automaticamente")
                print("   Abra manualmente: http://localhost:8000/webgis_lucelia_local.html")
            
            print()
            print("⏳ Aguardando conexões...")
            
            # Manter o servidor rodando
            httpd.serve_forever()
            
    except KeyboardInterrupt:
        print("\n🛑 Servidor parado pelo usuário")
    except OSError as e:
        if e.errno == 48:  # Address already in use
            print(f"❌ Erro: Porta {PORT} já está em uso")
            print("   Tente parar outros servidores ou use uma porta diferente")
        else:
            print(f"❌ Erro ao iniciar servidor: {e}")
    except Exception as e:
        print(f"❌ Erro inesperado: {e}")

if __name__ == "__main__":
    main() 