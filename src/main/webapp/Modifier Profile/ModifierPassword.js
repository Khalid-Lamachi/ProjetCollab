function validerMotDePasse() {
    const pass = document.getElementById('passNv').value;
    const conpass = document.getElementById('Conpass').value;
    if (pass !== conpass) {
        alert("Les mots de passe ne correspondent pas!");
        return false;
    }
    return true;
}