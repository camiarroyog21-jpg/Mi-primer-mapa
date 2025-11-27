
latitud <- c(6.274666667, 6.204583333, 6.21275, 6.303916667, 6.376277778,
             6.139027778, 6.173333333, 4.893194444, 6.365611111, 11.03819444,
             3.345416667, 4.547361111, 5.774805556, 2.218416667, 3.231833333,
             11.20361111, 8.657444444, 5.911277778, 6.2235, 6.268972222)

longitud <- c(-75.58877778, -75.58980556, -75.595, -75.58969444, -75.48613889,
              -75.37933333, -75.42830556, -75.31416667, -72.32919444, -73.92511111,
              -74.00269444, -73.73330556, -74.68844444, -74.05383333, -75.16811111,
              -74.22766667, -77.3665, -74.72516667, -75.17825, -75.56594444)

place <- c("ITM Fraternidad", "CAMPOS DE PAZ", "ARKADIA CENTRO COMERCIAL",
           "MIRADOR CERRO EL PICACHO", "PARQUE COMFAMA COPACABANA",
           "PARQUE RECREATIVO COMFAMA RIONEGRO", "AEROPUERTO INTERNACIONAL JOSE MARIA CORDOVA",
           "NEVADO DEL RUIZ", "PARQUE NACIONAL NATURAL EL COCUY",
           "CIUDAD PERDIDA DESDE SANTA MARTA", "CAÑON DEL GUEJAR",
           "PARQUE NACIONAL NATURAL CHINGAZA", "NORCASIA Y RIO LA MIEL",
           "LA MACARENA", "DESIERTO DE LA TATACOA", "EL RODADERO",
           "SAPZURRO", "ACIENDA NAPOLES", "PIEDRA DEL PEÑOL", "PLANETARIO DE MEDELLIN")

df <- data.frame(latitud = latitud, longitud = longitud, place = place, stringsAsFactors = FALSE)

library(sf)
library(leaflet)
library(htmlwidgets)

# Convertir df a objeto sf
points <- st_as_sf(df, coords = c("longitud", "latitud"), crs = 4326)

library(htmlwidgets)

leaflet(points) %>% 
  addTiles() %>% 
  addMarkers(popup = ~place) %>% 
  onRender("
    function(el, x) {
      var div = L.DomUtil.create('div', '');
      div.innerHTML = '<h1>Mi primer mapa 🗺️</h1>';
      div.style.position = 'absolute';
      div.style.top = '10px';
      div.style.right = '10px';
      div.style.zIndex = 1000;
      div.style.background = 'white';
      div.style.padding = '8px';
      div.style.borderRadius = '6px';
      el.appendChild(div);
    }
  ")
install.packages(c("leaflet", "sf", "htmlwidgets"))
library(leaflet)
library(sf)
library(htmlwidgets)

remove.packages("sf")
install.packages("sf")
install.packages("tinytex")
tinytex::install_tinytex()

