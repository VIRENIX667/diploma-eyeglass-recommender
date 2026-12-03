# Бет пішіні бойынша көзілдірік жақтауын таңдауға арналған веб-сервис
Автор: Дузельбаев Динмухаммед, ВТиПОук-25-5

## Мәселе
Көзілдірік сатып алу кезінде пайдаланушылар өз бетінің пішіні мен пропорцияларына сәйкес келетін жақтауды таңдауда қиналады. Бұл жоба компьютерлік көру және жасанды интеллект әдістерін қолдана отырып, пайдаланушының фотосуреті бойынша оңтайлы көзілдірік жақтауларын автоматты түрде ұсынатын онлайн-сервис құруға бағытталған.

## Акторлар
- Пайдаланушы (Клиент)
- Жүйе әкімшісі

## Талаптар
### Функционалдық
1. Жүйе пайдаланушының бет фотосуретін жүктеуге мүмкіндік беруі керек.
2. Жүйе фотосуреттен бет пішінін анықтап, сәйкес көзілдірік жақтауларын ұсынуы керек.

### Функционалдық емес
1. Суретті өңдеу және ұсыныс беру уақыты 5 секундтан аспауы тиіс.

## Диаграммалар
### 1. Use Case
![Use Case](diagrams/01-usecase.png)

### 2. Class
![Class](diagrams/02-class.png)

### 3. Activity: Бет суреті бойынша көзілдірік жақтауын таңдау
![Activity](diagrams/03-activity.png)

### 4. Sequence: Бет суреті бойынша көзілдірік жақтауын таңдау
![Sequence](diagrams/04-sequence.png)

### 5. ER диаграммасы
![ER](diagrams/05-er.png)
Деректер қоры: [schema.sql](db/schema.sql), [queries.sql](db/queries.sql)

### 6. Архитектура (С4)
![Context](diagrams/05-c4-context.png)
![Container](diagrams/05-c4-container.png)

### 7. Интерфейс
Figma: https://www.figma.com/design/3HM0QpxqWg5x00q7USoaBk/Diploma-Eyeglass-Recommender?node-id=0-1&t=8zXxDweDeywbrtiy-1

![01-login](diagrams/ui/01-login.png)
![02-home](diagrams/ui/02-home.png)
![03-upload](diagrams/ui/03-upload.png)
![04-analysis](diagrams/ui/04-analysis.png)
![05-recommendations](diagrams/ui/05-recommendations.png)
![06-frame-detail](diagrams/ui/06-frame-detail.png)
![07-favorites](diagrams/ui/07-favorites.png)
![08-admin](diagrams/ui/08-admin.png)

### 8. Сапа
Тест-кейстер: [tests.md](docs/tests.md)
Жобалау үлгісі, қауіпсіздік: [quality.md](docs/quality.md)
Жобалау үлгісінің коды: [RecommendationStrategy.py](code/RecommendationStrategy.py)
