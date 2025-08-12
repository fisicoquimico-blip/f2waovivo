# 🚀 Configuração do GitHub Pages

## Passos para Ativar o GitHub Pages

### 1. Acessar as Configurações do Repositório
1. Vá para seu repositório: https://github.com/fisicoquimico-blip/f2waovivo
2. Clique na aba **Settings** (Configurações)
3. Role para baixo até encontrar a seção **Pages**

### 2. Configurar o GitHub Pages
1. Em **Source**, selecione **Deploy from a branch**
2. Em **Branch**, selecione **main** (ou **master** se for o caso)
3. Em **Folder**, deixe como **/ (root)**
4. Clique em **Save**

### 3. Aguardar o Deploy
- O GitHub Pages levará alguns minutos para fazer o deploy
- Você receberá uma notificação quando estiver pronto
- A URL será: **https://fisicoquimico-blip.github.io/f2waovivo**

## 📁 Estrutura dos Arquivos

Certifique-se de que os seguintes arquivos estão no repositório:

```
f2waovivo/
├── index.html                    # Página inicial
├── webgis_lucelia.html          # WebGIS principal
├── lucelia.geojson              # Dados do município
├── imoveis_rurais_lucelia.geojson # Dados dos imóveis
├── README.md                    # Documentação
├── .gitignore                   # Arquivos ignorados
└── .github/workflows/deploy.yml # Workflow de deploy
```

## 🔧 Comandos Git para Upload

Se você ainda não fez o upload dos arquivos, use estes comandos:

```bash
# Inicializar o repositório (se necessário)
git init

# Adicionar o repositório remoto
git remote add origin https://github.com/fisicoquimico-blip/f2waovivo.git

# Adicionar todos os arquivos
git add .

# Fazer o commit
git commit -m "Adicionar WebGIS Lucélia"

# Fazer o push para o GitHub
git push -u origin main
```

## 🌐 URLs de Acesso

- **Página Inicial**: https://fisicoquimico-blip.github.io/f2waovivo
- **WebGIS Direto**: https://fisicoquimico-blip.github.io/f2waovivo/webgis_lucelia.html

## ✅ Verificação

Após o deploy, verifique se:

1. ✅ A página inicial carrega corretamente
2. ✅ O link para o WebGIS funciona
3. ✅ Os mapas carregam sem erros
4. ✅ Os dados GeoJSON são exibidos
5. ✅ A interface é responsiva

## 🐛 Solução de Problemas

### Se os mapas não carregarem:
- Verifique se os arquivos GeoJSON estão no repositório
- Confirme se as URLs dos arquivos estão corretas
- Verifique o console do navegador para erros

### Se o GitHub Pages não funcionar:
- Verifique se o repositório é público
- Confirme se a branch está configurada corretamente
- Aguarde alguns minutos para o deploy

## 📞 Suporte

Se encontrar problemas:
1. Verifique as issues do repositório
2. Consulte a documentação do GitHub Pages
3. Entre em contato através das issues do GitHub
