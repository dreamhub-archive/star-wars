
turf/Teleporter
	var/goto_x=1
	var/goto_y=1
	var/goto_z=1
	Enter(mob/M)
		if(M.client)
			M.loc = locate(goto_x,goto_y,goto_z)

turf/prop
	BarrierBox
		icon='NewProp.dmi'
		icon_state="BarrierBox"
	StorageCase
		icon='NewProp2.dmi'
		icon_state="Case"
	Tree
		icon='NewProp3.dmi'
		icon_state="Tree"

turf/Stage
	icon='Stage.dmi'
	Center
		icon_state="RCarpet"
	Bottom
		icon_state="Yfringe1"
	Right
		icon_state="Yfringe2"
	Left
		icon_state="Yfringe3"
	Top
		icon_state="Yfringe4"
	Riser
		icon_state="Riser"
		density = 1
	BL_Corner
		icon_state="Yfringe5"
	BR_Corner
		icon_state="Yfringe6"
	TR_Corner
		icon_state="Yfringe7"
	TL_Corner
		icon_state="Yfringe8"
	window
		icon_state="window"
		density = 1
turf/Carpet
	icon='Carpet.dmi'
	Center
		icon_state="RCarpet"
	Bottom
		icon_state="Yfringe1"
	Right
		icon_state="Yfringe2"
	Left
		icon_state="Yfringe3"
	Top
		icon_state="Yfringe4"
	BL_Corner
		icon_state="Yfringe5"
	BR_Corner
		icon_state="Yfringe6"
	TR_Corner
		icon_state="Yfringe7"
	TL_Corner
		icon_state="Yfringe8"
turf/Start
	layer=3
	Title1
		icon='New2.jpg'
		density = 1
	Space
		//icon='star.jpg'
		density = 1
turf
	Opacity
		density=1
		opacity=1
	Opacity2
		icon='black.dmi'
		density=1
		opacity=1
	Density
		icon='black.dmi'
		density=1
turf/Shuttles
	Shuttles
		Shuttle1
			icon='shuttle.png'
			density=1
		Shuttle2
			icon='shuttle2.png'
			density=1
turf/Space
	icon='techturf.dmi'
	W
		icon_state="W"
		density=1
	Top
		icon_state="Top"
		density=1
	Floor
		icon_state="Floor"
	Tile
		icon_state="Tile"
	Trim1
		icon_state="1"
	Trim2
		icon_state="2"
	Trim3
		icon_state="3"
	Trim4
		icon_state="4"
	Stars
		icon='Space.dmi'
		Oxygen=0
		Burnable=0
		icon_state="1"
		New()
			..()
			icon_state=pick("1","2","3","4","5")

turf/Dantooine
	icon='Dantooine.dmi'
	Cave
		icon_state="Cave"
	Grass
		icon_state="Grass"
	Cliff
		icon_state="Cliff"
		density=1
	Ent
		icon_state="Ent"
		density=1
	CliffL
		icon_state="L"
		density=1
	CliffR
		icon_state="R"
		density=1
	CliffT
		icon_state="T"
		density=1
turf/Tree
	icon='Tree.dmi'
	TL
		icon_state="TL"
		layer = MOB_LAYER+1
	TR
		icon_state="TR"
		layer = MOB_LAYER+1
	BL
		icon_state="BL"
		density=1
	BR
		icon_state="BR"
		density=1
turf/Tatooine
	icon='Desert.dmi'
	Sand
		icon_state="Sand"
	Path
		icon_state="Stones"
	PathSE
		icon_state="SE"
	PathSW
		icon_state="SW"
	PathNE
		icon_state="NE"
	PathNW
		icon_state="NW"


turf/Korriban
	icon='Koriban.dmi'
	Wall
		icon_state="wall"
		density = 1
	Wall2
		icon_state="wall2"
		density = 1
	Floor
		icon_state="floor"
	Steps
		icon_state="steps"
	Lava
		icon_state="lava"
		density = 1

turf/Outside
	icon='icons.dmi'
	Hoth_Cave
		icon_state="Hoth Cave"
	Stairs
		icon_state="stairs"
	Grass
		icon_state="grass"
	Snow
		icon_state="snow"
	Water
		icon_state="water"
		density = 1
	Cliff
		icon_state="cliff"
		density = 1
	CliffN
		icon_state="CN"
		density = 1
	CliffT
		icon_state="N"
		density = 1
	CliffE
		icon_state="CE"
		density = 1
	CliffW
		icon_state="CW"
		density = 1
	WaterFall
		icon_state="waterfall"
	Water3
		icon_state="water2"
		density=1
	space
		icon_state="space"
		density=1
	space1
		icon_state="space1"
		density=1
	space2
		icon_state="space2"
		density=1
	space3
		icon_state="space3"
		density=1

	Sand
		icon_state="sand"
	Sand2
		icon_state="sand2"
	Wall
		icon_state="brick"
		density = 1
	Floor
		icon_state="floor"
