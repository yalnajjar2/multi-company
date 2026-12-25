# Copyright 2017 ACSONE SA/NV
# License AGPL-3.0 or later (http://www.gnu.org/licenses/agpl).

{
    "name": "Mail Template Multi Company",
    "version": "19.0.1.0.0",
    "license": "AGPL-3",
    "author": "Yahya alnajjar",
    "maintainer": "Yahya alnajjar <y.alnajjar@outlook.sa>",
    "support": "y.alnajjar@outlook.sa",
    "website": "https://github.com/yalnajjar2/multi-company",
    "depends": ["mail"],
    "post_init_hook": "post_init_hook",
    "data": ["security/mail_template.xml", "views/mail_template.xml"],
    "development_status": "Beta",
}
