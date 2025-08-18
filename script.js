// 全局变量
let currentGame = null;
let gameState = {
    players: [],
    currentRound: 1,
    totalRounds: 3,
    penaltyAmount: 1,
    gameResults: [],
    qrCode: null
};

let qrReader = null;
let gameTimer = null;

// 页面切换函数
function showPage(pageId) {
    // 隐藏所有页面
    document.querySelectorAll('.page').forEach(page => {
        page.classList.remove('active');
    });
    
    // 显示目标页面
    document.getElementById(pageId).classList.add('active');
    
    // 特殊页面处理
    if (pageId === 'scanPage') {
        initQRScanner();
    } else if (pageId === 'gamePage') {
        initGame();
    }
}

// 初始化二维码扫描器
function initQRScanner() {
    if (qrReader) {
        qrReader.clear();
    }
    
    qrReader = new Html5Qrcode("qr-reader");
    qrReader.start(
        { facingMode: "environment" },
        {
            fps: 10,
            qrbox: { width: 250, height: 250 }
        },
        (decodedText, decodedResult) => {
            // 扫描成功
            gameState.qrCode = decodedText;
            qrReader.stop();
            showNotification('二维码扫描成功！', 'success');
            setTimeout(() => {
                showPage('gameSelectPage');
            }, 1000);
        },
        (errorMessage) => {
            // 扫描错误处理
        }
    ).catch(err => {
        console.error('无法启动摄像头:', err);
        showNotification('无法访问摄像头，请检查权限设置', 'error');
    });
}

// 选择游戏
function selectGame(gameType) {
    currentGame = gameType;
    const gameNames = {
        'speedSlide': '手机屏速滑',
        'dice': '自动投骰子',
        'random': '随机游戏'
    };
    
    if (gameType === 'random') {
        const games = ['speedSlide', 'dice'];
        currentGame = games[Math.floor(Math.random() * games.length)];
    }
    
    document.getElementById('gameSetupTitle').textContent = gameNames[currentGame] + ' - 游戏设置';
    showPage('gameSetupPage');
}

// 添加玩家
function addPlayer() {
    const playerList = document.getElementById('playerList');
    const playerCount = playerList.children.length + 1;
    
    const playerItem = document.createElement('div');
    playerItem.className = 'player-item';
    playerItem.innerHTML = `
        <input type="text" placeholder="玩家${playerCount}姓名" class="player-name">
        <button class="btn-remove" onclick="removePlayer(this)">
            <i class="fas fa-times"></i>
        </button>
    `;
    
    playerList.appendChild(playerItem);
}

// 移除玩家
function removePlayer(button) {
    const playerList = document.getElementById('playerList');
    if (playerList.children.length > 1) {
        button.parentElement.remove();
        // 重新编号
        const players = playerList.querySelectorAll('.player-name');
        players.forEach((player, index) => {
            player.placeholder = `玩家${index + 1}姓名`;
        });
    }
}

// 开始游戏
function startGame() {
    // 获取玩家信息
    const playerInputs = document.querySelectorAll('.player-name');
    gameState.players = [];
    
    playerInputs.forEach(input => {
        const name = input.value.trim();
        if (name) {
            gameState.players.push({
                name: name,
                score: 0,
                wins: 0,
                losses: 0
            });
        }
    });
    
    if (gameState.players.length < 2) {
        showNotification('至少需要2名玩家', 'error');
        return;
    }
    
    // 获取游戏设置
    gameState.penaltyAmount = parseInt(document.getElementById('penaltyAmount').value);
    gameState.totalRounds = parseInt(document.getElementById('gameRounds').value);
    gameState.currentRound = 1;
    gameState.gameResults = [];
    
    showPage('gamePage');
}

// 初始化游戏
function initGame() {
    const gameNames = {
        'speedSlide': '手机屏速滑',
        'dice': '自动投骰子'
    };
    
    document.getElementById('currentGameName').textContent = gameNames[currentGame];
    document.getElementById('currentRound').textContent = gameState.currentRound;
    document.getElementById('totalRounds').textContent = gameState.totalRounds;
    
    loadGameContent();
}

// 加载游戏内容
function loadGameContent() {
    const gameContent = document.getElementById('gameContent');
    
    switch (currentGame) {
        case 'speedSlide':
            loadSpeedSlideGame();
            break;
        case 'dice':
            loadDiceGame();
            break;
    }
}

// 手机屏速滑游戏
function loadSpeedSlideGame() {
    const gameContent = document.getElementById('gameContent');
    gameContent.innerHTML = `
        <div class="speed-slide-game" id="speedSlideArea">
            <div style="text-align: center; padding: 20px;">
                <h3>准备开始！</h3>
                <p>点击开始后，在指定时间内快速滑动屏幕</p>
                <button class="btn-primary" onclick="startSpeedSlide()">开始游戏</button>
            </div>
        </div>
        <div class="timer" id="speedSlideTimer" style="display: none;">30</div>
        <div id="speedSlideResults" style="display: none;"></div>
    `;
}