turf/Hoth
	icon='Hoth.dmi'
	Wall
		icon_state="N"
		density=1
	Ice
		icon_state="Ice"
		density=1
	Top1
		icon_state="W"
		density=1
	Top2
		icon_state="E"
		density=1
	Top3
		icon_state="NW"
		density=1
	Top4
		icon_state="NE"
		density=1
	Top5
		icon_state="SE"
		density=1
	Top6
		icon_state="SW"
		density=1
turf/Naboo
	icon='Naboo.dmi'
	Top1
		icon_state="WTV"
		density=1
	Top2
		icon_state="WTH"
		density=1
	Top3
		icon_state="WTNW"
		density=1
	Top4
		icon_state="WTNE"
		density=1
	Top5
		icon_state="WTSE"
		density=1
	Top6
		icon_state="WTSW"
		density=1
turf/Korriban_Top
	icon='Korriban Tops.dmi'
	Top1
		icon_state="WTV"
		density=1
	Top2
		icon_state="WTH"
		density=1
	Top3
		icon_state="WTNW"
		density=1
	Top4
		icon_state="WTNE"
		density=1
	Top5
		icon_state="WTSE"
		density=1
	Top6
		icon_state="WTSW"
		density=1
turf/Prison
	icon='Prison.dmi'
	Wall
		icon_state="N"
		density=1
	Floor
		icon_state="Tile"
	Top1
		icon_state="W"
		density=1
	Top2
		icon_state="E"
		density=1
	Top3
		icon_state="NW"
		density=1
	Top4
		icon_state="NE"
		density=1
	Top5
		icon_state="SE"
		density=1
	Top6
		icon_state="SW"
		density=1
	Gate
		icon_state="gate"
		density=1

turf/Desert
	icon='Desert Turf.dmi'
	Sand
		icon_state="Sand"
	Rocky_Sand
		icon_state="Rocky Sand"

turf/Station
	icon='Ship.dmi'
	Ship
		icon_state="Ship"
		density= 1
		opacity= 1

turf/Des_Pillar
	icon='Desert Pillar.dmi'
	Rock_Pillar
		icon_state="Pillar"
		density= 1
		opacity= 1

turf/Tree
	icon='Desert Tree.dmi'
	Tree
		icon_state="Tree"
		density= 1
		opacity= 0

turf/Pillar2
	icon='Pillar.dmi'
	Pillar2
		icon_state="Pillar2"
		density= 1
		opacity= 1

turf/VolcanicWall
	icon='Volcanic Wall.dmi'
	VolcanicWall
		icon_state="VolcanicWall"
		density= 1
		opacity= 1

turf/Water
	icon='water.dmi'
	Water
		icon_state="Water1"
		density= 1
		opacity= 0

turf/Water2
	icon='water1.dmi'
	Water2
		icon_state="Water2"
		density= 1
		opacity= 0

turf/PillarTop
	icon='PillarTop.dmi'
	PillarTop
		icon_state="PillarTop"
		density= 1
		opacity= 1

turf/PillarWall
	icon='PillarWall.dmi'
	PillarWall
		icon_state="PillarWall"
		density= 1
		opacity= 1


turf/DesertWall
	icon='Desert Wall.dmi'
	Left
		icon_state="Left"
	Middle
		icon_state="Middle"
	Right
		icon_state="Right"
	Wall
		icon_state="Wall"
		density=1
		opacity=0
	WallB
		icon_state="WallB"
		density=1
		opacity=0

turf/RoughEarth
	icon='Rough Earth Turf.dmi'
	RoughEarth
		icon_state="RoughEarth"

turf/VolcanicEarth
	icon='Volcanic Earth Turf.dmi'
	VolcanicEarth
		icon_state="Volcanic Earth"

turf/SmallHole
	icon='Small Hole.dmi'
	SmallHole
		icon_state="HoleS"

turf/LargeHole
	icon='Large Hole.dmi'
	LargeHole
		icon_state="HoleL"

turf/ShipTile
	icon='ShipTiles.dmi'
	ShipTile1
		icon_state="ShipTile1"

turf/ShipWall
	icon='ShipWall.dmi'
	ShipWall
		icon_state="ShipWall1"
		density = 1

turf/ShipWall2
	icon='ShipWall2.dmi'
	ShipWall2
		icon_state="ShipWall2"
		density = 1

turf/ShipExit
	icon='ShipExit.dmi'
	ShipExit
		icon_state="Main"

turf/ShipDoor
	icon='ShipDoor.dmi'
	ShipDoor
		icon_state="Closed"

turf/ShipOuterWall
	icon='WallShip.dmi'
	ShipWall2
		icon_state="ShipOuterWall"

turf/ShipInterior
	icon='Ship Interior.dmi'
	ShipInterior
		icon_state="ShipInterior"

turf/BridgeEntrance
	icon='BridgeEntrance.dmi'
	Entrance
		icon_state="Entrance"
		density=0
		opacity=1