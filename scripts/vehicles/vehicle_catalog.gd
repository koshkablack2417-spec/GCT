extends RefCounted
## GRAND COAST — central original vehicle catalogue.
## Data only: vehicle scenes, handling and enter/exit integration are separate milestones.

const VEHICLES: Array[Dictionary] = [
    {"id":"gct_coupe_s1","name":"GCT Sirocco","class":"sports","body":"coupe","seats":2,"max_speed_kmh":238,"acceleration":7.8,"handling":8.7,"mass_kg":1420,"drive":"RWD","colors":["Pearl White","Graphite","Coastal Blue","Sunset Red"],"unlock":"starter"},
    {"id":"gct_sport_sedan_s1","name":"GCT Meridian","class":"sports_sedan","body":"sedan","seats":5,"max_speed_kmh":252,"acceleration":7.5,"handling":8.2,"mass_kg":1680,"drive":"AWD","colors":["Silver","Black","Deep Blue","Burgundy"],"unlock":"starter"},
    {"id":"gct_terra_suv_s1","name":"GCT Terra","class":"suv","body":"suv","seats":5,"max_speed_kmh":205,"acceleration":9.2,"handling":7.0,"mass_kg":1980,"drive":"AWD","colors":["Sand","White","Forest Green","Charcoal"],"unlock":"starter"},
    {"id":"gct_vista_hatch","name":"GCT Vista","class":"city","body":"hatchback","seats":5,"max_speed_kmh":178,"acceleration":12.0,"handling":8.0,"mass_kg":1180,"drive":"FWD","colors":["Yellow","White","Aqua","Black"],"unlock":"starter"},
    {"id":"gct_marina_convertible","name":"GCT Marina","class":"sports","body":"convertible","seats":2,"max_speed_kmh":224,"acceleration":8.4,"handling":8.5,"mass_kg":1510,"drive":"RWD","colors":["Coral","White","Navy","Silver"],"unlock":"dealer"},
    {"id":"gct_vento_gt","name":"GCT Vento GT","class":"super","body":"mid_engine_coupe","seats":2,"max_speed_kmh":318,"acceleration":4.1,"handling":9.2,"mass_kg":1390,"drive":"AWD","colors":["Lime","Arctic White","Carbon Grey","Orange"],"unlock":"late_story"},
    {"id":"gct_nova_rs","name":"GCT Nova RS","class":"super","body":"low_coupe","seats":2,"max_speed_kmh":306,"acceleration":4.3,"handling":9.0,"mass_kg":1450,"drive":"RWD","colors":["Rosso","Black","Ice Blue","Pearl"],"unlock":"dealer"},
    {"id":"gct_atlas_lux","name":"GCT Atlas L","class":"luxury","body":"luxury_sedan","seats":5,"max_speed_kmh":242,"acceleration":7.1,"handling":7.7,"mass_kg":2050,"drive":"AWD","colors":["Obsidian","Champagne","Silver","Midnight Blue"],"unlock":"dealer"},
    {"id":"gct_crown_exec","name":"GCT Crown","class":"luxury","body":"executive_sedan","seats":5,"max_speed_kmh":228,"acceleration":7.8,"handling":7.5,"mass_kg":1940,"drive":"RWD","colors":["Black","Pearl","Slate","Dark Green"],"unlock":"dealer"},
    {"id":"gct_terra_xl","name":"GCT Terra XL","class":"suv","body":"large_suv","seats":7,"max_speed_kmh":198,"acceleration":9.8,"handling":6.8,"mass_kg":2360,"drive":"AWD","colors":["White","Graphite","Bronze","Blue"],"unlock":"dealer"},
    {"id":"gct_dune_4x4","name":"GCT Dune","class":"offroad","body":"offroad_suv","seats":5,"max_speed_kmh":185,"acceleration":10.2,"handling":7.4,"mass_kg":2140,"drive":"4WD","colors":["Desert Tan","Olive","White","Black"],"unlock":"dealer"},
    {"id":"gct_ranger_pickup","name":"GCT Ranger","class":"utility","body":"pickup","seats":5,"max_speed_kmh":190,"acceleration":10.0,"handling":7.1,"mass_kg":2210,"drive":"4WD","colors":["Red","White","Sand","Dark Grey"],"unlock":"dealer"},
    {"id":"gct_courier_van","name":"GCT Courier","class":"utility","body":"panel_van","seats":3,"max_speed_kmh":165,"acceleration":13.0,"handling":6.8,"mass_kg":1880,"drive":"FWD","colors":["White","Blue","Silver"],"unlock":"traffic"},
    {"id":"gct_family_mp","name":"GCT Family","class":"family","body":"minivan","seats":7,"max_speed_kmh":182,"acceleration":11.0,"handling":7.0,"mass_kg":1860,"drive":"FWD","colors":["Silver","Blue","White","Red"],"unlock":"dealer"},
    {"id":"gct_coast_wagon","name":"GCT Coastline","class":"family","body":"estate","seats":5,"max_speed_kmh":214,"acceleration":8.8,"handling":7.8,"mass_kg":1720,"drive":"AWD","colors":["Grey","Green","White","Navy"],"unlock":"dealer"},
    {"id":"gct_classic_01","name":"GCT Sol Classic","class":"classic","body":"classic_coupe","seats":2,"max_speed_kmh":190,"acceleration":10.0,"handling":7.6,"mass_kg":1320,"drive":"RWD","colors":["Cream","Sky Blue","Black","Orange"],"unlock":"collection"},
    {"id":"gct_classic_02","name":"GCT Avenida","class":"classic","body":"classic_sedan","seats":5,"max_speed_kmh":168,"acceleration":12.5,"handling":6.9,"mass_kg":1460,"drive":"RWD","colors":["Ivory","Burgundy","Olive","Grey"],"unlock":"collection"},
    {"id":"gct_taxi_sedan","name":"GCT CityCab","class":"service","body":"taxi_sedan","seats":4,"max_speed_kmh":175,"acceleration":11.5,"handling":7.0,"mass_kg":1590,"drive":"FWD","colors":["Taxi Yellow","White"],"unlock":"traffic"},
    {"id":"gct_taxi_van","name":"GCT CityCab XL","class":"service","body":"taxi_van","seats":6,"max_speed_kmh":160,"acceleration":13.2,"handling":6.7,"mass_kg":1940,"drive":"FWD","colors":["Taxi Yellow","White"],"unlock":"traffic"},
    {"id":"gct_police_sedan","name":"GCT Patrol","class":"service","body":"police_sedan","seats":5,"max_speed_kmh":220,"acceleration":7.4,"handling":8.0,"mass_kg":1770,"drive":"AWD","colors":["White and Navy"],"unlock":"world"},
    {"id":"gct_police_suv","name":"GCT Patrol XL","class":"service","body":"police_suv","seats":5,"max_speed_kmh":205,"acceleration":8.5,"handling":7.2,"mass_kg":2180,"drive":"AWD","colors":["White and Navy"],"unlock":"world"},
    {"id":"gct_rescue_van","name":"GCT Rescue","class":"service","body":"rescue_van","seats":3,"max_speed_kmh":170,"acceleration":12.0,"handling":6.9,"mass_kg":2050,"drive":"FWD","colors":["White and Red"],"unlock":"world"},
    {"id":"gct_bus_city","name":"GCT MetroBus","class":"public_transport","body":"city_bus","seats":30,"max_speed_kmh":95,"acceleration":24.0,"handling":5.0,"mass_kg":11800,"drive":"RWD","colors":["White and Turquoise"],"unlock":"world"},
    {"id":"gct_delivery_truck","name":"GCT Hauler","class":"utility","body":"box_truck","seats":3,"max_speed_kmh":125,"acceleration":20.0,"handling":5.6,"mass_kg":7600,"drive":"RWD","colors":["White","Blue","Orange"],"unlock":"world"}
]

static func get_all() -> Array:
    return VEHICLES.duplicate(true)

static func get_by_id(vehicle_id: String) -> Dictionary:
    for vehicle in VEHICLES:
        if vehicle.get("id", "") == vehicle_id:
            return vehicle.duplicate(true)
    return {}

static func get_by_class(vehicle_class: String) -> Array:
    var matches: Array = []
    for vehicle in VEHICLES:
        if vehicle.get("class", "") == vehicle_class:
            matches.append(vehicle.duplicate(true))
    return matches
