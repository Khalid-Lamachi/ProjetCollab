function autotext(textarea){
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
    const c = textarea.value.length;
    document.getElementById('compteur').textContent = c + ' / 500 caractères';
}