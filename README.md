## Локальная настройка

### Требования

- Docker Engine
- Docker Compose v2 (`docker compose`)
- Linux

### Первый запуск

Из каталога `d-box`:

```bash
docker compose up -d nginx php mysql phpmyadmin

/home/user_name/devilbox/data/www/my-magento  /home/user_name/WEB-Projects/my-magento  none  bind  0  0


sudo mount --bind ~/devilbox/data/www/meat4you/project ~/WEB-Projects/meat4you


sudo mount --bind ~/devilbox/data/www/wp ~/WEB-Projects/wp

sudo umount ~/WEB-Projects/meat4you
sudo umount -l ~/WEB-Projects/meat4you

Для Elasticsearch в Linux требуется увеличить vm.max_map_count
Временно — до перезагрузки:
sudo sysctl -w vm.max_map_count=262144

Постоянно:
echo 'vm.max_map_count=262144' | sudo tee /etc/sysctl.d/99-elasticsearch.conf
sudo sysctl --system
