const liens = document.querySelectorAll('a');

    liens.forEach(lien => {
    lien.addEventListener('click', function(e) {
        liens.forEach(l => l.classList.remove('active')); // enlever active sur tous
        this.classList.add('active'); // ajouter active sur le lien cliqué
    });
    });

        const btn_menu = document.getElementById('btn-menu');
        const barre = document.getElementById('gauche');
        const cacher = document.getElementById('cacher');
        
    btn_menu.addEventListener('click', function() {
            btn_menu.classList.toggle('active');
            barre.classList.toggle('fermer');
            barre.classList.toggle('active');
            cacher.classList.toggle('active');
    });
    cacher.addEventListener('click', function() {
        barre.classList.add('fermer');
        btn_menu.classList.remove('active');
        cacher.classList.remove('active');
    });
