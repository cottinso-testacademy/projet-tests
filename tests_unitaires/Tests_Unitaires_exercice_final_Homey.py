# Tests unitaires pour le système de gestion Homey - à compléter par les étudiants
import unittest
from exercice_final_homey import HomeyManager, Propriete

class TestHomeyManager(unittest.TestCase):
    """
    Classe de tests unitaires pour le système de gestion Homey.
    
    TODO: Complétez les tests en utilisant toutes les assertions apprises :
    - assertEqual, assertTrue, assertFalse  
    - assertIsNone, assertIsNotNone
    - assertIn, assertNotIn
    - assertRaises
    """
    
    def setUp(self):
        """Prépare un HomeyManager et quelques propriétés de test avant chaque test.
           Utilisation de setUp() pour éviter la duplication de code."""
        # TODO: Initialiser self.manager et ajouter quelques propriétés de test
  
        self.manager = HomeyManager()

        # Ajout de propriétés de test
        self.propriete1 = self.manager.ajouter_propriete(1, "maison de ville", 100.0)
        self.propriete2 = self.manager.ajouter_propriete(2, "Rooftop", 200.0)
        self.propriete3 = self.manager.ajouter_propriete(3, "Villa mer", 300.0)

        
    

    # TODO: Tests pour ajouter_propriete()
    # 1. Test ajout propriété valide (assertEqual)
    def test_ajout_propriete_valide (self):
        nouvelle_propriete = self.manager.ajouter_propriete(4, "Maison Campagne", 100.0)
        self.assertEqual(nouvelle_propriete.nom, "Maison Campagne")
        self.assertEqual(nouvelle_propriete.prix_par_nuit, 100.0)
        self.assertTrue(nouvelle_propriete.est_disponible)

    # 2. Test ajout propriété avec ID existant (assertRaises ValueError)
    def test_ajouter_propriete_id_double(self):
        with self.assertRaises(ValueError):
            self.manager.ajouter_propriete(1, "Propriété en double", 90.0)

    # 3. Test ajout propriété avec prix par nuit negatif (assertRaises ValueError)
    def test_ajouter_propriete_prix_negatif(self):
        with self.assertRaises(ValueError):
            self.manager.ajouter_propriete(10, "Propriété gratuite", -50.0)
   
    
    # TODO: Tests pour supprimer_propriete()
    # 4. Test suppression propriété existante (assertTrue)
    def test_supprimer_propriete_existante(self):
        resultat = self.manager.supprimer_propriete(1)
        self.assertTrue(resultat)
        # Vérification que la propriété n'existe plus
        propriete_supprimee = self.manager.obtenir_propriete(1)
        self.assertIsNone(propriete_supprimee)

    # 5. Test suppression propriété inexistante (assertFalse)
    def test_supprimer_propriete_inexistante(self):
        resultat = self.manager.supprimer_propriete(999)
        self.assertFalse(resultat)
    
    # TODO: Tests pour obtenir_propriete()
    # 6. Test obtention propriété existante (assertIsNotNone)
    def test_obtention_une_propriete_existante(self):
        propriete = self.manager.obtenir_propriete(2)
        self.assertIsNotNone(propriete)
        self.assertEqual(propriete.nom, "Rooftop")

    # 7. Test obtention propriété inexistante (assertIsNone)
    def test_obtention_une_propriete_inexistante(self):
        propriete = self.manager.obtenir_propriete(999)
        self.assertIsNone(propriete)

    # TODO: Tests pour rechercher_par_nom()
    # 8. Test recherche nom existant (assertIn)
    def test_recherche_nom_propriete_existant(self):
        proprietes_maison_de_ville = self.manager.rechercher_par_nom("maison de ville")
        self.assertIn(self.propriete1, proprietes_maison_de_ville)
        self.assertNotIn(self.propriete2, proprietes_maison_de_ville)
    # 9. Test recherche nom inexistant (liste vide)
    def test_recherche_nom_propriete_inexistant(self):
        proprietes_inexistantes = self.manager.rechercher_par_nom("garage")
        self.assertEqual(len(proprietes_inexistantes), 0)
    
    # TODO: Tests pour reserver_propriete()
    # 10. Test réservation valide (assertTrue)
    def test_reservation_valide(self):
        resultat = self.manager.reserver_propriete(1)
        self.assertTrue(resultat)
        # Vérification que la propriété est maintenant indisponible
        self.assertFalse(self.propriete1.est_disponible)

    # 11. Test réservation propriété inexistante (assertFalse)
    def test_reservation_propriete_inexistante(self):
        resultat = self.manager.reserver_propriete(999)
        self.assertFalse(resultat)

    # 12. Test réservation propriété déjà réservée (assertFalse)
    def test_reservation_propriete_deja_reservee(self):
        premiere_reservation = self.manager.reserver_propriete(2)
        self.assertTrue(premiere_reservation)
        deuxieme_reservation = self.manager.reserver_propriete(2)
        self.assertFalse(deuxieme_reservation)

    # TODO: Tests pour libérer_propriete()
    # 13. Test libérer propriété déjà réservée        
    def test_liberer_propriete_inexistante(self):
        self.assertFalse(self.manager.liberer_propriete(999))

    def test_liberer_propriete_deja_libre(self):
    # Au départ, la propriété 1 est disponible
        self.assertFalse(self.manager.liberer_propriete(1))

    def test_liberer_propriete_reservee(self):
        self.manager.reserver_propriete(1)
        self.assertTrue(self.manager.liberer_propriete(1))
    # Vérifier que la propriété est bien redevenue disponible
        self.assertIn(self.propriete1, self.manager.obtenir_proprietes_disponibles())
             
    # TODO: Tests pour les listes de propriétés
    # 14. Test obtenir propriétés disponibles (assertIn/assertNotIn)
    def test_obtenir_liste_proprietes_disponibles(self):
        proprietes_disponibles = self.manager.obtenir_proprietes_disponibles()
        
        self.assertEqual(len(proprietes_disponibles), 3)
        self.assertIn(self.propriete1, proprietes_disponibles)
        self.assertIn(self.propriete2, proprietes_disponibles)
        self.assertIn(self.propriete3, proprietes_disponibles)

        self.manager.reserver_propriete(1)
        proprietes_disponibles = self.manager.obtenir_proprietes_disponibles()
        self.assertEqual(len(proprietes_disponibles), 2)
        self.assertNotIn(self.propriete1, proprietes_disponibles)
        
    # 15. Test obtenir propriétés réservées (assertIn/assertNotIn)
    def test_obtenir_liste_proprietes_indisponibles(self):
        proprietes_reservees = self.manager.obtenir_proprietes_reservees()
        self.assertEqual(len(proprietes_reservees), 0)

        self.manager.reserver_propriete(1)
        proprietes_reservees = self.manager.obtenir_proprietes_reservees()
        self.assertEqual(len(proprietes_reservees), 1)
        self.assertIn(self.propriete1, proprietes_reservees)
        self.assertNotIn(self.propriete2, proprietes_reservees)


if __name__ == "__main__":
    unittest.main()
