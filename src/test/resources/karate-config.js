function fn() {

/* =========================
     ENVIRONMENT MANAGEMENT
     ========================= */

  var env = karate.env; // valeur passée par -Dkarate.env
  if (!env) {
    env = 'recette'; // environnement par défaut
  }

karate.log('Karate environment is:', env);

  var config = {};

  if (env === 'recette') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com/';
  }
  else if (env === 'preprod') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com/';
  }
  else if (env === 'prod') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com/';
  }

  return config;
}