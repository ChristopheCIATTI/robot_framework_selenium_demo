#README


#  HOW TO INSTALL :
	Requirement :
		Python 3.13 
		venv
	
	apres avoir cloner le repos git : 
	sur votre environement python 3 (venv recommandé ) executer cette commande dans un terminal pour installer les paquets specifique a ce deployment de tests :
		pip install -r requirements.txt


# HOW TO RUN

	executer dans un terminal : 
	pour lancer tout les scenario de tests dans directory tests 
		py -m robot tests/
	
	ou pour lancer un seul scenario 
		py -m robot tests/tests.robot 
	
	
# DEBUG
	si "py" fonctionne pas ou si c'est qui est deriser, utiler un autre intrepreteur (le votre)

# REPORT
    les rapport de tests generé sont habituellement a la racine du projet.

# REPORTS
    des rapports par default sont fournit dans le directory /reports