function fonctionform() {
    const conn = document.getElementById('connexion');
    const insc = document.getElementById('inscription');
    conn.classList.toggle('hidden');
    insc.classList.toggle('hidden');
  }
  window.onload = function() {
    if (window.location.hash === '#inscription') {
      fonctionform();
    }
  }
  
  const radios = document.getElementsByName('role');
  for (let radio of radios) {
    radio.addEventListener('change', function() {
      const label = document.getElementById('label_filiere');
      const filiereGroupe = document.querySelector('.filiereGroupe');
      
      // Supprimer l'ancien input
      filiereGroupe.innerHTML = "";
  
      if (this.value === 'etudiant') {
        label.innerText = "Filière";
        
        // Créer à nouveau un select
        const select = document.createElement('select');
        select.id = "filieres";
        select.name = "filieres";
        select.required = true;
        
        const options = [
          "Sciences de la Matière Physique (SMP)",
          "Sciences de la Matière Chimie (SMC)",
          "Sciences Mathématiques et Informatique (SMI)",
          "Sciences de la Vie (SV)",
          "Sciences de la Terre et de l'Univers (STU)",
          "Électronique, Électrotechnique, Automatique et Informatique Industrielle",
          "Chimie Analytique, Contrôle de Qualité et Environnement",
          "Pharmacologie et Développement des Molécules Bioactives",
          "Sciences Biomédicales et Qualité (SBQ)",
          "Applications Matériaux Avancés (MAA)",
          "Sciences Mathématiques et Applications (SMA)",
          "Méthodes et Procédés d'Analyse (MPA)",
          "Sciences et Technologies de Laboratoire, Biotechnologies",
          "Gestion de l'Environnement et Développement Durable (GEDD)",
          "Master géomatique Appliquée aux Géosciences et à l'Environnement (GAGE)",
          "Autre"
        ];
  
        options.forEach(optText => {
          const option = document.createElement('option');
          option.textContent = optText;
          select.appendChild(option);
        });
  
        filiereGroupe.appendChild(select);
  
      } else if (this.value === 'professeur') {
        label.innerText = "Spécialité";
        
        // Créer un input text
        const input = document.createElement('input');
        input.type = "text";
        input.name = "specialite";
        input.id = "specialite";
        input.placeholder = "Votre spécialité";
        input.required = true;
  
        filiereGroupe.appendChild(input);
      }
    });
  }
  
  function validerMotDePasse() {
      var password = document.getElementById("insc_pass").value;
      var confirmerPassword = document.getElementById("Cpass").value;

      if (password !== confirmerPassword) {
        alert("Les mots de passe ne correspondent pas !");
        return false;
      }

      return true;
    }