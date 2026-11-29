# make check            — перевірити ДЗ, номер береться з назви гілки (hw-NN)
# make check HW=05      — перевірити конкретне ДЗ
HW ?= $(shell git branch --show-current | sed -n 's/^hw-\([0-9][0-9]\).*/\1/p')

.PHONY: check
check:
	@test -n "$(HW)" || { echo "Не знаю номер ДЗ: працюйте в гілці hw-NN або вкажіть make check HW=NN"; exit 1; }
	@test -f checks/hw-$(HW).sh || { echo "Немає checks/hw-$(HW).sh — оновіть форк і візьміть тег: git fetch upstream --tags"; exit 1; }
	@bash checks/hw-$(HW).sh
