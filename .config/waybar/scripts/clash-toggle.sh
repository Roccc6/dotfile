#!/bin/bash

# 这里必须 source 你的配置文件，因为你的函数依赖 _detect_proxy_port 等其他函数
# 假设这些函数定义在 .bashrc 中
source ~/.bashrc 

case "$1" in
    on)
        # 直接调用你定义的函数
        clashon
        ;;
    off)
        # 假设你也有个 clashoff 函数
        clashoff
        ;;
    *)
        echo "Usage: $0 {on|off}"
        ;;
esac
