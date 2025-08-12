# 🚀 Servidor HTTP - WebGIS Lucélia

Este guia explica como usar o servidor HTTP local para rodar o WebGIS Lucélia.

## 📋 Pré-requisitos

- **Python 3.6+** instalado no sistema
- Arquivos GeoJSON na pasta do projeto

## 🎯 Como Iniciar o Servidor

### **Opção 1: Usando o arquivo batch (Windows)**
```bash
# Duplo clique no arquivo
iniciar_servidor.bat
```

### **Opção 2: Usando Python diretamente**
```bash
python server.py
```

### **Opção 3: Usando Python 3 (se necessário)**
```bash
python3 server.py
```

## 🌐 URLs Disponíveis

Após iniciar o servidor, você terá acesso a:

- **WebGIS Principal**: http://localhost:8000/webgis_lucelia.html
- **WebGIS com Upload**: http://localhost:8000/webgis_lucelia_local.html
- **Teste GeoJSON**: http://localhost:8000/test_geojson.html

## 📁 Estrutura de Arquivos

```
📁 Pasta do Projeto/
├── 🌐 server.py                    # Servidor HTTP
├── 🚀 iniciar_servidor.bat         # Script para Windows
├── 📄 webgis_lucelia.html          # WebGIS principal
├── 📄 webgis_lucelia_local.html    # WebGIS com upload
├── 🧪 test_geojson.html            # Arquivo de teste
├── 📊 lucelia.geojson              # Dados do município
├── 🏡 imoveis_rurais_lucelia.geojson  # Dados dos imóveis
└── 📖 README.md                    # Documentação
```

## ⚙️ Configurações do Servidor

- **Porta**: 8000
- **Protocolo**: HTTP
- **CORS**: Habilitado
- **Auto-abertura**: Navegador abre automaticamente

## 🔧 Solução de Problemas

### **Porta 8000 em uso**
```bash
# Edite o arquivo server.py e mude a porta
PORT = 8080  # ou outra porta disponível
```

### **Python não encontrado**
```bash
# Verifique se Python está instalado
python --version
# ou
python3 --version
```

### **Arquivos não carregam**
1. Verifique se os arquivos `.geojson` estão na pasta
2. Abra o console do navegador (F12) para ver erros
3. Use o arquivo de teste para verificar

## 🎨 Funcionalidades do WebGIS

### **Com Servidor HTTP**
- ✅ Carregamento automático dos dados
- ✅ Todas as 4 camadas funcionando
- ✅ 3 mapas de fundo disponíveis
- ✅ Popups informativos
- ✅ Legenda completa
- ✅ Debug integrado

### **Sem Servidor HTTP**
- ⚠️ Problemas de CORS
- ⚠️ Upload manual necessário
- ✅ Funciona com upload de arquivos

## 📱 Compatibilidade

- ✅ Windows
- ✅ macOS
- ✅ Linux
- ✅ Todos os navegadores modernos

## 🛑 Como Parar o Servidor

1. **No terminal**: Pressione `Ctrl+C`
2. **No arquivo batch**: Feche a janela ou pressione qualquer tecla

## 🔍 Debug e Logs

O servidor mostra logs detalhados:
- Arquivos encontrados
- Requisições HTTP
- Erros de carregamento
- Status do servidor

## 📞 Suporte

Se houver problemas:
1. Verifique se Python está instalado
2. Confirme se os arquivos estão na pasta correta
3. Tente uma porta diferente se necessário
4. Use o arquivo de teste para verificar dados

---

**🌍 WebGIS Lucélia - Sistema de Informação Geográfica** 