document.querySelectorAll('.question').forEach(question => {
    question.addEventListener('click', () => {
        const item = question.parentNode;
        item.classList.toggle('active');
    });
});
function autotext(textarea){
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
    const c = textarea.value.length;
    document.getElementById('compteur').textContent = c + ' caractères';
}