function startSpeedSlide() {
    const slideArea = document.getElementById('speedSlideArea');
    const timer = document.getElementById('speedSlideTimer');
    const results = document.getElementById('speedSlideResults');
    
    slideArea.innerHTML = '<div style="text-align: center; padding: 50px; color: #666;">开始滑动！</div>';
    timer.style.display = 'block';
    
    let timeLeft = 30;
    let slideCount = 0;
    let totalDistance = 0;
    let startTime = Date.now();
    
    // 倒计时
    const countdown = setInterval(() => {
        timeLeft--;
        timer.textContent = timeLeft;
        
        if (timeLeft <= 0) {
            clearInterval(countdown);
            endSpeedSlide(slideCount, totalDistance, Date.now() - startTime);
        }
    }, 1000);
    
    // 滑动检测
    let isSliding = false;
    let lastX = 0, lastY = 0;
    
    slideArea.addEventListener('touchstart', (e) => {
        isSliding = true;
        const touch = e.touches[0];
        lastX = touch.clientX;
        lastY = touch.clientY;
    });
    
    slideArea.addEventListener('touchmove', (e) => {
        if (!isSliding) return;
        
        const touch = e.touches[0];
        const deltaX = Math.abs(touch.clientX - lastX);
        const deltaY = Math.abs(touch.clientY - lastY);
        
        if (deltaX > 10 || deltaY > 10) {
            slideCount++;
            totalDistance += Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            lastX = touch.clientX;
            lastY = touch.clientY;
        }
    });
    
    slideArea.addEventListener('touchend', () => {
        isSliding = false;
    });
}

function endSpeedSlide(slideCount, totalDistance, duration) {
    const slideArea = document.getElementById('speedSlideArea');
    const timer = document.getElementById('speedSlideTimer');
    const results = document.getElementById('speedSlideResults');
    
    slideArea.style.display = 'none';
    timer.style.display = 'none';
    results.style.display = 'block';
    
    // 计算每个玩家的分数
    const scores = gameState.players.map(player => ({
        name: player.name,
        score: slideCount + Math.floor(totalDistance / 100)
    }));
    
    // 排序并显示结果
    scores.sort((a, b) => b.score - a.score);
    
    results.innerHTML = `
        <h3>游戏结果</h3>
        <div style="margin: 20px 0;">
            <p>滑动次数: ${slideCount}</p>
            <p>总距离: ${Math.floor(totalDistance)}px</p>
            <p>用时: ${Math.floor(duration / 1000)}秒</p>
        </div>
        <div style="margin: 20px 0;">
            ${scores.map((score, index) => `
                <div style="padding: 10px; margin: 5px 0; background: ${index === 0 ? '#2ed573' : '#f8f9fa'}; border-radius: 10px; color: ${index === 0 ? 'white' : '#333'};">
                    ${index + 1}. ${score.name} - ${score.score}分
                </div>
            `).join('')}
        </div>
    `;
    
    // 更新游戏状态
    gameState.gameResults.push({
        game: 'speedSlide',
        scores: scores,
        winner: scores[0].name,
        loser: scores[scores.length - 1].name
    });
    
    setTimeout(() => {
        nextRound();
    }, 3000);
}

// 自动投骰子游戏
function loadDiceGame() {
    const gameContent = document.getElementById('gameContent');
    gameContent.innerHTML = `
        <div class="dice-game">
            <h3>自动投骰子</h3>
            <p>点击开始，系统将为每位玩家投掷骰子</p>
            <button class="btn-primary" onclick="startDiceGame()">开始投骰</button>
            <div class="dice-container" id="diceContainer" style="display: none;"></div>
            <div id="diceResults" style="display: none;"></div>
        </div>
    `;
}

function startDiceGame() {
    const diceContainer = document.getElementById('diceContainer');
    const results = document.getElementById('diceResults');
    
    diceContainer.style.display = 'flex';
    diceContainer.innerHTML = '';
    
    // 为每个玩家创建骰子
    gameState.players.forEach((player, index) => {
        const dice = document.createElement('div');
        dice.className = 'dice';
        dice.textContent = '?';
        dice.id = `dice-${index}`;
        diceContainer.appendChild(dice);
    });
    
    // 延迟显示结果，增加悬念
    setTimeout(() => {
        const scores = [];
        
        gameState.players.forEach((player, index) => {
            const diceValue = Math.floor(Math.random() * 6) + 1;
            const dice = document.getElementById(`dice-${index}`);
            dice.textContent = diceValue;
            dice.classList.add('shake');
            
            scores.push({
                name: player.name,
                score: diceValue
            });
        });
        
        setTimeout(() => {
            diceContainer.style.display = 'none';
            results.style.display = 'block';
            
            // 排序并显示结果
            scores.sort((a, b) => b.score - a.score);
            
            results.innerHTML = `
                <h3>骰子结果</h3>
                <div style="margin: 20px 0;">
                    ${scores.map((score, index) => `
                        <div style="padding: 10px; margin: 5px 0; background: ${index === 0 ? '#2ed573' : '#f8f9fa'}; border-radius: 10px; color: ${index === 0 ? 'white' : '#333'};">
                            ${index + 1}. ${score.name} - ${score.score}点
                        </div>
                    `).join('')}
                </div>
            `;
            
            // 更新游戏状态
            gameState.gameResults.push({
                game: 'dice',
                scores: scores,
                winner: scores[0].name,
                loser: scores[scores.length - 1].name
            });
            
            setTimeout(() => {
                nextRound();
            }, 3000);
        }, 1000);
    }, 2000);
}



