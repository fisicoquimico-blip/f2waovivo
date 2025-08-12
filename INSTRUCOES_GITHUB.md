# 🌐 Como Publicar seu WebGIS no GitHub Pages

## 📋 Pré-requisitos

1. **Conta no GitHub** ✅ (você já tem)
2. **Repositório criado** ✅ (https://github.com/fisicoquimico-blip/f2waovivo)
3. **Git instalado** no seu computador
4. **Todos os arquivos** do WebGIS na pasta

## 🚀 Passo a Passo

### 1. Preparar os Arquivos

Certifique-se de que você tem estes arquivos na sua pasta:

```
📁 Seu Projeto/
├── 📄 index.html                    # Página inicial (criado)
├── 📄 webgis_lucelia.html          # WebGIS principal
├── 📄 lucelia.geojson              # Dados do município
├── 📄 imoveis_rurais_lucelia.geojson # Dados dos imóveis
├── 📄 README.md                    # Documentação
├── 📄 .gitignore                   # Arquivos ignorados
├── 📄 upload_to_github.bat         # Script de upload (criado)
└── 📁 .github/workflows/deploy.yml # Workflow (criado)
```

### 2. Opção A: Upload Automático (Recomendado)

1. **Execute o script** `upload_to_github.bat` clicando duas vezes nele
2. **Siga as instruções** que aparecerem na tela
3. **Aguarde** o processo terminar

### 3. Opção B: Upload Manual

Se preferir fazer manualmente, abra o PowerShell na pasta e execute:

```powershell
# Inicializar Git
git init

# Adicionar repositório remoto
git remote add origin https://github.com/fisicoquimico-blip/f2waovivo.git

# Adicionar arquivos
git add .

# Fazer commit
git commit -m "Adicionar WebGIS Lucélia"

# Fazer upload
git push -u origin main
```

### 4. Ativar o GitHub Pages

1. **Vá para** https://github.com/fisicoquimico-blip/f2waovivo
2. **Clique em** "Settings" (aba superior)
3. **Role para baixo** até encontrar "Pages"
4. **Configure**:
   - Source: "Deploy from a branch"
   - Branch: "main" (ou "master")
   - Folder: "/ (root)"
5. **Clique em** "Save"

### 5. Aguardar o Deploy

- ⏱️ **Tempo**: 2-5 minutos
- 📧 **Notificação**: Você receberá um email quando estiver pronto
- 🌐 **URL**: https://fisicoquimico-blip.github.io/f2waovivo

## ✅ Verificar se Funcionou

1. **Acesse** a URL: https://fisicoquimico-blip.github.io/f2waovivo
2. **Verifique** se a página inicial carrega
3. **Clique** em "Acessar WebGIS"
4. **Teste** se os mapas carregam
5. **Verifique** se os dados aparecem

## 🐛 Problemas Comuns

### ❌ "Página não encontrada"
- Aguarde mais alguns minutos
- Verifique se o GitHub Pages está ativado
- Confirme se os arquivos foram enviados

### ❌ "Mapas não carregam"
- Verifique se os arquivos GeoJSON estão no repositório
- Abra o console do navegador (F12) para ver erros
- Confirme se as URLs estão corretas

### ❌ "Erro de CORS"
- Os arquivos GeoJSON devem estar no mesmo repositório
- Verifique se não há referências a arquivos externos

## 📱 Testar em Diferentes Dispositivos

- ✅ **Desktop**: Chrome, Firefox, Edge
- ✅ **Mobile**: Android, iPhone
- ✅ **Tablet**: iPad, Android

## 🔄 Atualizações Futuras

Para fazer alterações:

1. **Edite** os arquivos localmente
2. **Execute** novamente o script `upload_to_github.bat`
3. **Aguarde** o deploy automático

## 📞 Suporte

Se tiver problemas:

1. **Verifique** este guia novamente
2. **Consulte** a documentação do GitHub Pages
3. **Abra uma issue** no repositório
4. **Entre em contato** através do GitHub

---

**🎉 Parabéns! Seu WebGIS estará disponível publicamente!**
