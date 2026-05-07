const today = new Date().toISOString().split('T')[0];
document.getElementById("date_fin").min = today;

function autotext(textarea){
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
    const count = textarea.value.length;
    document.getElementById('compteur').textContent = count + ' caractères';
}