// 下一轮
function nextRound() {
    gameState.currentRound++;
    
    if (gameState.currentRound > gameState.totalRounds) {
        // 游戏结束，显示结果
        showGameResults();
    } else {
        // 继续下一轮
        document.getElementById('currentRound').textContent = gameState.currentRound;
        loadGameContent();
    }
}

// 显示游戏结果
function showGameResults() {
    // 统计每个玩家的胜负
    const playerStats = {};
    gameState.players.forEach(player => {
        playerStats[player.name] = { wins: 0, losses: 0, totalScore: 0 };
    });
    
    gameState.gameResults.forEach(result => {
        playerStats[result.winner].wins++;
        playerStats[result.loser].losses++;
        
        result.scores.forEach(score => {
            playerStats[score.name].totalScore += score.score;
        });
    });
    
    // 计算最终排名
    const finalRanking = Object.entries(playerStats).map(([name, stats]) => ({
        name: name,
        wins: stats.wins,
        losses: stats.losses,
        totalScore: stats.totalScore
    })).sort((a, b) => b.wins - a.wins || b.totalScore - a.totalScore);
    
    // 显示结果
    const winnerList = document.getElementById('winnerList');
    const loserList = document.getElementById('loserList');
    const gameStats = document.getElementById('gameStats');
    
    winnerList.innerHTML = `
        <div class="winner-item">${finalRanking[0].name} (${finalRanking[0].wins}胜)</div>
    `;
    
    loserList.innerHTML = finalRanking.slice(1).map(player => 
        `<div class="loser-item">${player.name} (${player.losses}负) - 罚酒${gameState.penaltyAmount}两</div>`
    ).join('');
    
    gameStats.innerHTML = `
        <div class="stat-item">
            <div class="stat-value">${gameState.totalRounds}</div>
            <div class="stat-label">总轮数</div>
        </div>
        <div class="stat-item">
            <div class="stat-value">${gameState.players.length}</div>
            <div class="stat-label">参与人数</div>
        </div>
        <div class="stat-item">
            <div class="stat-value">${finalRanking[0].totalScore}</div>
            <div class="stat-label">最高总分</div>
        </div>
        <div class="stat-item">
            <div class="stat-value">${gameState.penaltyAmount * (finalRanking.length - 1)}</div>
            <div class="stat-label">总罚酒量(两)</div>
        </div>
    `;
    
    showPage('resultPage');
}

// 暂停游戏
function pauseGame() {
    if (gameTimer) {
        clearInterval(gameTimer);
        gameTimer = null;
        showNotification('游戏已暂停', 'info');
    }
}

// 退出游戏
function exitGame() {
    if (confirm('确定要退出游戏吗？当前进度将丢失。')) {
        showPage('startPage');
        resetGameState();
    }
}

// 重置游戏状态
function resetGameState() {
    gameState = {
        players: [],
        currentRound: 1,
        totalRounds: 3,
        penaltyAmount: 1,
        gameResults: [],
        qrCode: null
    };
    currentGame = null;
    
    if (gameTimer) {
        clearInterval(gameTimer);
        gameTimer = null;
    }
}

// 显示通知
function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 15px 20px;
        border-radius: 10px;
        color: white;
        font-weight: 600;
        z-index: 1000;
        animation: slideIn 0.3s ease-out;
        max-width: 300px;
    `;
    
    switch (type) {
        case 'success':
            notification.style.background = '#2ed573';
            break;
        case 'error':
            notification.style.background = '#ff4757';
            break;
        case 'info':
        default:
            notification.style.background = '#667eea';
            break;
    }
    
    notification.textContent = message;
    document.body.appendChild(notification);
    
    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease-in';
        setTimeout(() => {
            document.body.removeChild(notification);
        }, 300);
    }, 3000);
}

// 添加动画样式
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
    
    @keyframes slideOut {
        from { transform: translateX(0); opacity: 1; }
        to { transform: translateX(100%); opacity: 0; }
    }
`;
document.head.appendChild(style);

// 页面加载完成后的初始化
document.addEventListener('DOMContentLoaded', function() {
    // 初始化第一个玩家输入框
    addPlayer();
    
    // 添加触摸事件支持
    document.addEventListener('touchstart', function() {}, {passive: true});
    document.addEventListener('touchmove', function() {}, {passive: true});
}); 