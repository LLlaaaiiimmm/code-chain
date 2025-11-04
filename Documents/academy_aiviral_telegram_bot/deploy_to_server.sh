#!/bin/bash

# Конфигурация сервера
SERVER_IP="185.231.154.191"
SERVER_USER="aiviral"
SERVER_PASS="rhMH2!11KVHsK5rty4"
REMOTE_PATH="/home/aiviral/meemee_bot"

echo "🚀 Deploying MeeMee Bot to server..."
echo "📍 Server: $SERVER_USER@$SERVER_IP"
echo ""

# Проверка наличия sshpass
if ! command -v sshpass &> /dev/null; then
    echo "⚠️  sshpass not found. Installing..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        brew install hudochenkov/sshpass/sshpass
    else
        # Linux
        sudo apt-get install -y sshpass
    fi
fi

# Создаем архив проекта (исключая node_modules и .git)
echo "📦 Creating archive..."
tar -czf meemee_bot.tar.gz \
    --exclude='node_modules' \
    --exclude='.git' \
    --exclude='*.log' \
    --exclude='.DS_Store' \
    --exclude='meemee_bot.tar.gz' \
    meemee_bot/

echo "✅ Archive created: meemee_bot.tar.gz"
echo ""

# Копируем архив на сервер
echo "📤 Uploading to server..."
sshpass -p "$SERVER_PASS" scp -o StrictHostKeyChecking=no meemee_bot.tar.gz $SERVER_USER@$SERVER_IP:/tmp/

if [ $? -eq 0 ]; then
    echo "✅ Upload successful"
else
    echo "❌ Upload failed"
    exit 1
fi

echo ""
echo "🔧 Installing on server..."

# Выполняем команды на сервере
sshpass -p "$SERVER_PASS" ssh -o StrictHostKeyChecking=no $SERVER_USER@$SERVER_IP << 'ENDSSH'
    echo "📂 Creating directory..."
    mkdir -p /home/aiviral/meemee_bot
    
    echo "📦 Extracting archive..."
    cd /home/aiviral
    tar -xzf /tmp/meemee_bot.tar.gz
    
    echo "🗑️  Cleaning up..."
    rm /tmp/meemee_bot.tar.gz
    
    echo "📥 Installing dependencies..."
    cd /home/aiviral/meemee_bot
    npm install
    
    echo "✅ Installation complete!"
    echo ""
    echo "📋 Next steps:"
    echo "1. Configure .env file"
    echo "2. Install Redis: sudo apt-get install redis-server"
    echo "3. Install PM2: npm install -g pm2"
    echo "4. Start services: ./start_all.sh"
ENDSSH

# Удаляем локальный архив
rm meemee_bot.tar.gz

echo ""
echo "✅ Deployment complete!"
echo ""
echo "🔗 Connect to server:"
echo "   ssh $SERVER_USER@$SERVER_IP"
echo ""
echo "📝 Manual steps on server:"
echo "   1. cd /home/aiviral/meemee_bot"
echo "   2. nano .env (configure environment variables)"
echo "   3. sudo apt-get install redis-server"
echo "   4. npm install -g pm2"
echo "   5. ./start_all.sh"
