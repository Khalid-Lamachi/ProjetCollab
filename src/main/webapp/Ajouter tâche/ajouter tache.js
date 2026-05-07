const today = new Date().toISOString().split('T')[0];
document.getElementById("dateFin").min = today;

function autotext(textarea){
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
    const c = textarea.value.length;
    document.getElementById('compteur').textContent = c + ' caractères';
}