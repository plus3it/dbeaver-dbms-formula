# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - dbeaver-dbms.config.lin_clean
{%- elif grains.kernel == "Windows" %}
  - dbeaver-dbms.config.win_clean
{%- endif %}
