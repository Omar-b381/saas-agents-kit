# استخدام الكيت في Google Antigravity

الكيت مصدره واحد (`.claude/`) وبيتولد منه صيغة كل أداة. نسخة
Antigravity جاهزة في الريبو: `.agents/` + `GEMINI.md`، والدستور نفسه
`AGENTS.md` اللي Antigravity بيقراه أصلًا كقواعد دائمة.

## إيه اللي هتلاقيه

| في Antigravity | مكانه | أصله في الكيت |
|---|---|---|
| الدستور والبوابات البشرية | `AGENTS.md` | نفسه، من غير تغيير |
| ملاحظات خاصة بـAntigravity | `GEMINI.md` | متولد |
| 14 وكيل متخصص | `.agents/agents/*.md` | `.claude/agents/` |
| 56 مهارة | `.agents/skills/<name>/SKILL.md` | `.claude/skills/` |
| 14 أمر كيت كمهارات `kit-*` | `.agents/skills/kit-<command>/SKILL.md` | `.claude/commands/` |
| 15 قاعدة playbooks | `.agents/rules/*.md` ‏(model_decision) | `docs/playbooks/` |

يعني مجموع المهارات اللي Antigravity بيكتشفها 70 مهارة
(56 مهارة + 14 أمر كيت).

## التثبيت

1. فك ضغط حزمة الكيت في جذر مشروعك (أو انسخ محتوياتها هناك)، بحيث
   يكون `AGENTS.md` و`GEMINI.md` و`.agents/` في جذر المشروع نفسه.
2. افتح مجلد المشروع في Antigravity. هيقرأ `AGENTS.md` و`GEMINI.md`
   كقواعد دائمة ويكتشف `.agents/` لوحده (مهارات ووكلاء وقواعد).

## الاستخدام

1. **أول خطوة إلزامية زي كل الأدوات: `kit-onboard`.** اطلب من
   Antigravity يشغّل مهارة `kit-onboard` عشان `PROJECT.md` يتملي
   بحقائق موثقة قبل أي شغل تاني، وراجع الفرق بنفسك قبل ما يوافق
   على الكتابة (بوابة بشرية).
2. **الأوامر بقت مهارات، مش workflows.** الـworkflows القديمة في
   `.agents/workflows/` اتوقفت في Antigravity من 19 أكتوبر 2026،
   فأوامر الكيت الـ14 متولدة كمهارات بصيغة `kit-<command>`:
   `kit-validate`، `kit-onboard`، `kit-new-feature`، `kit-lite`،
   `kit-bugfix`، `kit-review`، `kit-security-audit`،
   `kit-design-review`، `kit-converge`، `kit-release`،
   `kit-incident`، `kit-debt`، `kit-kpi`، `kit-retro`.
   بتنادي الأمر بذكر اسمه (`kit-validate` أو `/validate`) أو بوصف
   المهمة نفسها، وتكتب طلبك في نفس الرسالة. البادئة `kit-` مقصودة
   عشان ما يحصلش تصادم أسماء مع المهارات العادية (مثلًا
   `security-audit` موجودة كمهارة وكأمر، فالأمر اسمه
   `kit-security-audit`).
3. الوكلاء والمهارات بيشتغلوا حسب وصفهم؛ البوابات البشرية في
   `AGENTS.md` فوق أي مهارة أو وكيل.

## التثبيت العام (اختياري، لكل المشاريع)

لو عاوز المهارات متاحة في كل مشاريعك مش مشروع واحد:

- انسخ مجلدات `.agents/skills/*` إلى `~/.gemini/config/skills/`.
- وحط قواعدك العامة في `~/.gemini/GEMINI.md`.

بس خلي بالك: `AGENTS.md` (الدستور) و`PROJECT.md` (حقائق المشروع)
مكانهم الطبيعي جذر كل مشروع، فالتثبيت العام للمهارات بس، والدستور
يفضل مع المشروع.

## التحديث والمزامنة

ما تعدّلش ملفات `.agents/` أو `GEMINI.md` بإيدك — دي متولدة،
والمزامنة بتشيل أي ملف متولد قديم ما عادش له مصدر. عدّل المصدر في
`.claude/` أو `docs/playbooks/` وبعدين:

```bash
python3 scripts/sync-antigravity.py          # إعادة توليد
python3 scripts/sync-antigravity.py --check  # فحص انحراف
```

نفس الفكرة لـCopilot: `python3 scripts/sync-copilot.py`.

## ملاحظات وحدود

- كل ملف قاعدة في `.agents/rules/` لازم يبدأ بـfrontmatter فيه
  `trigger` صالح (`always_on` أو `model_decision` أو `glob` أو
  `manual`) وإلا Antigravity بيتجاهله بصمت؛ قواعد الكيت كلها
  `model_decision` ومتولدة كده أصلًا.
- حد ملف القاعدة الواحد 24,000 بايت، والقواعد الدائمة بتتشارك
  ميزانية 20,000 توكن. `AGENTS.md` الحالي 17,011 بايت فداخل الحد،
  وقواعد الـplaybooks خفيفة (مؤشر للملف الأصلي) عشان ما تاكلش
  الميزانية.
- النسخة دي متولدة ومفحوصة آليًا (مزامنة + فحص frontmatter + اختبار
  تثبيت في مجلد نضيف)، بس لسه ما اتجربتش جوه Antigravity نفسه على
  جهازك — أول تشغيل هو التحقق الحقيقي، ولو مسار اكتشاف اختلف في
  نسختك بلغنا نضبط المولد.
