# pmdm_2526_1c_f_r3_01

go_router + Drawer + NavigationBar

## Introducción

En este ejercicio debes completar el proyecto proporcionado implementando la navegación mediante go_router y componentes de Material 3.

## Tareas

**1. Configuración inicial**
- Añadir la dependencia go_router en pubspec.yaml.  
- Configurar las siguientes rutas en my_app.dart: 
  - MyHomePage  
    └── ProfilePage  
    └── ItemsPage  
    └──── ItemPage (recibe id)
- Configurar MaterialApp para que utilice la configuración de las rutas.

**2. HomePage**
- Añadir un Drawer con dos opciones:  
  - Ir a Profile
  - Ir a Items
- Añadir un NavigationBar con tres destinos:  
  - Sección A
  - Sección B
  - Sección C
- Al pulsar un destino del NavigationBar, cambiar la sección activa.

**3. Items**
- Desde ItemsPage, navegar a ItemPage pasando el valor 13 como id.

**4. Item**
- Implementar el botón de cierre para volver a la pantalla anterior.

## Requisitos

- No usar Navigator.
- Usar exclusivamente go_router.
- El proyecto debe compilar y funcionar correctamente.
- Respetar la estructura dada.
- Aportar solución justo debajo de cada TODO.

## TODOs

Lista de los TODOs y su ubicación (archivo y método)

### - pubspec.yaml

**dependencies:**
- TODO PMDM 01: Añadir paquete go_router

### - lib/my_app.dart

- TODO PMDM 02: Crea la siguiente configuración de rutas para go_router:
  + => MyHomePage
    + => ProfilePage
    + => ItemsPage
        + => ItemPage

**build()**
- TODO PMDM 03: Modifica MaterialApp para que use la configuración del TODO 02

### - lib/pages/home/home_page.dart

**_buildDrawer()**
- TODO PMDM 04: Añade un Drawer con 2 opciones: Ir a profile e Ir a items

**_buildBottomNavigationBar()**
- TODO PMDM 05: Añade un NavigationBar con 3 destinos: Sección A, Sección B y Sección C

**_navigationBarDestinationSelected()**
- TODO PMDM 06: Al hacer click sobre un destino del NavigationBar cambiar la sección activa

### - lib/pages/items/items_page.dart

**_goToItem()**
- TODO PMDM 07: Ir ItemPage pasándo 13 como valor para el id

### - lib/pages/item/item_page.dart

**_close()**
- TODO PMDM 08: Volver a la anterior

