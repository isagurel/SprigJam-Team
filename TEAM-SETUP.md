# Ekip kurulumu (5 dakika)

## Repo sahibi (isagurel) — bir kez

### A) GitHub’da repo oluştur (tarayıcı açıldıysa)

1. https://github.com/new → isim: **SprigJam-Team**
2. **Public** (veya Private + collaborator)
3. **README / .gitignore ekleme** — işaretleme (zaten projede var)
4. **Create repository**

### B) Terminal

```bash
cd ~/Desktop/SprigJam-Team
git remote add origin git@github.com:isagurel/SprigJam-Team.git
git push -u origin main
```

Veya tek komut (gh girişi sonrası):

```bash
~/Desktop/SprigJam-Team/publish-to-github.sh
```

gh girişi için:

```bash
/tmp/gh/gh_2.63.2_macOS_arm64/bin/gh auth login -h github.com -p ssh -w
```

### C) Ekip üyesi ekle

GitHub → **SprigJam-Team** → **Settings** → **Collaborators** → arkadaşların kullanıcı adları → **Write**.

---

## Her ekip üyesi

```bash
git clone git@github.com:isagurel/SprigJam-Team.git
cd SprigJam-Team
```

Unity Hub → **2022.3.62f3** → **Open** → bu klasör.

---

## Günlük iş

```bash
git pull
git checkout -b feature/isim
# çalış...
git push -u origin feature/isim
# GitHub’da Pull Request
```
