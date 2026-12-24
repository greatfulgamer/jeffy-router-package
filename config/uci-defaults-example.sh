#!/bin/sh
# EXAMPLE fragment for an OpenWrt overlay (adapt after commander confirms names/subnets)
uci set system.@system[0].hostname='jeffy-box'
uci set system.@system[0].timezone='UTC'
uci commit system
exit 0
