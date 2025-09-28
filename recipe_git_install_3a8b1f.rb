# frozen_string_literal: true
# Этот файл - Chef recipe для установки пакета git.
# Для выполнения этого рецепта требуется установленный Chef Infra Client.

# Устанавливаем пакет 'git'
package 'git' do
  action :install
end