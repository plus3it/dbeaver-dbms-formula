# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - dbeaver-dbms.package.lin_install
{%- elif grains.kernel == "Windows" %}
  - dbeaver-dbms.package.win_install
{%- endif %}

