# 🛰️ Configuração da API Key do Sentinel Hub

## 🔑 Como Obter API Key do Sentinel Hub

### 1. Criar Conta Gratuita
- Acesse: https://www.sentinel-hub.com/
- Clique em **"Sign Up"** ou **"Create Account"**
- Use seu email e crie uma senha
- Confirme seu email

### 2. Acessar o Dashboard
- Faça login na sua conta
- Vá para **"Dashboard"** ou **"My Account"**
- Procure por **"API Keys"** ou **"Credentials"**

### 3. Gerar API Key
- Clique em **"Generate New API Key"**
- Dê um nome para sua chave (ex: "WebGIS Lucélia")
- Copie a chave gerada (algo como: `abc123def456...`)

### 4. Configurar no WebGIS

#### Opção A: Editar o arquivo HTML
1. Abra o arquivo `webgis_lucelia.html`
2. Procure a linha: `const SENTINEL_API_KEY = '';`
3. Cole sua API key entre as aspas: `const SENTINEL_API_KEY = 'sua_api_key_aqui';`

#### Opção B: Usar arquivo de configuração
1. Crie um arquivo `config.js` com:
```javascript
const SENTINEL_API_KEY = 'sua_api_key_aqui';
```

## 🎯 Benefícios da API Key

### ✅ Com API Key:
- **Imagens reais do Sentinel-2**
- **Diferentes composições espectrais**
- **NDVI e NDWI calculados**
- **Imagens atualizadas regularmente**
- **Alta resolução (10m)**

### ❌ Sem API Key:
- **Imagens de satélite públicas**
- **Qualidade limitada**
- **Sem índices espectrais**
- **Menos atualizações**

## 📊 Tipos de Imagens Disponíveis

### 1. RGB (Natural Color)
- **Bandas**: 4 (Red), 3 (Green), 2 (Blue)
- **Uso**: Visualização geral

### 2. False Color (NIR)
- **Bandas**: 8 (NIR), 4 (Red), 3 (Green)
- **Uso**: Análise de vegetação

### 3. NDVI (Índice de Vegetação)
- **Fórmula**: (NIR - Red) / (NIR + Red)
- **Uso**: Saúde da vegetação

### 4. NDWI (Índice de Água)
- **Fórmula**: (Green - NIR) / (Green + NIR)
- **Uso**: Detecção de água

## 🔧 Configuração Atual

O WebGIS está configurado para usar serviços públicos por padrão. Para usar as imagens reais do Sentinel-2:

1. Obtenha sua API key seguindo os passos acima
2. Edite o arquivo `webgis_lucelia.html`
3. Substitua a linha da API key
4. Recarregue a página

## 📞 Suporte

Se precisar de ajuda:
- Documentação: https://docs.sentinel-hub.com/
- Fórum: https://forum.sentinel-hub.com/
- Email: support@sentinel-hub.com

