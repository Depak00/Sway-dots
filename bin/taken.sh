#!/bin/bash
du -h --max-depth=1 "${1:-.}" 2>/dev/null | sort -h
