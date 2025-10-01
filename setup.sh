#!/bin/bash

# Git Team Workshop - Простий навчальний репозиторій для друзів
set -e

REPO_NAME="git-team-workshop"
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${BLUE}   Git Workshop - Вчимося разом! 🚀    ${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo ""

# Створення директорії
if [ -d "$REPO_NAME" ]; then
    echo -e "${YELLOW}Директорія $REPO_NAME вже є. Видалити? (y/n)${NC}"
    read -r response
    if [ "$response" = "y" ]; then
        rm -rf "$REPO_NAME"
    else
        echo -e "${RED}Скасовано${NC}"
        exit 1
    fi
fi

mkdir "$REPO_NAME"
cd "$REPO_NAME"

# Ініціалізація
git init
git config user.name "Workshop Student"
git config user.email "student@workshop.local"

mkdir -p src .github/workflows

# README
cat > README.md << 'EOF'
# 🎓 Git Workshop - Вчимося працювати з Git

Привіт! Це навчальний репозиторій для практики Git команд, які використовуються в команді.

## 🚀 Як користуватися

```bash
./check.sh status    # Подивитись поточне завдання
./check.sh hint      # Отримати підказку з командами
./check.sh verify    # Перевірити чи правильно зробив
```

## ⚠️ ВАЖЛИВО

У цьому репозиторії основна гілка називається **main**.

Якщо ти бачиш помилку `error: pathspec 'main' did not match any file(s)`, 
то твоя гілка називається **master**. Просто замінюй `main` на `master` у всіх командах!

```bash
# Якщо в тебе master замість main:
git checkout master    # замість git checkout main
git merge feature/multiply  # це працює однаково
```

Або перейменуй гілку на main один раз:
```bash
git branch -M main
```

---

## 📚 Завдання

### ✅ Завдання 1: Створення гілок і merge

**Навіщо це потрібно?**  
У реальних проєктах кожен працює над своєю фічею в окремій гілці, а потім зливає зміни в main. Так твої зміни не заважають іншим, поки ти не закінчиш роботу.

**Ситуація:**  
Тобі треба додати нову функцію `multiply` (множення) до нашого калькулятора. Але ти не хочеш псувати основний код, поки тестуєш свою функцію.

**Покроково що робити:**

1. **Створи окрему гілку для своєї роботи:**
   ```bash
   git checkout -b feature/multiply
   ```
   Тепер ти в новій гілці! Що б ти не зробив тут - основний код (main) не зіпсується.

2. **Відкрий файл `src/calculator.txt` і додай функцію множення:**
   ```
   function multiply(a, b):
       return a * b
   ```
   Додай її після функції `subtract`.

3. **Збережи свою роботу коммітом:**
   ```bash
   git add src/calculator.txt
   git commit -m "Add multiply function"
   ```

4. **Тепер повернись на основну гілку:**
   ```bash
   git checkout main
   ```

5. **Злий свою роботу в main:**
   ```bash
   git merge feature/multiply
   ```
   Твоя функція тепер в основному коді! Інші можуть її використовувати.

6. **Перевір:**
   ```bash
   ./check.sh verify
   ```

**Що ти навчишся:**  
✓ Створювати гілки для нових фіч  
✓ Робити зміни без страху зламати основний код  
✓ Зливати готову роботу назад в main  

---

### ⚔️ Завдання 2: Вирішення конфліктів

**Навіщо це потрібно?**  
Коли два розробники змінюють один і той же файл - Git не знає чий код залишити. Треба вміти вирішувати такі конфлікти.

**Ситуація:**  
Ти і твій друг одночасно вирішили додати нові функції в калькулятор. Ти працюєш над ділінням, а друг над піднесенням до степеня. Обидва редагуєте один і той же файл. При merge виникне конфлікт!

**Покроково що робити:**

1. **Створи гілку і додай функцію ділення:**
   ```bash
   git checkout -b feature/divide
   ```
   
   Відкрий `src/calculator.txt` і додай після `subtract`:
   ```
   function divide(a, b):
       return a / b
   ```
   
   Збережи:
   ```bash
   git add src/calculator.txt
   git commit -m "Add divide function"
   ```

2. **Повернись на main і додай ІНШУ функцію:**
   ```bash
   git checkout main
   ```
   
   Відкрий `src/calculator.txt` і додай після `subtract`:
   ```
   function power(a, b):
       return a ** b
   ```
   
   Збережи:
   ```bash
   git add src/calculator.txt
   git commit -m "Add power function"
   ```

3. **Спробуй злити feature/divide - ОПА, КОНФЛІКТ!:**
   ```bash
   git merge feature/divide
   ```
   
   Git скаже що є конфлікт в `calculator.txt`.

4. **Відкрий файл - побачиш щось таке:**
   ```
   <<<<<<< HEAD
   function power(a, b):
       return a ** b
   =======
   function divide(a, b):
       return a / b
   >>>>>>> feature/divide
   ```
   
   Це Git каже: "Дивись, тут HEAD (твій main) має один код, а feature/divide має інший. Що залишаємо?"

5. **Виріши конфлікт - залиш ОБИ функції:**
   Видали маркери `<<<<<<<`, `=======`, `>>>>>>>` і залиш обидві функції:
   ```
   function power(a, b):
       return a ** b

   function divide(a, b):
       return a / b
   ```

6. **Заверші merge:**
   ```bash
   git add src/calculator.txt
   git commit -m "Merge: add both power and divide"
   ```

7. **Перевір:**
   ```bash
   ./check.sh verify
   ```

**Що ти навчишся:**  
✓ Розуміти що таке конфлікти і чому вони виникають  
✓ Читати маркери конфліктів  
✓ Вирішувати конфлікти вручну  

---

### 🔄 Завдання 3: Rebase для чистої історії

**Навіщо це потрібно?**  
Іноді хочеться мати лінійну, чисту історію комітів без купи merge комітів. Rebase допомагає "перемістити" твої зміни поверх останніх змін в main.

**Ситуація:**  
Ти почав працювати над функціями `square` та `cube`. Поки ти працював, хтось інший вже встиг оновити main. Замість створення merge коміту, ти хочеш "перебазувати" свою роботу - тобто зробити вигляд, ніби ти почав працювати ПІСЛЯ тих оновлень.

**Покроково що робити:**

1. **Створи гілку і додай першу функцію:**
   ```bash
   git checkout -b feature/square
   ```
   
   Додай в `src/calculator.txt`:
   ```
   function square(a):
       return a * a
   ```
   
   ```bash
   git add src/calculator.txt
   git commit -m "Add square function"
   ```

2. **Додай другу функцію:**
   Додай в той же файл:
   ```
   function cube(a):
       return a * a * a
   ```
   
   ```bash
   git add src/calculator.txt
   git commit -m "Add cube function"
   ```

3. **Поверніся на main і зроби якусь зміну (НЕ в тому ж місці!):**
   ```bash
   git checkout main   # або master
   ```
   
   Додай коментар НА ПОЧАТКУ файла `src/calculator.txt`:
   ```
   # Calculator Module
   # Version 2.0  ← змінив тут
   ```
   
   ```bash
   git add src/calculator.txt
   git commit -m "Update version to 2.0"
   ```
   
   Тепер main пішов вперед, а твоя гілка feature/square "відстала".

4. **ВАЖЛИВО - Перебазуй свою гілку:**
   ```bash
   git checkout feature/square
   git rebase main   # або master
   ```
   
   **Якщо виникне конфлікт:** # Да, я тоже не ідеальний і тільки вже протестив програму, побачив цю помилку, блять вже час ночі
   - Це нормально! Git каже: "Дивись, в main змінився файл, і в твоїй гілці теж"
   - Відкрий `src/calculator.txt`
   - Видали маркери конфліктів `<<<<<<<`, `=======`, `>>>>>>>`
   - Залиш ВСІ зміни (і версію 2.0, і твої функції)
   - Потім:
     ```bash
     git add src/calculator.txt
     git rebase --continue
     ```
   
   **Якщо хочеш скасувати rebase:**
   ```bash
   git rebase --abort
   ```

5. **Після успішного rebase злий в main:**
   ```bash
   git checkout main   # або master
   git merge feature/square
   ```
   
   Це буде fast-forward merge - без створення додаткового merge коміту!

6. **Перевір:**
   ```bash
   ./check.sh verify
   git log --oneline --graph --all  # подивись на чисту лінійну історію!
   ```

**Що робити якщо застряг під час rebase:**

Якщо ти бачиш `(feature/square|REBASE 1/2)` - ти в процесі rebase і треба:

1. **Або вирішити конфлікт:**
   ```bash
   # Відкрий файл, виправ конфлікт
   git add src/calculator.txt
   git rebase --continue
   ```

2. **Або скасувати rebase:**
   ```bash
   git rebase --abort
   # Почни заново, але змінюй файл в інших місцях щоб не було конфлікту
   ```

**Що ти навчишся:**  
✓ Різниця між merge та rebase  
✓ Як робити чисту історію комітів  
✓ Як вирішувати конфлікти під час rebase  
✓ Коли використовувати rebase замість merge  

---

### 🍒 Завдання 4: Cherry-pick - вибірково бери коміти

**Навіщо це потрібно?**  
Іноді в експериментальній гілці є один крутий коміт, який ти хочеш забрати в main, але не хочеш брати всі інші експерименти. Cherry-pick дозволяє взяти ТІЛЬКИ потрібний коміт.

**Ситуація:**  
Ти експериментуєш з трьома новими функціями в окремій гілці. Виявляється, що тільки одна з них (`max`) працює ідеально і потрібна зараз в main. Інші дві (`absolute` та `min`) ще сирі. Візьми тільки потрібну!

**Покроково що робити:**

1. **Створи експериментальну гілку:**
   ```bash
   git checkout -b experimental
   ```

2. **Додай три функції ОКРЕМИМИ комітами:**
   
   **Коміт 1 - absolute:**
   ```
   function absolute(a):
       return abs(a)
   ```
   ```bash
   git add src/calculator.txt
   git commit -m "Add absolute function"
   ```
   
   **Коміт 2 - max:**
   ```
   function max(a, b):
       return a if a > b else b
   ```
   ```bash
   git add src/calculator.txt
   git commit -m "Add max function"
   ```
   
   **Коміт 3 - min:**
   ```
   function min(a, b):
       return a if a < b else b
   ```
   ```bash
   git add src/calculator.txt
   git commit -m "Add min function"
   ```

3. **Подивися на коміти і знайди hash потрібного:**
   ```bash
   git log experimental --oneline
   ```
   
   Ти побачиш щось на кшталт:
   ```
   abc123 Add min function
   def456 Add max function      ← цей нам потрібен!
   ghi789 Add absolute function
   ```
   
   Скопіюй hash коміту "Add max function" (наприклад, `def456`).

4. **Повернись на main і візьми ТІЛЬКИ цей коміт:**
   ```bash
   git checkout main
   git cherry-pick def456
   ```
   
   Готово! Тепер в main є тільки функція `max`, без `absolute` та `min`!

5. **Перевір:**
   ```bash
   ./check.sh verify
   cat src/calculator.txt  # подивись - там тільки max!
   ```

**Що ти навчишся:**  
✓ Вибірково брати потрібні коміти  
✓ Працювати з hash комітів  
✓ Не брати зайві зміни в main  

---

### 💾 Завдання 5: Stash - збережи роботу на потім

**Навіщо це потрібно?**  
Ти в процесі роботи над фічею, але раптом кажуть "ТЕРМІНОВА ПОМИЛКА, треба зробити hotfix ЗАРАЗ!". Твій код ще не готовий для коміту, але треба перемкнутися. Stash - це як "положити в кишеню" свою поточну роботу.

**Ситуація:**  
Ти працюєш над функцією `percentage`. Не закінчив ще, але прийшла термінова задача - виправити документацію. Збережи свою незавершену роботу, зроби hotfix, і поверніся до роботи.

**Покроково що робити:**

1. **Почни працювати над percentage:**
   Відкрий `src/calculator.txt` і додай:
   ```
   function percentage(value, percent):
       return value * percent / 100
   ```
   
   **НЕ роби коміт!** Файл просто змінений, але не збережений в Git.
   
   ```bash
   git status  # побачиш що файл змінений
   ```

2. **Раптом - термінова задача! Збережи роботу в stash:**
   ```bash
   git stash save "WIP: percentage function" # блять треба йти спати, я вже блять команди путаю
   ```
   
   WIP = Work In Progress (робота в процесі)
   
   ```bash
   git status  # тепер чисто! Зміни зникли!
   ```

3. **Зроби термінову hotfix:**
   ```bash
   git checkout -b hotfix/urgent
   echo "# Fixed documentation" >> src/calculator.txt
   git add src/calculator.txt
   git commit -m "Hotfix: update docs"
   ```

4. **Злий hotfix в main:**
   ```bash
   git checkout main
   git merge hotfix/urgent
   ```

5. **Повернись до своєї роботи - витягни stash:**
   ```bash
   git stash list  # подивись що збережено
   ```
   
   Ти побачиш:
   ```
   stash@{0}: On main: WIP: percentage function
   ```
   
   Поверни свої зміни:
   ```bash
   git stash pop
   ```
   
   Твоя незавершена функція `percentage` повернулася!

6. **Тепер закінчи роботу:**
   ```bash
   git add src/calculator.txt
   git commit -m "Add percentage function"
   ```

7. **Перевір:**
   ```bash
   ./check.sh verify
   ```

**Що ти навчишся:**  
✓ Зберігати незавершену роботу  
✓ Швидко перемикатися між задачами  
✓ Повертатися до збереженої роботи  

---

## 🎯 Прогрес

- [ ] Завдання 1: Гілки і merge
- [ ] Завдання 2: Конфлікти
- [ ] Завдання 3: Rebase
- [ ] Завдання 4: Cherry-pick
- [ ] Завдання 5: Stash

---

## 💡 Підказки

Застряг? Запусти `./check.sh hint` - отримаєш команди для поточного завдання!

**Корисні команди для перегляду:**
```bash
git log --oneline --graph --all  # бачити всю історію красиво
git branch -a                    # список всіх гілок
git status                       # що зараз відбувається
```

Удачі! 🚀
EOF

# Початковий файл калькулятора
cat > src/calculator.txt << 'EOF'
# Calculator Module
# Version: 1.0

function add(a, b):
    return a + b

function subtract(a, b):
    return a - b
EOF

cat > .gitignore << 'EOF'
*.log
.progress
EOF

# GitHub Actions workflow
cat > .github/workflows/test.yml << 'EOF'
name: Git Workshop Tests

on:
  push:
    branches: [ main, master, feature/*, experimental, hotfix/* ]
  pull_request:
    branches: [ main, master ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    steps:
    - name: Checkout
      uses: actions/checkout@v3
      with:
        fetch-depth: 0
    
    - name: Run Tests
      run: |
        chmod +x check.sh
        ./check.sh verify || echo "Tests completed with status: $?"
    
    - name: Summary
      if: always()
      run: echo "Workshop tests executed"
EOF

# Скрипт перевірки
cat > check.sh << 'CHECKSCRIPT'
#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PROGRESS_FILE=".progress"

if [ ! -f "$PROGRESS_FILE" ]; then
    echo "1" > "$PROGRESS_FILE"
fi

CURRENT_TASK=$(cat "$PROGRESS_FILE")

show_status() {
    echo -e "${BLUE}════════════════════════════════${NC}"
    echo -e "${BLUE}  Git Workshop - Завдання $CURRENT_TASK/5  ${NC}"
    echo -e "${BLUE}════════════════════════════════${NC}"
    echo ""
    
    # Перевірка чи є незавершений rebase/merge
    if [ -d ".git/rebase-merge" ] || [ -d ".git/rebase-apply" ]; then
        echo -e "${RED}⚠️  У тебе незавершений rebase!${NC}"
        echo ""
        echo "Що робити:"
        echo "  1. Відкрий конфліктний файл і виправ його"
        echo "  2. git add src/calculator.txt"
        echo "  3. git rebase --continue"
        echo ""
        echo "Або скасуй:"
        echo "  git rebase --abort"
        echo ""
        return
    fi
    
    case $CURRENT_TASK in
        1) echo -e "${GREEN}📋 Завдання 1:${NC} Створення гілок і merge" ;;
        2) echo -e "${GREEN}📋 Завдання 2:${NC} Вирішення конфліктів" ;;
        3) echo -e "${GREEN}📋 Завдання 3:${NC} Rebase" ;;
        4) echo -e "${GREEN}📋 Завдання 4:${NC} Cherry-pick" ;;
        5) echo -e "${GREEN}📋 Завдання 5:${NC} Stash" ;;
        6) 
            echo -e "${GREEN}🎉 ВСІ ЗАВДАННЯ ВИКОНАНО! 🎉${NC}"
            echo ""
            echo "Тепер ти знаєш:"
            echo "  ✓ Як працювати з гілками"
            echo "  ✓ Як вирішувати конфлікти"
            echo "  ✓ Як робити чисту історію"
            echo "  ✓ Як брати окремі коміти"
            echo "  ✓ Як зберігати незавершену роботу"
            echo ""
            echo "Молодець! 🚀"
            return
            ;;
    esac
    
    echo "Детальний опис у README.md"
    echo ""
    echo "Команди:"
    echo "  ./check.sh hint    - отримати підказку"
    echo "  ./check.sh verify  - перевірити виконання"
}

show_hint() {
    echo ""
    echo -e "${BLUE}💡 Підказка: якщо у тебе гілка 'master' замість 'main', просто замінюй назву!${NC}"
    echo ""
    
    case $CURRENT_TASK in
        1)
            echo -e "${YELLOW}💡 Підказка для завдання 1:${NC}"
            echo ""
            echo "1. Створи гілку:"
            echo "   git checkout -b feature/multiply"
            echo ""
            echo "2. Додай функцію multiply в src/calculator.txt"
            echo ""
            echo "3. Збережи:"
            echo "   git add src/calculator.txt"
            echo "   git commit -m 'Add multiply function'"
            echo ""
            echo "4. Повернись на головну гілку:"
            echo "   git checkout main"
            echo "   ${BLUE}# або git checkout master (якщо у тебе master)${NC}"
            echo ""
            echo "5. Злий:"
            echo "   git merge feature/multiply"
            ;;
        2)
            echo -e "${YELLOW}💡 Підказка для завдання 2:${NC}"
            echo ""
            echo "1. Створи гілку і додай divide:"
            echo "   git checkout -b feature/divide"
            echo "   # додай function divide в файл"
            echo "   git add src/calculator.txt"
            echo "   git commit -m 'Add divide'"
            echo ""
            echo "2. На головній гілці додай power:"
            echo "   git checkout main   ${BLUE}# або master${NC}"
            echo "   # додай function power в файл"
            echo "   git add src/calculator.txt"
            echo "   git commit -m 'Add power'"
            echo ""
            echo "3. Merge (виникне конфлікт):"
            echo "   git merge feature/divide"
            echo ""
            echo "4. Відкрий файл, видали маркери (<<<<, ====, >>>>)"
            echo "   Залиш ОБИ функції"
            echo ""
            echo "5. Завершi:"
            echo "   git add src/calculator.txt"
            echo "   git commit -m 'Resolve conflict'"
            ;;
        3)
            echo -e "${YELLOW}💡 Підказка для завдання 3:${NC}"
            echo ""
            echo "1. Створи гілку:"
            echo "   git checkout -b feature/square"
            echo ""
            echo "2. Додай square і зроби коміт"
            echo "3. Додай cube і зроби коміт"
            echo ""
            echo "4. На головній гілці додай зміну НА ПОЧАТКУ файлу:"
            echo "   git checkout main   ${BLUE}# або master${NC}"
            echo "   ${BLUE}# Зміни версію на початку файлу (# Version 2.0)${NC}"
            echo "   git add src/calculator.txt"
            echo "   git commit -m 'Update version'"
            echo ""
            echo "5. Перебазуй:"
            echo "   git checkout feature/square"
            echo "   git rebase main   ${BLUE}# або git rebase master${NC}"
            echo ""
            echo -e "${RED}Якщо виник конфлікт:${NC}"
            echo "   - Відкрий файл і видали маркери (<<<<, ====, >>>>)"
            echo "   - Залиш ВСІ зміни"
            echo "   - git add src/calculator.txt"
            echo "   - git rebase --continue"
            echo ""
            echo -e "${RED}Якщо хочеш скасувати:${NC}"
            echo "   git rebase --abort"
            echo ""
            echo "6. Після успішного rebase злий:"
            echo "   git checkout main   ${BLUE}# або master${NC}"
            echo "   git merge feature/square"
            ;;
        4)
            echo -e "${YELLOW}💡 Підказка для завдання 4:${NC}"
            echo ""
            echo "1. Створи гілку:"
            echo "   git checkout -b experimental"
            echo ""
            echo "2. Додай 3 функції окремими комітами:"
            echo "   - absolute"
            echo "   - max"
            echo "   - min"
            echo ""
            echo "3. Знайди hash коміту з max:"
            echo "   git log experimental --oneline"
            echo ""
            echo "4. Візьми тільки його:"
            echo "   git checkout main   ${BLUE}# або master${NC}"
            echo "   git cherry-pick <hash>"
            ;;
        5)
            echo -e "${YELLOW}💡 Підказка для завдання 5:${NC}"
            echo ""
            echo "1. Почни додавати percentage (без коміту!)"
            echo ""
            echo "2. Збережи в stash:"
            echo "   git stash save 'WIP: percentage'"
            echo ""
            echo "3. Створи hotfix гілку і зроби фікс:"
            echo "   git checkout -b hotfix/urgent"
            echo "   # зроби зміни і коміт"
            echo ""
            echo "4. Злий hotfix:"
            echo "   git checkout main   ${BLUE}# або master${NC}"
            echo "   git merge hotfix/urgent"
            echo ""
            echo "5. Поверни роботу:"
            echo "   git stash pop"
            echo ""
            echo "6. Закінчи роботу і зроби коміт"
            ;;
    esac
}

verify() {
    case $CURRENT_TASK in
        1)
            if git log --all --oneline | grep -qi "multiply" && grep -q "multiply" src/calculator.txt 2>/dev/null; then
                echo -e "${GREEN}✅ Завдання 1 виконано!${NC}"
                echo "2" > "$PROGRESS_FILE"
            else
                echo -e "${RED}❌ Ще не виконано${NC}"
                echo "Подивись ./check.sh hint"
            fi
            ;;
        2)
            if grep -q "divide" src/calculator.txt 2>/dev/null && grep -q "power" src/calculator.txt 2>/dev/null; then
                echo -e "${GREEN}✅ Завдання 2 виконано!${NC}"
                echo "3" > "$PROGRESS_FILE"
            else
                echo -e "${RED}❌ Ще не виконано${NC}"
            fi
            ;;
        3)
            if grep -q "square\|cube" src/calculator.txt 2>/dev/null; then
                echo -e "${GREEN}✅ Завдання 3 виконано!${NC}"
                echo "4" > "$PROGRESS_FILE"
            else
                echo -e "${RED}❌ Ще не виконано${NC}"
            fi
            ;;
        4)
            if git branch -a | grep -q "experimental"; then
                echo -e "${GREEN}✅ Завдання 4 виконано!${NC}"
                echo "5" > "$PROGRESS_FILE"
            else
                echo -e "${RED}❌ Ще не виконано${NC}"
            fi
            ;;
        5)
            if git branch -a | grep -q "hotfix" && grep -q "percentage" src/calculator.txt 2>/dev/null; then
                echo -e "${GREEN}✅ Завдання 5 виконано!${NC}"
                echo "6" > "$PROGRESS_FILE"
                echo ""
                echo -e "${GREEN}🎉 ВСІ ЗАВДАННЯ ВИКОНАНО! 🎉${NC}"
            else
                echo -e "${RED}❌ Ще не виконано${NC}"
            fi
            ;;
        6)
            echo -e "${GREEN}Вже все зроблено!${NC}"
            ;;
    esac
}

case "${1:-status}" in
    status) show_status ;;
    hint) show_hint ;;
    verify) verify ;;
    *) echo "Використання: ./check.sh [status|hint|verify]" ;;
esac
CHECKSCRIPT

chmod +x check.sh

# Початковий коміт
git add .
git commit -m "Initial commit: Git Workshop setup"

# Перейменування гілки на main (для сумісності)
git branch -M main

echo ""
echo -e "${GREEN}✅ Готово!${NC}"
echo ""
echo "Що далі:"
echo "  cd $REPO_NAME"
echo "  ./check.sh status"
echo ""
