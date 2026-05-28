# ConcursaApp — MP-ES 2026

App Flutter de estudos para concursos públicos. Arquitetura limpa com BLoC/Cubit e Firebase.

## ⚡ Setup em 5 passos

### 1. Pré-requisitos
```bash
flutter --version   # >= 3.3.0
dart --version      # >= 3.3.0
```

### 2. Clone e dependências
```bash
cd concursa_app
flutter pub get
```

### 3. FlutterFire CLI (gera firebase_options.dart)
```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=proper-app-a2b90
# Selecione: Android e (opcionalmente) iOS
```

### 4. Crie o arquivo .env
```bash
cp .env.example .env
# Edite .env e adicione sua chave da Anthropic
```
Conteúdo do `.env`:
```
ANTHROPIC_API_KEY=sk-ant-api03-SUA_CHAVE_AQUI
```

### 5. Android — adicione o SHA-1 ao Firebase
```bash
# No diretório android/ do projeto:
./gradlew signingReport
# Copie o SHA-1 e adicione em:
# Firebase Console → Project Settings → Android App → Add fingerprint
# Depois baixe o google-services.json atualizado e substitua em android/app/
```

### 6. Rode o app
```bash
flutter run
```

---

## 🏗️ Arquitetura

```
Clean Architecture + BLoC/Cubit + Repository Pattern

lib/
├── core/           # Constantes, tema, erros, utils
├── domain/         # Entidades e interfaces dos repositórios
├── data/           # Models, datasources, implementações
├── logic/          # Cubits (estado da aplicação)
└── ui/             # Telas e widgets
```

**Princípios SOLID aplicados:**
- **S** — cada classe tem uma responsabilidade (FirestoreDataSource só acessa Firebase)
- **O** — novos subjects/questões sem modificar código existente
- **L** — Models extendem Entities (UserModel extends UserEntity)
- **I** — interfaces segregadas (IAuthRepository, ISessionRepository, IQuestionRepository)
- **D** — cubits dependem de interfaces, não de implementações concretas

---

## 🔥 Regras Firestore atualizadas

Cole estas regras no Firebase Console → Firestore → Regras:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /sessions/{sessionId} {
      allow read: if request.auth.uid == resource.data.userId;
      allow create: if request.auth.uid == request.resource.data.userId;
      allow update, delete: if request.auth.uid == resource.data.userId;
    }
    match /questions/{questionId} {
      allow read: if request.auth != null;
      allow write: if false;
    }
  }
}
```

---

## 📱 Funcionalidades

- ✅ Autenticação (e-mail/senha + Google)
- ✅ Banco local com 25 questões (5 por matéria) — funciona offline
- ✅ Geração de questões via Claude API (IA)
- ✅ Timer de sessão
- ✅ Persistência de sessões no Firestore
- ✅ Dashboard com countdown, streak e progresso por matéria
- ✅ Tema claro/escuro

## 🗂️ Matérias (MP-ES 2026)
| Matéria | Questões na prova |
|---------|:---:|
| Língua Portuguesa | 15 |
| Raciocínio Lógico | 5 |
| Legislação MPES + Ética | 10 |
| Dir. Constitucional + Adm. | 15 |
| Administração Pública | 15 |
| **Redação** | — |
