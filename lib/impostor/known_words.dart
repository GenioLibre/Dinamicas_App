/// Palabras de Descífralo, en español, que casi todos conocen.
/// Con una rara nadie sabría qué pista dar.
const knownWords = {
  // Nombres
  'Eva', 'Adán', 'Caín', 'Abel', 'Noé', 'Matusalén', 'Abraham', 'Sara', //
  'Isaac', 'Rebeca', 'Esaú', 'Jacob', 'Raquel', 'José', 'Moisés', 'Aarón',
  'Miriam', 'Josué', 'Débora', 'Gedeón', 'Sansón', 'Dalila', 'Rut', 'Samuel',
  'Saúl', 'Goliat', 'David', 'Salomón', 'Jezabel', 'Elías', 'Eliseo',
  'Nehemías', 'Ester', 'Isaías', 'Nabucodonosor', 'Daniel', 'Jonás', 'Herodes',
  'Mateo', 'Pedro', 'Judas', 'Pilato', 'Barrabás', 'Gabriel', 'María', 'Marta',
  'Zaqueo', 'Lázaro', 'Nicodemo', 'Tomás', 'Pablo', 'Magdalena', 'Timoteo',
  // Lugares
  'Edén', 'Babel', 'Canaán', 'Sodoma', 'Egipto', 'Sinaí', 'Jericó', 'Templo',
  'Babilonia', 'Nínive', 'Belén', 'Jordán', 'Desierto', 'Galilea', 'Getsemaní',
  'Nazaret', 'Jerusalén', 'Damasco', 'Paraíso', 'Cielo', 'Prisión', 'Viña',
  'Granero', 'Tabernáculo', 'Sinagoga',
  // Personajes y grupos
  'Faraón', 'Pastor', 'Profeta', 'Ángel', 'Samaritano', 'Discípulo', 'Fariseo',
  'Sacerdote', 'Carpintero', 'Pescador', 'Apóstol', 'Reina', 'Soldado', 'Viuda',
  'Misionero', 'Carcelero', 'Abuela', 'Sembrador', 'Pródigo', 'Ladrones',
  'Siervo', 'Gobernador', 'Centurión',
  // Libros
  'Génesis', 'Éxodo', 'Salmo', 'Proverbios', 'Apocalipsis', 'Hechos', 'Romanos',
  'Números', 'Hebreos',
  // Objetos
  'Altar', 'Honda', 'Trono', 'Red', 'Perla', 'Pesebre', 'Cruz', 'Trompeta',
  'Arca', 'Espada', 'Escudo', 'Corona', 'Anillo', 'Túnica', 'Barca', 'Lámpara',
  'Moneda', 'Arpa', 'Tesoro', 'Sandalias', 'Escalera', 'Carro', 'Sepulcro',
  'Muralla', 'Candelabro', 'Talentos', 'Herencia', 'Deuda',
  // Comida
  'Maná', 'Sal', 'Pan', 'Levadura', 'Miel', 'Higo', 'Aceite', 'Vino',
  'Lentejas', 'Uvas', 'Trigo', 'Leche', 'Pez',
  // Animales
  'Oveja', 'Cerdos', 'Perro', 'Asna', 'Caballo', 'Oso', 'Lobo', 'Zorro',
  'Hormiga', 'Abeja', 'Mosca', 'Becerro', 'Cordero', 'Serpiente', 'Paloma',
  'León', 'Camello', 'Cuervo', 'Langostas', 'Águila', 'Gallo', 'Escorpión',
  'Cabrito',
  // Naturaleza
  'Luz', 'Estrella', 'Tormenta', 'Terremoto', 'Montaña', 'Nube', 'Semilla',
  'Oscuridad', 'Relámpago', 'Cosecha', 'Mostaza',
  // Sentimientos y virtudes
  'Paciencia', 'Alegría', 'Paz', 'Amor', 'Tristeza', 'Temor', 'Envidia',
  'Orgullo', 'Humildad', 'Esperanza', 'Sabiduría', 'Arrepentimiento',
  'Generosidad', 'Misericordia', 'Compasión', 'Fidelidad', 'Justicia',
  // Verbos
  'Bautizar', 'Perdonar', 'Predicar', 'Adorar', 'Ayunar', 'Orar', 'Creer',
  'Sanar', 'Compartir', 'Alabar', 'Servir', 'Cantar', 'Sembrar', 'Bendecir',
  // Sucesos
  'Diluvio', 'Crucifixión', 'Resurrección', 'Creación', 'Navidad', 'Pascua',
  'Milagro', 'Boda', 'Naufragio', 'Tentación', 'Pentecostés', 'Nacimiento',
  'Banquete',
  // Enseñanzas
  'Mandamientos', 'Gracia', 'Amén', 'Salvación', 'Sacrificio', 'Promesa',
  'Pecado', 'Verdad', 'Eternidad', 'Comunión', 'Testamento',
};
