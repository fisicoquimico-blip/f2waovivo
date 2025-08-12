# 🔧 Solução de Problemas - WebGIS Lucélia

## ❌ "A página não está abrindo"

### 🔍 Diagnóstico Rápido

1. **Execute o script de verificação**:
   ```bash
   verificar_status.bat
   ```

2. **Teste localmente primeiro**:
   ```bash
   testar_local.bat
   ```

## 🚀 Soluções por Tipo de Problema

### 1. Problema: "Página não encontrada" (404)

**Causas possíveis:**
- Arquivos não foram enviados para o GitHub
- GitHub Pages não está ativado
- Branch incorreta configurada

**Soluções:**

#### A) Se você ainda não fez upload:
```bash
# Execute o script de upload
upload_to_github.bat
```

#### B) Se já fez upload mas não funciona:
1. Vá para: https://github.com/fisicoquimico-blip/f2waovivo
2. Clique em **Settings**
3. Role para baixo até **Pages**
4. Configure:
   - Source: "Deploy from a branch"
   - Branch: "main" (ou "master")
   - Folder: "/ (root)"
5. Clique **Save**
6. Aguarde 2-5 minutos

### 2. Problema: "Mapas não carregam"

**Causas possíveis:**
- Arquivos GeoJSON não estão no repositório
- Erro de CORS
- Problemas de rede

**Soluções:**

#### A) Verificar arquivos GeoJSON:
```bash
# Execute o script de verificação
verificar_status.bat
```

#### B) Testar localmente:
```bash
# Execute o servidor local
testar_local.bat
```

#### C) Verificar console do navegador:
1. Abra o WebGIS
2. Pressione F12
3. Vá para aba "Console"
4. Procure por erros em vermelho

### 3. Problema: "Erro de CORS"

**Solução:**
- Os arquivos GeoJSON devem estar no mesmo repositório
- Não use URLs externas para os dados

### 4. Problema: "Git não está instalado"

**Solução:**
1. Baixe o Git: https://git-scm.com/
2. Instale seguindo as instruções
3. Reinicie o computador
4. Execute novamente os scripts

## 🧪 Testes Passo a Passo

### Teste 1: Verificar Arquivos Locais
```bash
# Execute este comando
verificar_status.bat
```

**Resultado esperado:**
- ✅ Todos os arquivos encontrados
- ✅ Git instalado
- ✅ Repositório configurado

### Teste 2: Testar Localmente
```bash
# Execute este comando
testar_local.bat
```

**Resultado esperado:**
- Servidor inicia na porta 8000
- Página carrega em http://localhost:8000
- Mapas funcionam corretamente

### Teste 3: Verificar GitHub
1. Acesse: https://github.com/fisicoquimico-blip/f2waovivo
2. Verifique se os arquivos estão lá
3. Vá em Settings > Pages
4. Confirme se está configurado

## 📋 Checklist de Verificação

### ✅ Arquivos Necessários
- [ ] `index.html`
- [ ] `webgis_lucelia.html`
- [ ] `lucelia.geojson`
- [ ] `imoveis_rurais_lucelia.geojson`
- [ ] `README.md`
- [ ] `.gitignore`

### ✅ Configuração Git
- [ ] Git instalado
- [ ] Repositório inicializado
- [ ] Arquivos enviados para GitHub
- [ ] GitHub Pages ativado

### ✅ Funcionamento
- [ ] Página inicial carrega
- [ ] Link para WebGIS funciona
- [ ] Mapas carregam
- [ ] Dados GeoJSON aparecem
- [ ] Interface responsiva

## 🆘 Comandos de Emergência

### Resetar Repositório
```bash
# Remover configuração Git atual
rmdir /s .git

# Inicializar novamente
git init
git remote add origin https://github.com/fisicoquimico-blip/f2waovivo.git
git add .
git commit -m "Reset e reupload do WebGIS"
git push -u origin main --force
```

### Forçar Deploy
```bash
# Fazer commit vazio para forçar deploy
git commit --allow-empty -m "Forçar deploy"
git push
```

## 📞 Suporte Adicional

Se nada funcionar:

1. **Verifique a documentação**: `INSTRUCOES_GITHUB.md`
2. **Abra uma issue** no repositório GitHub
3. **Verifique logs** do navegador (F12 > Console)
4. **Teste em navegador diferente** (Chrome, Firefox, Edge)

## 🌐 URLs de Teste

- **Local**: http://localhost:8000
- **GitHub Pages**: https://fisicoquimico-blip.github.io/f2waovivo
- **WebGIS Direto**: https://fisicoquimico-blip.github.io/f2waovivo/webgis_lucelia.html

---

**💡 Dica**: Sempre teste localmente primeiro antes de fazer upload!
