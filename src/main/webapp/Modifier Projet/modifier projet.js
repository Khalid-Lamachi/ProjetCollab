function autotext(textarea){
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
    const count = textarea.value.length;
    document.getElementById('compteur').textContent = count + ' caractères';
}