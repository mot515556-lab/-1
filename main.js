// 1. قاعدة بيانات المشاريع
const allProjects = [
    { id: 1, title: "نظام ري ذكي", college: "هندسة", price: 800, icon: "🌱" },
    { id: 2, title: "تطبيق توصيل طلبات", college: "حاسبات", price: 1200, icon: "📱" },
    { id: 3, title: "برنامج حسابات للمخازن", college: "تجارة", price: 600, icon: "📉" },
    { id: 4, title: "روبوت كشف الألغام", college: "هندسة", price: 2500, icon: "🤖" },
    { id: 5, title: "موقع حجز تذاكر", college: "حاسبات", price: 950, icon: "🎫" }
];
function toggleChat() {
    const chatWindow = document.getElementById('chatWindow');
    if (chatWindow.style.display === 'none' || chatWindow.style.display === '') {
        chatWindow.style.display = 'flex'; // تأكد أنها flex لتظهر العناصر مرتبة
    } else {
        chatWindow.style.display = 'none';
    }
}
// قائمة الردود التلقائية الذكية
const autoReplies = {
    "مرحبا": "أهلاً بك في Projexa! كيف يمكنني مساعدتك في مشروعك اليوم؟ ✨",
    "سعر": "أسعارنا تنافسية وتبدأ من 500 ج.م، وتختلف حسب حجم المشروع. يمكنك مراجعة صفحة المشاريع لمعرفة السعر الدقيق لكل مشروع.",
    "هندسة": "لدينا قسم خاص لمشاريع الهندسة (نظم مدمجة، تحكم، وتصميم). هل تود استعراضها؟",
    "حاسبات": "مشاريع الحاسبات لدينا تشمل (ويب، تطبيقات موبايل، ذكاء اصطناعي). يمكنك طلب تعديل خاص أيضاً!",
    "طلب": "لطلب مشروع، ببساطة اضغط على زر 'اطلب الآن' أسفل المشروع، أو اذهب لصفحة 'اطلب مشروع' لتعبئة بياناتك.",
    "وقت": "يستغرق تسليم المشاريع الجاهزة أقل من 24 ساعة، أما المشاريع الخاصة فتعتمد على التفاصيل.",
    "شكرا": "العفو! نحن هنا دائماً لخدمتك. بالتوفيق في مشروعك! ❤️"
};

// دالة إرسال الرسالة والرد التلقائي
function sendChatMessage() {
    const input = document.getElementById('chatInput');
    const message = input.value.trim();
    if (!message) return;

    // 1. عرض رسالة المستخدم
    appendMessage('user', message);
    input.value = '';

    // 2. إظهار أن البوت "يكتب الآن..."
    setTimeout(() => {
        let response = "عذراً، لم أفهم سؤالك. يمكنك الاستفسار عن (الأسعار، الكليات، طريقة الطلب، أو وقت التسليم).";
        
        // البحث عن الكلمات المفتاحية في رسالة المستخدم
        const lowerMessage = message.toLowerCase();
        for (let key in autoReplies) {
            if (lowerMessage.includes(key)) {
                response = autoReplies[key];
                break;
            }
        }
        
        // 3. عرض رد البوت
        appendMessage('bot', response);
    }, 800); // تأخير بسيط ليعطي إحساساً بالواقعية
}

function appendMessage(sender, text) {
    const msgDiv = document.getElementById('chatMessages');
    const msgElement = document.createElement('div');
    msgElement.className = `message ${sender}-message`;
    msgElement.style.cssText = sender === 'user' 
        ? "background: var(--secondary); color: var(--primary); align-self: flex-end; padding: 10px; border-radius: 15px; margin-bottom: 10px; max-width: 80%;"
        : "background: #f1f1f1; color: #333; align-self: flex-start; padding: 10px; border-radius: 15px; margin-bottom: 10px; max-width: 80%;";
    
    msgElement.innerText = text;
    msgDiv.appendChild(msgElement);
    msgDiv.scrollTop = msgDiv.scrollHeight; // النزول لآخر رسالة تلقائياً
}
// 2. دالة الفلترة والعرض
function filterByCollege(collegeName) {
    const container = document.getElementById('projectsContainer');
    if (!container) return;

    // مسح المشاريع الحالية لإضافة الجديدة بتأثير حركة بسيط
    container.innerHTML = "";

    // تصفية المصفوفة بناءً على الكلية المختارة
    const filtered = collegeName === "الكل" 
        ? allProjects 
        : allProjects.filter(p => p.college === collegeName);

    // عرض المشاريع المفلترة
    filtered.forEach(project => {
        const card = `
            <div class="card" style="animation: fadeIn 0.5s ease;">
                <div class="card-img">${project.icon}</div>
                <div class="card-body">
                    <span class="card-tag">${project.college}</span>
                    <h3 class="card-title">${project.title}</h3>
                    <p class="card-price">${project.price} EGP</p>
                    <button onclick="goToOrder(${project.id})" class="btn-primary" style="width:100%; margin-top:10px;">اطلب الآن</button>
                </div>
            </div>
        `;
        container.innerHTML += card;
    });

    // تغيير حالة الأزرار (إضافة اللون البنفسجي للزر النشط)
    updateActiveButton(collegeName);
}

function updateActiveButton(name) {
    const buttons = document.querySelectorAll('.filter-btn');
    buttons.forEach(btn => {
        if (btn.innerText.includes(name)) {
            btn.classList.add('active');
            btn.style.background = "var(--primary)";
            btn.style.color = "white";
        } else {
            btn.classList.remove('active');
            btn.style.background = "transparent";
            btn.style.color = "var(--primary)";
        }
    });
}

// دالة الانتقال لصفحة الطلب
function goToOrder(id) {
    localStorage.setItem('selectedProjectID', id);
    window.location.href = 'order.html';
}

// تشغيل العرض الافتراضي عند فتح الصفحة
document.addEventListener('DOMContentLoaded', () => {
    filterByCollege('الكل');
});
