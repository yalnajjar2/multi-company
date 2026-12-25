.. image:: https://odoo-community.org/readme-banner-image
   :target: https://odoo-community.org/get-involved?utm_source=readme
   :alt: Odoo Community Association

=================
أساس تعدد الشركات
=================

:المطور: Yahya alnajjar (y.alnajjar@outlook.sa)
:الإصدار: 19.0.1.0.3
:الترخيص: LGPL-3

الوصف
=====

توفر هذه الوحدة طريقة مرنة لإدارة تعدد الشركات في Odoo.

في الوضع الافتراضي لـ Odoo، تحتوي بعض النماذج على حقل `company_id` يسمح بتحديد شركة واحدة فقط أو تركه فارغاً للجميع. تغيّر هذه الوحدة ذلك لتتيح منح صلاحية الوصول لسجل معين إلى مجموعة محددة من الشركات (مثلاً الشركة أ والشركة ب دون الشركة ج).

هذه الوحدة أساسية تُبنى عليها الوحدات الأخرى مثل `product_multi_company` و`partner_multi_company`.

التهيئة والاستخدام
=================

للمطورين: يمكن لأي نموذج وراثة النموذج المجرد `multi.company.abstract` (مع وضعه أولاً في قائمة `_inherit`) للحصول على حقل `company_ids` (الشركات المسموح بها) وحقل `company_id` المحسوب تلقائياً.

ملاحظات
=======

توفر الوحدة أيضاً دالة `hooks.fill_company_ids` لتحويل حقل `company_id` إلى `company_ids` عند التثبيت.

المساهمون الأصليون
==================

مبنية على وحدات `OCA/multi-company <https://github.com/OCA/multi-company>`__.
