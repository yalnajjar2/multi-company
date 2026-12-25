# multi-company — Odoo 19 (نسخة معرّبة)

<div dir="rtl">

مجموعة وحدات **تعدد الشركات** لنظام **Odoo 19**، مع ترجمة عربية كاملة لجميع الوحدات وبيئة تشغيل جاهزة عبر Docker.

- **المطور:** Yahya alnajjar
- **البريد الإلكتروني:** y.alnajjar@outlook.sa
- **المستودع:** https://github.com/yalnajjar2/multi-company
- **الإصدار:** Odoo 19.0
- **اللغة:** العربية (`ar`) — جميع الوحدات تحتوي على ملف `i18n/ar.po`

## الوحدات المتوفرة

| الوحدة | الإصدار | الوصف |
| --- | --- | --- |
| [account_invoice_inter_company](account_invoice_inter_company/) | 19.0.1.0.7 | قواعد الفوترة بين الشركات |
| [base_multi_company](base_multi_company/) | 19.0.1.0.3 | أساس لإضافة دعم تعدد الشركات للنماذج |
| [calendar_event_type_multi_company](calendar_event_type_multi_company/) | 19.0.1.0.1 | دعم تعدد الشركات لأنواع اجتماعات التقويم |
| [mail_multicompany](mail_multicompany/) | 19.0.1.0.1 | بوابة البريد الإلكتروني متعددة الشركات |
| [mail_template_multi_company](mail_template_multi_company/) | 19.0.1.0.0 | قوالب البريد متعددة الشركات |
| [mass_mailing_multi_company](mass_mailing_multi_company/) | 19.0.1.0.0 | إضافة حقل الشركة للمراسلات الجماعية والقوائم البريدية وجهات الاتصال |
| [partner_category_multi_company](partner_category_multi_company/) | 19.0.1.0.0 | دعم تعدد الشركات لعلامات الشركاء |
| [partner_multi_company](partner_multi_company/) | 19.0.1.0.0 | تحديد ظهور الشريك لكل شركة |
| [product_category_company](product_category_company/) | 19.0.1.0.1 | فئات المنتجات حسب الشركة |
| [product_multi_company](product_multi_company/) | 19.0.1.0.1 | تحديد ظهور قالب المنتج لكل شركة |
| [product_tag_multi_company](product_tag_multi_company/) | 19.0.1.0.0 | دعم تعدد الشركات لعلامات المنتجات |
| [product_tax_multicompany_default](product_tax_multicompany_default/) | 19.0.1.0.0 | الضرائب الافتراضية للمنتجات في جميع الشركات |
| [purchase_sale_inter_company](purchase_sale_inter_company/) | 19.0.1.0.3 | قواعد أوامر الشراء/البيع بين الشركات |
| [res_company_active](res_company_active/) | 19.0.1.0.0 | إمكانية أرشفة/تعطيل الشركات |
| [res_company_search_view](res_company_search_view/) | 19.0.1.0.1 | واجهة بحث لنموذج الشركات |
| [web_switch_company_favorite](web_switch_company_favorite/) | 19.0.1.0.0 | تبويب المفضلة في قائمة تبديل الشركات |

## التشغيل عبر GitHub Codespaces

- **التشغيل التلقائي:** عند فتح Codespace جديد على الفرع `19.0`، يقوم مجلد [`.devcontainer`](.devcontainer/) بتشغيل PostgreSQL وتثبيت الوحدات الـ16 باللغة العربية وتشغيل Odoo 19 تلقائياً على المنفذ `8069`.
- **النشر بأمر واحد في أي Codespace حالي:**

```bash
curl -fsSL https://raw.githubusercontent.com/yalnajjar2/multi-company/19.0/deploy-codespace.sh | bash
```

## التشغيل عبر Docker

المتطلبات: Docker و Docker Compose.

```bash
git clone https://github.com/yalnajjar2/multi-company.git
cd multi-company/deploy
docker compose up -d db

# إنشاء قاعدة البيانات وتثبيت جميع الوحدات مع تحميل اللغة العربية
docker compose run --rm odoo odoo -d odoo19 \
  -i account_invoice_inter_company,base_multi_company,calendar_event_type_multi_company,mail_multicompany,mail_template_multi_company,mass_mailing_multi_company,partner_category_multi_company,partner_multi_company,product_category_company,product_multi_company,product_tag_multi_company,product_tax_multicompany_default,purchase_sale_inter_company,res_company_active,res_company_search_view,web_switch_company_favorite \
  --load-language=ar_001 --stop-after-init

# تشغيل الخادم
docker compose up -d
```

ثم افتح المتصفح على `http://<عنوان-الخادم>:8069`.

- مستخدم الدخول الافتراضي: `admin` — **غيّر كلمة المرور فوراً** من الإعدادات.
- كلمة المرور الرئيسية لإدارة قواعد البيانات موجودة في [`deploy/odoo.conf`](deploy/odoo.conf) (`admin_passwd`) ويجب تغييرها قبل الاستخدام الفعلي.

## تحديث الترجمة العربية

بعد أي تعديل على ملفات `i18n/ar.po`:

```bash
docker compose run --rm odoo odoo -d odoo19 -u all --i18n-overwrite --stop-after-init
```

## الترخيص

هذا المستودع مرخّص بموجب [AGPL-3.0](LICENSE)، وقد يكون لكل وحدة ترخيص مختلف موضّح في مفتاح `license` داخل ملف `__manifest__.py` الخاص بها.

هذه النسخة مبنية على وحدات [OCA/multi-company](https://github.com/OCA/multi-company) (فرع 19.0) المقدّمة من جمعية مجتمع Odoo (OCA) والمساهمين فيها، مع الحفاظ على حقوق النشر الأصلية في ملفات المصدر.

</div>

---

## English

Odoo 19 multi-company addons, fully translated to Arabic, with a ready-to-run Docker environment (see `deploy/`).

- **Developer:** Yahya alnajjar — y.alnajjar@outlook.sa
- **License:** AGPL-3.0 (per-module licenses in each `__manifest__.py`)
- Based on [OCA/multi-company](https://github.com/OCA/multi-company) (19.0); original copyright notices are preserved in source files.
