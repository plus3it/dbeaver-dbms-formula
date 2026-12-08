# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.kernel == "Linux" %}
  - dbeaver-dbms.config.lin_file
{%- elif grains.kernel == "Windows" %}
  - dbeaver-dbms.config.win_file
  - dbeaver-dbms.config.win_driver_seeds
{%- endif %}
