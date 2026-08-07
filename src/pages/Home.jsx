import React from 'react';
import { IonContent, IonPage, IonHeader, IonToolbar, IonTitle, IonImg } from '@ionic/react';

function Home() {
  // On définit un style réutilisable pour toutes les images
  const imageStyle = {
    borderRadius: '12px',       // Coins arrondis
    boxShadow: '0 4px 8px rgba(0, 0, 0, 0.1)', // Ombre légère pour donner du relief
    marginBottom: '20px',       // Espace sous chaque image
    width: '100%',              // L'image prend toute la largeur disponible
    maxHeight: '300px',         // Limite la hauteur pour éviter les images géantes
    objectFit: 'cover'          // Aligne et coupe proprement l'image dans son cadre
  };

  return (
    <IonPage>
      <IonHeader>
        <IonToolbar>
          <IonTitle>Des Vues d'Ensemble</IonTitle>
        </IonToolbar>
      </IonHeader>
      
      <IonContent className="ion-padding">
        {/* On applique le style à chaque image avec style={imageStyle} */}
        <IonImg style={imageStyle} src="/assets/ionic7.jpg" alt="Vue 7" />
        <IonImg style={imageStyle} src="/assets/ionic8.jpg" alt="Vue 8" />
        <IonImg style={imageStyle} src="/assets/ionic0.jpg" alt="Vue 0" />
        <IonImg style={imageStyle} src="/assets/ionic11.jpg" alt="Vue 11" />
        <IonImg style={imageStyle} src="/assets/ionic12.jpg" alt="Vue 12" />
        <IonImg style={imageStyle} src="/ionic6.jpg" alt="Vue 6" />
        <IonImg style={imageStyle} src="/ionic5.jpg" alt="Vue 5" />
        <IonImg style={imageStyle} src="/ionic4.jpg" alt="Vue 4" />
        <IonImg style={imageStyle} src="/ionic3.jpg" alt="Vue 3" />
        <IonImg style={imageStyle} src="/ionic2.jpg" alt="Vue 2" />
        <IonImg style={imageStyle} src="/ionic1.jpg" alt="Vue 1" />

      </IonContent>
    </IonPage>
  );
}

export default Home;
