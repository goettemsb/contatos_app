# 📱 Agenda de Contatos - Flutter + SQLite  

Este é um projeto desenvolvido como parte do **Santander Bootcamp 2025 - Mobile com Flutter**, em parceria com a [Digital Innovation One (DIO)](https://www.dio.me).  

O objetivo é criar um **aplicativo de agenda de contatos**, onde é possível cadastrar pessoas, incluindo **nome, telefone e foto tirada com a câmera**, persistindo os dados em um **banco local SQLite**.  

---

## 📋 Funcionalidades  

- ✅ Criar novo contato com **foto, nome e telefone**  
- ✅ Tirar **foto com a câmera** para usar como perfil  
- ✅ Salvar apenas o **path da imagem** no banco de dados  
- ✅ Listar todos os contatos em uma listagem com **foto + informações**  
- ✅ Editar contato existente  
- ✅ Excluir contato da base de dados  
- ✅ Dados persistidos localmente com **SQLite**  

---

## 🛠️ Tecnologias e Dependências  

- **Flutter 3.x**
- **Dart**  
- **SQLite (sqflite)** → persistência de dados local  
- **path_provider** → manipulação de diretórios do dispositivo  
- **image_picker** → captura de imagens pela câmera  

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0
  path_provider: ^2.1.2
  image_picker: ^1.0.4

  lib/
 ├─ main.dart                    # Arquivo principal
 ├─ models/
 │    └─ contact.dart             # Modelo de dados do contato
 ├─ services/
 │    └─ database_helper.dart     # Banco SQLite
 ├─ screens/
 │    ├─ home_screen.dart          # Lista os contatos
 │    ├─ add_contact_screen.dart   # Adiciona novo contato
 │    └─ edit_contact_screen.dart  # Edita um contato existente



⚙️ Configurações Android / iOS
🔹 Permissões no AndroidManifest.xml
xml
<uses-permission android:name="android.permission.CAMERA"/>

<application
    android:label="contatos_app"
    android:icon="@mipmap/ic_launcher">
    
    <provider
        android:name="androidx.core.content.FileProvider"
        android:authorities="${applicationId}.provider"
        android:exported="false"
        android:grantUriPermissions="true">
        <meta-data
            android:name="android.support.FILE_PROVIDER_PATHS"
            android:resource="@xml/path_provider_paths"/>
    </provider>

</application>
🔹 Arquivo necessário path_provider_paths.xml
📄 android/app/src/main/res/xml/path_provider_paths.xml

xml
<?xml version="1.0" encoding="utf-8"?>
<paths xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Permite salvar imagens tiradas pela câmera -->
    <external-files-path
        name="external_files"
        path="." />
</paths>
🔹 Permissão no iOS (Info.plist)
xml
<key>NSCameraUsageDescription</key>
<string>Este app precisa acessar a câmera para tirar fotos de perfil.</string>


🚀 Como Executar
Clone este repositório:
bash
git clone https://github.com/seu-usuario/contatos_app.git
Acesse a pasta do projeto:
bash
cd contatos_app
Instale as dependências:
bash
flutter pub get
Rode no emulador ou dispositivo:
bash
flutter run
Para gerar o APK de release:
bash
flutter build apk

