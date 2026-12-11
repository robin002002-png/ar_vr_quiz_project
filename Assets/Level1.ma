//Maya ASCII 2022 scene
//Name: Level1.ma
//Last modified: Fri, Dec 11, 2026 02:12:40 PM
//Codeset: 1252
requires maya "2022";
currentUnit -l meter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2022";
fileInfo "version" "2022";
fileInfo "cutIdentifier" "202102181415-29bfc1879c";
fileInfo "osv" "Windows 10 Pro v2009 (Build: 26300)";
fileInfo "UUID" "64384011-454F-2164-3EE6-8D9DE760534E";
createNode transform -s -n "persp";
	rename -uid "7A994FD9-470C-03B0-BA62-698A8B6095A3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.28 0.21 0.28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "C86C5211-45B9-914A-8A78-16922604CE35";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".ncp" 0.001;
	setAttr ".fcp" 100;
	setAttr ".fd" 0.05;
	setAttr ".coi" 0.44821869662029939;
	setAttr ".ow" 0.1;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "BB273EBA-4136-7850-D164-87B21D72B846";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 10.001000000000001 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "FED4ACE2-42BB-E266-E29F-A2AB4F9E1491";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".ncp" 0.001;
	setAttr ".fcp" 100;
	setAttr ".fd" 0.05;
	setAttr ".coi" 10.001000000000001;
	setAttr ".ow" 0.3;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
createNode transform -s -n "front";
	rename -uid "7554E5F6-447A-7A02-8605-718FE642DBD3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 10.001000000000001 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "7A866082-4247-4F21-B918-9CA75FA3397E";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".ncp" 0.001;
	setAttr ".fcp" 100;
	setAttr ".fd" 0.05;
	setAttr ".coi" 10.001000000000001;
	setAttr ".ow" 0.3;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "73B07324-4E33-039D-656D-46A39B3D746A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 10.001000000000001 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "D75730CA-4F12-47AA-5545-07A3EF06E8AB";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".ncp" 0.001;
	setAttr ".fcp" 100;
	setAttr ".fd" 0.05;
	setAttr ".coi" 10.001000000000001;
	setAttr ".ow" 0.3;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode transform -n "Level1";
	rename -uid "573E927A-4487-80AA-76B7-4B8A58FB0BE7";
createNode transform -n "Walls_GRP" -p "Level1";
	rename -uid "1A896109-42E5-80D0-4FF5-04970E77EF73";
createNode transform -n "Wall_001" -p "Walls_GRP";
	rename -uid "E33CAE48-4291-451D-1D18-56AE77B070B9";
	setAttr ".t" -type "double3" -4 0.45 -4 ;
createNode mesh -n "Wall_001Shape" -p "Wall_001";
	rename -uid "C4401D38-4095-6BCD-EF20-39ACDD9503DF";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_002" -p "Walls_GRP";
	rename -uid "B091CD0E-4C12-9970-E1DC-C481204BD560";
	setAttr ".t" -type "double3" -5 0.45 -3 ;
createNode mesh -n "Wall_002Shape" -p "Wall_002";
	rename -uid "47C2090A-4950-5DCC-B663-E78A13697FFC";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_003" -p "Walls_GRP";
	rename -uid "7AEFC77A-454A-4F4F-14C2-9BB296C924A4";
	setAttr ".t" -type "double3" -4 0.45 -2 ;
createNode mesh -n "Wall_003Shape" -p "Wall_003";
	rename -uid "C9638917-49DB-29EB-7448-DE946079FDA0";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_004" -p "Walls_GRP";
	rename -uid "BBE8D0F8-4161-AF54-0643-9DA58AF87953";
	setAttr ".t" -type "double3" -5 0.45 -1 ;
createNode mesh -n "Wall_004Shape" -p "Wall_004";
	rename -uid "AA4697CC-4E6A-D674-EBD9-5B97796A0CC7";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_005" -p "Walls_GRP";
	rename -uid "6DB9A786-41FB-1C6E-414E-F6B8905629CC";
	setAttr ".t" -type "double3" -5 0.45 1 ;
createNode mesh -n "Wall_005Shape" -p "Wall_005";
	rename -uid "90F93A24-4734-57BF-7C76-5BA17390101D";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_006" -p "Walls_GRP";
	rename -uid "E78302C0-46FB-540D-852F-CDA4D4A1231E";
	setAttr ".t" -type "double3" -5 0.45 3 ;
createNode mesh -n "Wall_006Shape" -p "Wall_006";
	rename -uid "C455920E-486C-8FF7-750F-4288A6A577F3";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_007" -p "Walls_GRP";
	rename -uid "DDA07FF6-47E4-E343-1FEB-9CB40335E887";
	setAttr ".t" -type "double3" -4 0.45 4 ;
createNode mesh -n "Wall_007Shape" -p "Wall_007";
	rename -uid "934A7845-4573-071F-117F-E38B0F71C620";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_008" -p "Walls_GRP";
	rename -uid "8CB9AA40-4E2E-6F5C-D7D0-F5AD055F6CEF";
	setAttr ".t" -type "double3" -2 0.45 -4 ;
createNode mesh -n "Wall_008Shape" -p "Wall_008";
	rename -uid "66008B9A-48ED-A13D-6021-0EB861034BA5";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_009" -p "Walls_GRP";
	rename -uid "982BCF9E-44DD-5617-2371-60BB4545EF47";
	setAttr ".t" -type "double3" -2 0.45 0 ;
createNode mesh -n "Wall_009Shape" -p "Wall_009";
	rename -uid "58B44186-4E44-E02B-F287-F6841B7E0091";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_010" -p "Walls_GRP";
	rename -uid "1FFD11A0-4C92-009F-08AD-EF97AE03B5B5";
	setAttr ".t" -type "double3" -3 0.45 1 ;
createNode mesh -n "Wall_010Shape" -p "Wall_010";
	rename -uid "91369877-447D-9F03-BCB2-08A6C9091480";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_011" -p "Walls_GRP";
	rename -uid "BEC73658-4765-100D-E17A-9F942D1B0B63";
	setAttr ".t" -type "double3" -3 0.45 3 ;
createNode mesh -n "Wall_011Shape" -p "Wall_011";
	rename -uid "3ECCC65D-49FF-C97F-0C5D-D69049C9EFDF";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_012" -p "Walls_GRP";
	rename -uid "ECF27D24-4406-D7E8-0DF1-42A9BA542198";
	setAttr ".t" -type "double3" -2 0.45 4 ;
createNode mesh -n "Wall_012Shape" -p "Wall_012";
	rename -uid "7EF5F2EF-4C04-504C-EB9E-61B86FC9BA2A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_013" -p "Walls_GRP";
	rename -uid "D086FFFF-47B8-D2BF-B2EB-849E8C79F75A";
	setAttr ".t" -type "double3" 0 0.45 -4 ;
createNode mesh -n "Wall_013Shape" -p "Wall_013";
	rename -uid "2219FF5E-4B28-4EC1-9835-41A267300A3E";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_014" -p "Walls_GRP";
	rename -uid "08690E2E-458E-46E2-ECA4-83B9D04A10E4";
	setAttr ".t" -type "double3" 0 0.45 -2 ;
createNode mesh -n "Wall_014Shape" -p "Wall_014";
	rename -uid "6518C9BE-44D0-B1DF-4411-F5A5DF072815";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_015" -p "Walls_GRP";
	rename -uid "24B45B3A-43CF-69E5-E853-5183ADB6DCE3";
	setAttr ".t" -type "double3" -1 0.45 -1 ;
createNode mesh -n "Wall_015Shape" -p "Wall_015";
	rename -uid "EAEEC5E1-4A46-D7AD-A915-DC8BADCA4C3B";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_016" -p "Walls_GRP";
	rename -uid "0B754B17-4D33-29B5-C3B9-548544002EBD";
	setAttr ".t" -type "double3" -1 0.45 1 ;
createNode mesh -n "Wall_016Shape" -p "Wall_016";
	rename -uid "33349114-4FDB-07F9-2622-DB9D019413D6";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_017" -p "Walls_GRP";
	rename -uid "40D1C69C-4AC3-87CA-B2F3-2FAE91BEF79E";
	setAttr ".t" -type "double3" 0 0.45 4 ;
createNode mesh -n "Wall_017Shape" -p "Wall_017";
	rename -uid "6C575545-4F05-4DF5-4AFE-419D7B06E4F4";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_018" -p "Walls_GRP";
	rename -uid "E7810478-43BF-0C45-CB13-179D7FA670B4";
	setAttr ".t" -type "double3" 2 0.45 -4 ;
createNode mesh -n "Wall_018Shape" -p "Wall_018";
	rename -uid "90A9E544-4AD5-E804-F41B-0EBD528FF5D7";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_019" -p "Walls_GRP";
	rename -uid "9AAA42EC-4DCC-7902-E699-D597B6A5FB11";
	setAttr ".t" -type "double3" 2 0.45 -2 ;
createNode mesh -n "Wall_019Shape" -p "Wall_019";
	rename -uid "73B58C4A-4078-E0BE-5C08-1C85B4705297";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_020" -p "Walls_GRP";
	rename -uid "3F7EB28E-42A1-2E95-6F5A-8BABF709B5E5";
	setAttr ".t" -type "double3" 2 0.45 0 ;
createNode mesh -n "Wall_020Shape" -p "Wall_020";
	rename -uid "3863CCCF-4A5A-0601-577C-07807CE8585D";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_021" -p "Walls_GRP";
	rename -uid "FA918DB6-4441-98A9-8DD8-D6895D950158";
	setAttr ".t" -type "double3" 1 0.45 1 ;
createNode mesh -n "Wall_021Shape" -p "Wall_021";
	rename -uid "FF814C79-4082-1870-ABD1-A5842DFB7E88";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_022" -p "Walls_GRP";
	rename -uid "9FAD8B55-4E1A-C4EC-70CF-E4A51341F48C";
	setAttr ".t" -type "double3" 2 0.45 2 ;
createNode mesh -n "Wall_022Shape" -p "Wall_022";
	rename -uid "5EA39235-46E9-9115-1E6E-2084F7767660";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_023" -p "Walls_GRP";
	rename -uid "2CB6B7A5-40BC-C1E9-AA5D-9AA1691A776A";
	setAttr ".t" -type "double3" 2 0.45 4 ;
createNode mesh -n "Wall_023Shape" -p "Wall_023";
	rename -uid "A88354E6-4205-B4CA-A5B1-ECAAB1FDA69F";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_024" -p "Walls_GRP";
	rename -uid "FBDB456B-4F20-060D-D11A-EB8D965099BA";
	setAttr ".t" -type "double3" 4 0.45 -4 ;
createNode mesh -n "Wall_024Shape" -p "Wall_024";
	rename -uid "769FFA78-4736-CC88-EA38-46A60448F570";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_025" -p "Walls_GRP";
	rename -uid "7E008E15-4BD8-D778-8018-A5A900AFA951";
	setAttr ".t" -type "double3" 4 0.45 0 ;
createNode mesh -n "Wall_025Shape" -p "Wall_025";
	rename -uid "6209B620-462C-0213-01B2-A2914EE7293A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_026" -p "Walls_GRP";
	rename -uid "DD4FCB0B-4FA6-1CC7-90AF-84A168639A43";
	setAttr ".t" -type "double3" 4 0.45 4 ;
createNode mesh -n "Wall_026Shape" -p "Wall_026";
	rename -uid "CA55717E-44F6-84E5-206D-36AB46C034CC";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -1 -0.44999999 0.15000001 1 -0.44999999 0.15000001
		 -1 0.44999999 0.15000001 1 0.44999999 0.15000001 -1 0.44999999 -0.15000001 1 0.44999999 -0.15000001
		 -1 -0.44999999 -0.15000001 1 -0.44999999 -0.15000001;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_027" -p "Walls_GRP";
	rename -uid "40CD80C6-4B9D-4CAA-F948-40B4602CC02A";
	setAttr ".t" -type "double3" 5 0.45 -3 ;
createNode mesh -n "Wall_027Shape" -p "Wall_027";
	rename -uid "911897BC-493F-7FE1-FE9D-F299DD5DB793";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_028" -p "Walls_GRP";
	rename -uid "46FBC365-4392-449B-DBD8-D9B0566EC3DA";
	setAttr ".t" -type "double3" 5 0.45 -1 ;
createNode mesh -n "Wall_028Shape" -p "Wall_028";
	rename -uid "3F6C5363-4211-92B5-87FF-37986CA3017A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_029" -p "Walls_GRP";
	rename -uid "C39DB979-4216-516F-AC0E-81A0E0D38C46";
	setAttr ".t" -type "double3" 5 0.45 1 ;
createNode mesh -n "Wall_029Shape" -p "Wall_029";
	rename -uid "6D21CC51-404C-3E07-9138-57A43C7134B6";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Wall_030" -p "Walls_GRP";
	rename -uid "EE3FDB71-446D-888E-BCEF-47926E5695AB";
	setAttr ".t" -type "double3" 5 0.45 3 ;
createNode mesh -n "Wall_030Shape" -p "Wall_030";
	rename -uid "BA95E199-4231-3F83-C449-3DBFFFA0F35B";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.15000001 -0.44999999 1 0.15000001 -0.44999999 1
		 -0.15000001 0.44999999 1 0.15000001 0.44999999 1 -0.15000001 0.44999999 -1 0.15000001 0.44999999 -1
		 -0.15000001 -0.44999999 -1 0.15000001 -0.44999999 -1;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillars_GRP" -p "Level1";
	rename -uid "06EF536E-446E-363D-0DEC-CDA36D5FD548";
createNode transform -n "Pillar_001" -p "Pillars_GRP";
	rename -uid "D997AC61-4EDC-D0DF-E218-AFA1ED9A96C7";
	setAttr ".t" -type "double3" -5 0.55 -4 ;
createNode mesh -n "Pillar_001Shape" -p "Pillar_001";
	rename -uid "E41327C5-4F8B-9437-942A-DDB1BB0F84D1";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_002" -p "Pillars_GRP";
	rename -uid "B639FA78-4A1D-8406-655C-9CA3A9B3FE51";
	setAttr ".t" -type "double3" -5 0.55 -2 ;
createNode mesh -n "Pillar_002Shape" -p "Pillar_002";
	rename -uid "98F0884B-4378-7F64-FA34-3FAC2EACE762";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_003" -p "Pillars_GRP";
	rename -uid "6958BAD5-4DF0-4CBD-E283-C0898D6108E7";
	setAttr ".t" -type "double3" -5 0.55 0 ;
createNode mesh -n "Pillar_003Shape" -p "Pillar_003";
	rename -uid "CA6D4282-4212-4FA5-9A3E-E8AF73C53F0A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_004" -p "Pillars_GRP";
	rename -uid "6585C652-4DBD-B7DE-A6E0-2F922453D342";
	setAttr ".t" -type "double3" -5 0.55 2 ;
createNode mesh -n "Pillar_004Shape" -p "Pillar_004";
	rename -uid "C5B745AA-44E3-039D-7D82-CDBF2C09CE05";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_005" -p "Pillars_GRP";
	rename -uid "D09B374D-468D-494A-D4D2-1BBD2690458C";
	setAttr ".t" -type "double3" -5 0.55 4 ;
createNode mesh -n "Pillar_005Shape" -p "Pillar_005";
	rename -uid "87611573-4A4F-17AE-0592-58B824535CE0";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_006" -p "Pillars_GRP";
	rename -uid "0BC93050-439D-390E-ED97-21986A0FAFA5";
	setAttr ".t" -type "double3" -3 0.55 -4 ;
createNode mesh -n "Pillar_006Shape" -p "Pillar_006";
	rename -uid "81DF542C-486D-B3CD-E4F3-35B72255FFAD";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_007" -p "Pillars_GRP";
	rename -uid "E3BC3D88-48D8-593E-A50C-D1ADB538DB9E";
	setAttr ".t" -type "double3" -3 0.55 -2 ;
createNode mesh -n "Pillar_007Shape" -p "Pillar_007";
	rename -uid "0BF9751D-4034-476E-169A-BEBA4DCD909E";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_008" -p "Pillars_GRP";
	rename -uid "DD9B628C-410B-DB28-6075-59BF693AE004";
	setAttr ".t" -type "double3" -3 0.55 0 ;
createNode mesh -n "Pillar_008Shape" -p "Pillar_008";
	rename -uid "4AE8E59A-44E1-2314-941F-1BA42AB3B831";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_009" -p "Pillars_GRP";
	rename -uid "9E79C565-40BF-8E58-E41D-BD89BFCEF9D7";
	setAttr ".t" -type "double3" -3 0.55 2 ;
createNode mesh -n "Pillar_009Shape" -p "Pillar_009";
	rename -uid "527C8892-4201-33AB-17E3-5CBF8AB08269";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_010" -p "Pillars_GRP";
	rename -uid "E30ACAE9-47B9-B7ED-2326-238236A0EC9D";
	setAttr ".t" -type "double3" -3 0.55 4 ;
createNode mesh -n "Pillar_010Shape" -p "Pillar_010";
	rename -uid "F0AA3704-4340-6977-65DD-39837FB9CBCE";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_011" -p "Pillars_GRP";
	rename -uid "4E59F511-4B80-93CA-C647-12A1513A7D1B";
	setAttr ".t" -type "double3" -1 0.55 -4 ;
createNode mesh -n "Pillar_011Shape" -p "Pillar_011";
	rename -uid "1E594400-476B-6CFE-35A5-A0AEDF7A1BA4";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_012" -p "Pillars_GRP";
	rename -uid "EB63C32B-4AB0-DACF-2E72-2A8C6FFB34FD";
	setAttr ".t" -type "double3" -1 0.55 -2 ;
createNode mesh -n "Pillar_012Shape" -p "Pillar_012";
	rename -uid "2D663592-4EBF-3AA0-A44F-2C9245500605";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_013" -p "Pillars_GRP";
	rename -uid "8418CD96-4392-48ED-F72D-D09F39A7863A";
	setAttr ".t" -type "double3" -1 0.55 0 ;
createNode mesh -n "Pillar_013Shape" -p "Pillar_013";
	rename -uid "E7AB0D1E-4261-6C63-859D-3DB140113F6B";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_014" -p "Pillars_GRP";
	rename -uid "ADCC2E75-44C9-3BFC-9339-49885CA35547";
	setAttr ".t" -type "double3" -1 0.55 2 ;
createNode mesh -n "Pillar_014Shape" -p "Pillar_014";
	rename -uid "A002C6E5-49BC-FBC9-D4CA-14A392F16A77";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_015" -p "Pillars_GRP";
	rename -uid "5471C372-4FBF-3EA9-386A-479B35359103";
	setAttr ".t" -type "double3" -1 0.55 4 ;
createNode mesh -n "Pillar_015Shape" -p "Pillar_015";
	rename -uid "0C28B47A-4D9E-7B21-6941-BC8C5A405F28";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_016" -p "Pillars_GRP";
	rename -uid "EB51C15C-49DD-222E-876E-2FBB7F56A400";
	setAttr ".t" -type "double3" 1 0.55 -4 ;
createNode mesh -n "Pillar_016Shape" -p "Pillar_016";
	rename -uid "34C70439-45B6-A070-BAB0-A19A8024A26A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_017" -p "Pillars_GRP";
	rename -uid "71CCE78A-4A59-5102-21E4-1B976FC13C5D";
	setAttr ".t" -type "double3" 1 0.55 -2 ;
createNode mesh -n "Pillar_017Shape" -p "Pillar_017";
	rename -uid "FC84A5AA-40A0-3E98-1516-97937A70AD27";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_018" -p "Pillars_GRP";
	rename -uid "B9CF7473-46A2-FB54-44AD-F7BF5316F4C6";
	setAttr ".t" -type "double3" 1 0.55 0 ;
createNode mesh -n "Pillar_018Shape" -p "Pillar_018";
	rename -uid "3F85EBB9-4F3D-42B4-FC98-FDBFDCC34B47";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_019" -p "Pillars_GRP";
	rename -uid "F0E304F7-411A-5337-8AC1-119FADB097DC";
	setAttr ".t" -type "double3" 1 0.55 2 ;
createNode mesh -n "Pillar_019Shape" -p "Pillar_019";
	rename -uid "82E5DD99-4AF6-C82A-CE81-D4BC585676E5";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_020" -p "Pillars_GRP";
	rename -uid "3CFCE8EE-4FF8-4315-537A-D9836B6E1EE1";
	setAttr ".t" -type "double3" 1 0.55 4 ;
createNode mesh -n "Pillar_020Shape" -p "Pillar_020";
	rename -uid "B79A82E5-4D33-FF19-83DE-E4B5978C3EA2";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_021" -p "Pillars_GRP";
	rename -uid "BCBE5C4B-47BF-6B71-DD28-06AA2D05700B";
	setAttr ".t" -type "double3" 3 0.55 -4 ;
createNode mesh -n "Pillar_021Shape" -p "Pillar_021";
	rename -uid "7880AEB4-4DE3-64F0-248C-C6822A3B2509";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_022" -p "Pillars_GRP";
	rename -uid "69F3C579-44D2-4A3B-695B-97ADF80BA456";
	setAttr ".t" -type "double3" 3 0.55 -2 ;
createNode mesh -n "Pillar_022Shape" -p "Pillar_022";
	rename -uid "6F3DF4B5-4633-1EF6-9C97-A8B1D0BB7A3C";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_023" -p "Pillars_GRP";
	rename -uid "1230BFED-47A8-F454-ED48-6694388C100C";
	setAttr ".t" -type "double3" 3 0.55 0 ;
createNode mesh -n "Pillar_023Shape" -p "Pillar_023";
	rename -uid "C4F03B5C-4EBE-9AF2-F8CD-B1A3A7C81C59";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_024" -p "Pillars_GRP";
	rename -uid "71669A17-40E3-C5AB-D4D4-459598B4BCB3";
	setAttr ".t" -type "double3" 3 0.55 2 ;
createNode mesh -n "Pillar_024Shape" -p "Pillar_024";
	rename -uid "D0AD56C0-4092-56B8-0820-93BA524D032F";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_025" -p "Pillars_GRP";
	rename -uid "3282BEB6-4196-6B16-5189-19A3C853B461";
	setAttr ".t" -type "double3" 3 0.55 4 ;
createNode mesh -n "Pillar_025Shape" -p "Pillar_025";
	rename -uid "79577ADD-4928-3EEC-FC0B-7A99370CA9B8";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_026" -p "Pillars_GRP";
	rename -uid "3751793F-437F-8FC9-B642-45913BFF75A0";
	setAttr ".t" -type "double3" 5 0.55 -4 ;
createNode mesh -n "Pillar_026Shape" -p "Pillar_026";
	rename -uid "A0AB0E53-4E83-A272-D996-F1B5BFCE84C0";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_027" -p "Pillars_GRP";
	rename -uid "85558790-4019-EE9F-287C-0B967B954585";
	setAttr ".t" -type "double3" 5 0.55 -2 ;
createNode mesh -n "Pillar_027Shape" -p "Pillar_027";
	rename -uid "2F403408-42D9-8924-5801-6D870A870632";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_028" -p "Pillars_GRP";
	rename -uid "D56EACFD-4F5F-B699-67FB-57BBF55CF3A3";
	setAttr ".t" -type "double3" 5 0.55 0 ;
createNode mesh -n "Pillar_028Shape" -p "Pillar_028";
	rename -uid "DCD23B7E-4CBE-80EA-906E-989DF68B70FF";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_029" -p "Pillars_GRP";
	rename -uid "3F49376B-4394-6940-6F57-CD818B6583EA";
	setAttr ".t" -type "double3" 5 0.55 2 ;
createNode mesh -n "Pillar_029Shape" -p "Pillar_029";
	rename -uid "9877BCC6-44AD-543C-57AA-0C9C8A372A91";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Pillar_030" -p "Pillars_GRP";
	rename -uid "9C9A6605-43C6-DEF5-A411-A79B6EE84F02";
	setAttr ".t" -type "double3" 5 0.55 4 ;
createNode mesh -n "Pillar_030Shape" -p "Pillar_030";
	rename -uid "112A0D17-4B57-32B2-5A9A-BF8C33B25D0A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.35083127 0.98437655
		 0.33000001 0.98437655 0.33000001 0.76562345 0.35083127 0.76562345 0.35083124 0.0068176081
		 0.35083124 -9.3132257e-10 0.64250195 4.6566129e-09 0.64250195 0.0068176119 0.3093769
		 0.0068176119 0.35083124 0.0068176081 0.35083127 0.24318251 0.30937707 0.2431825 0.66333336
		 0.98437655 0.64250213 0.98437655 0.64250213 0.76562345 0.66333336 0.76562345 0.64250195
		 0.0068176119 0.6843729 0.0068176081 0.68437296 0.24318251 0.64250207 0.2431825 0.33000001
		 0.26562345 0.35083127 0.26562348 0.35083127 0.48437658 0.33000001 0.48437658 0.35083127
		 0.26562348 0.35083127 0.24318251 0.64250207 0.2431825 0.64250213 0.26562345 0.64250213
		 0.26562345 0.66333336 0.26562345 0.66333336 0.48437658 0.64250213 0.48437655 0.33000001
		 0.50681758 0.35083124 0.50681758 0.35083127 0.74318248 0.33000004 0.74318248 0.35083124
		 0.50681758 0.35083127 0.48437658 0.64250213 0.48437655 0.64250195 0.50681764 0.64250195
		 0.50681764 0.66333336 0.50681752 0.66333342 0.74318248 0.64250207 0.74318248 0.35083127
		 0.76562345 0.35083127 0.74318248 0.64250207 0.74318248 0.64250213 0.76562345 0.35083124
		 0.0068176081 0.64250195 0.0068176119 0.64250207 0.2431825 0.35083127 0.24318251 0.35083127
		 0.26562348 0.64250213 0.26562345 0.64250213 0.48437655 0.35083127 0.48437658 0.35083124
		 0.50681758 0.64250195 0.50681764 0.64250207 0.74318248 0.35083127 0.74318248 0.35083127
		 0.76562345 0.64250213 0.76562345 0.64250213 0.98437655 0.35083127 0.98437655 0.6843729
		 0.0068176081 0.97896028 0.0068176119 0.97896045 0.2431825 0.68437296 0.24318251 0.020622917
		 0.0068176081 0.3093769 0.0068176119 0.30937707 0.2431825 0.020622954 0.24318251 0.35083124
		 -9.3132257e-10 0.35083124 0.0068176081 0.3093769 0.0068176119 0.6843729 0.0068176081
		 0.64250195 0.0068176119 0.64250195 4.6566129e-09 0.30937707 0.2431825 0.35083127
		 0.24318251 0.35083127 0.26562348 0.64250213 0.26562345 0.64250207 0.2431825 0.68437296
		 0.24318251 0.33000001 0.48437658 0.35083127 0.48437658 0.35083124 0.50681758 0.64250195
		 0.50681764 0.64250213 0.48437655 0.66333336 0.48437658 0.33000004 0.74318248 0.35083127
		 0.74318248 0.35083127 0.76562345 0.64250213 0.76562345 0.64250207 0.74318248 0.66333342
		 0.74318248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.21000299 -0.55000001 0.21000299 -0.21000299 -0.52000302 0.23999999
		 -0.23999999 -0.52000302 0.21000299 0.23999999 -0.52000302 0.21000299 0.21000299 -0.52000302 0.23999999
		 0.21000299 -0.55000001 0.21000299 -0.23999999 0.52000302 0.21000299 -0.21000299 0.52000302 0.23999999
		 -0.21000299 0.55000001 0.21000299 0.21000299 0.55000001 0.21000299 0.21000299 0.52000302 0.23999999
		 0.23999999 0.52000302 0.21000299 -0.23999999 0.52000302 -0.21000299 -0.21000299 0.55000001 -0.21000299
		 -0.21000299 0.52000302 -0.23999999 0.21000299 0.52000302 -0.23999999 0.21000299 0.55000001 -0.21000299
		 0.23999999 0.52000302 -0.21000299 -0.23999999 -0.52000302 -0.21000299 -0.21000299 -0.52000302 -0.23999999
		 -0.21000299 -0.55000001 -0.21000299 0.21000299 -0.55000001 -0.21000299 0.21000299 -0.52000302 -0.23999999
		 0.23999999 -0.52000302 -0.21000299;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Obstacles_GRP" -p "Level1";
	rename -uid "3F0BC375-4B99-2535-A1C2-8E80CD318AA2";
createNode transform -n "Spinner_01" -p "Obstacles_GRP";
	rename -uid "10B8BF8D-4D3A-24A4-4351-388B4081174E";
	setAttr ".t" -type "double3" 4 0 -1 ;
	setAttr ".r" -type "double3" 0 45 0 ;
createNode transform -n "Spinner_01_Bar" -p "Spinner_01";
	rename -uid "1ADD7438-4FFB-5ED8-7F4D-8EABF59DB41B";
	setAttr ".t" -type "double3" 0 0.35000000000000003 0 ;
createNode mesh -n "Spinner_01_BarShape" -p "Spinner_01_Bar";
	rename -uid "0BDD7788-4495-A2D9-7ECA-128A4D9388AD";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.33640963 0.96591252
		 0.33000001 0.96591252 0.33000001 0.78408748 0.33640963 0.78408748 0.33640963 0.026783023
		 0.33640963 3.259629e-09 0.65692371 -1.8626451e-09 0.65692371 0.026783034 0.28500447
		 0.026783044 0.33640963 0.026783023 0.33640963 0.22321697 0.28500453 0.22321697 0.66333342
		 0.96591252 0.65692377 0.96591252 0.65692371 0.78408748 0.66333336 0.78408748 0.65692371
		 0.026783034 0.70923781 0.026783038 0.70923787 0.22321697 0.65692377 0.22321697 0.33000001
		 0.28408748 0.33640963 0.28408751 0.33640963 0.46591252 0.33000001 0.46591252 0.33640963
		 0.28408751 0.33640963 0.22321697 0.65692377 0.22321697 0.65692371 0.28408748 0.65692371
		 0.28408748 0.66333336 0.28408748 0.66333342 0.46591252 0.65692377 0.46591249 0.33000001
		 0.52678299 0.33640963 0.52678305 0.33640963 0.72321695 0.33000001 0.72321695 0.33640963
		 0.52678305 0.33640963 0.46591252 0.65692377 0.46591249 0.65692371 0.52678305 0.65692371
		 0.52678305 0.66333336 0.52678305 0.66333336 0.72321695 0.65692377 0.72321689 0.33640963
		 0.78408748 0.33640963 0.72321695 0.65692377 0.72321689 0.65692371 0.78408748 0.33640963
		 0.026783023 0.65692371 0.026783034 0.65692377 0.22321697 0.33640963 0.22321697 0.33640963
		 0.28408751 0.65692371 0.28408748 0.65692377 0.46591249 0.33640963 0.46591252 0.33640963
		 0.52678305 0.65692371 0.52678305 0.65692377 0.72321689 0.33640963 0.72321695 0.33640963
		 0.78408748 0.65692371 0.78408748 0.65692377 0.96591252 0.33640963 0.96591252 0.70923781
		 0.026783038 0.95409542 0.026783044 0.95409554 0.22321697 0.70923787 0.22321697 0.04499549
		 0.026783038 0.28500447 0.026783044 0.28500453 0.22321697 0.044995494 0.22321697 0.33640963
		 3.259629e-09 0.33640963 0.026783023 0.28500447 0.026783044 0.70923781 0.026783038
		 0.65692371 0.026783034 0.65692371 -1.8626451e-09 0.28500453 0.22321697 0.33640963
		 0.22321697 0.33640963 0.28408751 0.65692371 0.28408748 0.65692377 0.22321697 0.70923787
		 0.22321697 0.33000001 0.46591252 0.33640963 0.46591252 0.33640963 0.52678305 0.65692371
		 0.52678305 0.65692377 0.46591249 0.66333342 0.46591252 0.33000001 0.72321695 0.33640963
		 0.72321695 0.33640963 0.78408748 0.65692371 0.78408748 0.65692377 0.72321689 0.66333336
		 0.72321695;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.75000298 -0.14 0.080003001 -0.75000298 -0.110003 0.11
		 -0.77999997 -0.110003 0.080003001 0.77999997 -0.110003 0.080003001 0.75000298 -0.110003 0.11
		 0.75000298 -0.14 0.080003001 -0.77999997 0.110003 0.080003001 -0.75000298 0.110003 0.11
		 -0.75000298 0.14 0.080003001 0.75000298 0.14 0.080003001 0.75000298 0.110003 0.11
		 0.77999997 0.110003 0.080003001 -0.77999997 0.110003 -0.080003001 -0.75000298 0.14 -0.080003001
		 -0.75000298 0.110003 -0.11 0.75000298 0.110003 -0.11 0.75000298 0.14 -0.080003001
		 0.77999997 0.110003 -0.080003001 -0.77999997 -0.110003 -0.080003001 -0.75000298 -0.110003 -0.11
		 -0.75000298 -0.14 -0.080003001 0.75000298 -0.14 -0.080003001 0.75000298 -0.110003 -0.11
		 0.77999997 -0.110003 -0.080003001;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Spinner_01_Hub" -p "Spinner_01";
	rename -uid "246D9DC3-433F-7D03-9EB7-39A611F491DE";
	setAttr ".t" -type "double3" 0 0.3 0 ;
createNode mesh -n "Spinner_01_HubShape" -p "Spinner_01_Hub";
	rename -uid "AFA6781D-431A-03C0-AF88-DDBBD7CBAD82";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 10 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[16]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottomRing";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "e[0:15]";
	setAttr ".gtag[2].gtagnm" -type "string" "cylBottomCap";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "vtx[0:15]";
	setAttr ".gtag[3].gtagnm" -type "string" "cylBottomRing";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "vtx[0:15]";
	setAttr ".gtag[4].gtagnm" -type "string" "cylSides";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "vtx[0:31]";
	setAttr ".gtag[5].gtagnm" -type "string" "cylTopCap";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "vtx[16:31]";
	setAttr ".gtag[6].gtagnm" -type "string" "cylTopRing";
	setAttr ".gtag[6].gtagcmp" -type "componentList" 1 "vtx[16:31]";
	setAttr ".gtag[7].gtagnm" -type "string" "sides";
	setAttr ".gtag[7].gtagcmp" -type "componentList" 1 "f[0:15]";
	setAttr ".gtag[8].gtagnm" -type "string" "top";
	setAttr ".gtag[8].gtagcmp" -type "componentList" 1 "f[17]";
	setAttr ".gtag[9].gtagnm" -type "string" "topRing";
	setAttr ".gtag[9].gtagcmp" -type "componentList" 1 "e[16:31]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 66 ".uvst[0].uvsp[0:65]" -type "float2" 0.9638195 0.077164635
		 0.85543323 0.036611706 0.69322163 0.0095150918 0.50187993 0 0.31053817 0.0095150471
		 0.14832646 0.036611617 0.03994 0.077164531 0.0018796921 0.12499996 0.03993988 0.17283538
		 0.14832622 0.21338832 0.31053787 0.24048492 0.50187963 0.25 0.69322133 0.24048495
		 0.85543299 0.21338835 0.9638195 0.17283544 1.0018796921 0.125 0 0.25 0.0625 0.25
		 0.125 0.25 0.1875 0.25 0.25 0.25 0.3125 0.25 0.375 0.25 0.4375 0.25 0.5 0.25 0.5625
		 0.25 0.625 0.25 0.6875 0.25 0.75 0.25 0.8125 0.25 0.875 0.25 0.9375 0.25 1 0.25 0
		 0.75 0.0625 0.75 0.125 0.75 0.1875 0.75 0.25 0.75 0.3125 0.75 0.375 0.75 0.4375 0.75
		 0.5 0.75 0.5625 0.75 0.625 0.75 0.6875 0.75 0.75 0.75 0.8125 0.75 0.875 0.75 0.9375
		 0.75 1 0.75 0.9638195 0.82716465 0.85543323 0.78661168 0.69322163 0.75951511 0.50187993
		 0.75 0.31053817 0.75951505 0.14832646 0.78661162 0.03994 0.82716453 0.0018796921
		 0.87499994 0.03993988 0.92283535 0.14832622 0.96338832 0.31053787 0.99048495 0.50187963
		 1 0.69322133 0.99048495 0.85543299 0.96338832 0.9638195 0.92283547 1.0018796921 0.875;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".vt[0:31]"  0.12934317 -0.30000001 -0.053575605 0.098995 -0.30000001 -0.098994881
		 0.053575743 -0.30000001 -0.12934309 7.0929531e-08 -0.30000001 -0.13999999 -0.053575616 -0.30000001 -0.12934315
		 -0.098994903 -0.30000001 -0.098994993 -0.12934311 -0.30000001 -0.053575732 -0.14 -0.30000001 -5.00679e-08
		 -0.12934315 -0.30000001 0.053575639 -0.09899497 -0.30000001 0.098994926 -0.053575706 -0.30000001 0.12934312
		 -2.0861625e-08 -0.30000001 0.14 0.053575665 -0.30000001 0.12934314 0.098994941 -0.30000001 0.098994963
		 0.12934312 -0.30000001 0.053575683 0.14 -0.30000001 0 0.12934317 0.30000001 -0.053575605
		 0.098995 0.30000001 -0.098994881 0.053575743 0.30000001 -0.12934309 7.0929531e-08 0.30000001 -0.13999999
		 -0.053575616 0.30000001 -0.12934315 -0.098994903 0.30000001 -0.098994993 -0.12934311 0.30000001 -0.053575732
		 -0.14 0.30000001 -5.00679e-08 -0.12934315 0.30000001 0.053575639 -0.09899497 0.30000001 0.098994926
		 -0.053575706 0.30000001 0.12934312 -2.0861625e-08 0.30000001 0.14 0.053575665 0.30000001 0.12934314
		 0.098994941 0.30000001 0.098994963 0.12934312 0.30000001 0.053575683 0.14 0.30000001 0;
	setAttr -s 48 ".ed[0:47]"  0 1 0 1 2 0 2 3 0 3 4 0 4 5 0 5 6 0 6 7 0
		 7 8 0 8 9 0 9 10 0 10 11 0 11 12 0 12 13 0 13 14 0 14 15 0 15 0 0 16 17 0 17 18 0
		 18 19 0 19 20 0 20 21 0 21 22 0 22 23 0 23 24 0 24 25 0 25 26 0 26 27 0 27 28 0 28 29 0
		 29 30 0 30 31 0 31 16 0 0 16 1 1 17 1 2 18 1 3 19 1 4 20 1 5 21 1 6 22 1 7 23 1 8 24 1
		 9 25 1 10 26 1 11 27 1 12 28 1 13 29 1 14 30 1 15 31 1;
	setAttr -s 18 -ch 96 ".fc[0:17]" -type "polyFaces" 
		f 4 0 33 -17 -33
		mu 0 4 16 17 34 33
		f 4 1 34 -18 -34
		mu 0 4 17 18 35 34
		f 4 2 35 -19 -35
		mu 0 4 18 19 36 35
		f 4 3 36 -20 -36
		mu 0 4 19 20 37 36
		f 4 4 37 -21 -37
		mu 0 4 20 21 38 37
		f 4 5 38 -22 -38
		mu 0 4 21 22 39 38
		f 4 6 39 -23 -39
		mu 0 4 22 23 40 39
		f 4 7 40 -24 -40
		mu 0 4 23 24 41 40
		f 4 8 41 -25 -41
		mu 0 4 24 25 42 41
		f 4 9 42 -26 -42
		mu 0 4 25 26 43 42
		f 4 10 43 -27 -43
		mu 0 4 26 27 44 43
		f 4 11 44 -28 -44
		mu 0 4 27 28 45 44
		f 4 12 45 -29 -45
		mu 0 4 28 29 46 45
		f 4 13 46 -30 -46
		mu 0 4 29 30 47 46
		f 4 14 47 -31 -47
		mu 0 4 30 31 48 47
		f 4 15 32 -32 -48
		mu 0 4 31 32 49 48
		f 16 -16 -15 -14 -13 -12 -11 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
		mu 0 16 0 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
		f 16 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
		mu 0 16 64 63 62 61 60 59 58 57 56 55 54 53 52 51 50 65;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Gate_01" -p "Obstacles_GRP";
	rename -uid "FF8C1815-45C3-F250-B38D-709F52D9EEFD";
	setAttr ".t" -type "double3" 1 0.45 -1 ;
createNode mesh -n "Gate_01Shape" -p "Gate_01";
	rename -uid "082B5054-4BF4-450E-6A48-B491298B4E6D";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.059999999 -0.059999999 0.75999999 0.059999999 -0.059999999 0.75999999
		 -0.059999999 0.059999999 0.75999999 0.059999999 0.059999999 0.75999999 -0.059999999 0.059999999 -0.75999999
		 0.059999999 0.059999999 -0.75999999 -0.059999999 -0.059999999 -0.75999999 0.059999999 -0.059999999 -0.75999999;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Floor" -p "Level1";
	rename -uid "E0B4FC12-4E2F-9F01-F3FD-70A041FC8C10";
	setAttr ".t" -type "double3" 0 -0.15 0 ;
createNode mesh -n "FloorShape" -p "Floor";
	rename -uid "F303C0F7-4707-701A-1898-D799C2C26A75";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.33202001 0.99821448
		 0.33000001 0.99821448 0.33000001 0.75178552 0.33202001 0.75178552 0.33202001 0.066659987
		 0.33202001 1.4668331e-08 0.66131335 7.3341653e-09 0.66131335 0.066659987 0.3276431
		 0.066659987 0.33202001 0.066659987 0.33202001 0.18334 0.3276431 0.18334 0.66333336
		 0.99821448 0.66131335 0.99821448 0.66131335 0.75178552 0.66333336 0.75178552 0.66131335
		 0.066659987 0.66573787 0.06665998 0.66573787 0.18334 0.66131335 0.18334 0.33000001
		 0.25178552 0.33202001 0.25178552 0.33202001 0.49821448 0.33000001 0.49821448 0.33202001
		 0.25178552 0.33202001 0.18334 0.66131335 0.18334 0.66131335 0.25178552 0.66131335
		 0.25178552 0.66333336 0.25178552 0.66333336 0.49821448 0.66131335 0.49821448 0.33000001
		 0.56665999 0.33202001 0.56665999 0.33202001 0.68333995 0.33000001 0.68333995 0.33202001
		 0.56665999 0.33202001 0.49821448 0.66131335 0.49821448 0.66131335 0.56665999 0.66131335
		 0.56665999 0.66333336 0.56665999 0.66333336 0.68333995 0.66131335 0.68334001 0.33202001
		 0.75178552 0.33202001 0.68333995 0.66131335 0.68334001 0.66131335 0.75178552 0.33202001
		 0.066659987 0.66131335 0.066659987 0.66131335 0.18334 0.33202001 0.18334 0.33202001
		 0.25178552 0.66131335 0.25178552 0.66131335 0.49821448 0.33202001 0.49821448 0.33202001
		 0.56665999 0.66131335 0.56665999 0.66131335 0.68334001 0.33202001 0.68333995 0.33202001
		 0.75178552 0.66131335 0.75178552 0.66131335 0.99821448 0.33202001 0.99821448 0.66573787
		 0.06665998 0.99759549 0.066659987 0.99759549 0.18334 0.66573787 0.18334 0.0023569092
		 0.06665998 0.3276431 0.066659987 0.3276431 0.18334 0.002356909 0.18334 0.33202001
		 1.4668331e-08 0.33202001 0.066659987 0.3276431 0.066659987 0.66573787 0.06665998
		 0.66131335 0.066659987 0.66131335 7.3341653e-09 0.3276431 0.18334 0.33202001 0.18334
		 0.33202001 0.25178552 0.66131335 0.25178552 0.66131335 0.18334 0.66573787 0.18334
		 0.33000001 0.49821448 0.33202001 0.49821448 0.33202001 0.56665999 0.66131335 0.56665999
		 0.66131335 0.49821448 0.66333336 0.49821448 0.33000001 0.68333995 0.33202001 0.68333995
		 0.33202001 0.75178552 0.66131335 0.75178552 0.66131335 0.68334001 0.66333336 0.68333995;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -6.52000809 -0.15000001 5.52000809 -6.52000809 -0.070008002 5.5999999
		 -6.5999999 -0.070008002 5.52000809 6.5999999 -0.070008002 5.52000809 6.52000809 -0.070008002 5.5999999
		 6.52000809 -0.15000001 5.52000809 -6.5999999 0.070008002 5.52000809 -6.52000809 0.070008002 5.5999999
		 -6.52000809 0.15000001 5.52000809 6.52000809 0.15000001 5.52000809 6.52000809 0.070008002 5.5999999
		 6.5999999 0.070008002 5.52000809 -6.5999999 0.070008002 -5.52000809 -6.52000809 0.15000001 -5.52000809
		 -6.52000809 0.070008002 -5.5999999 6.52000809 0.070008002 -5.5999999 6.52000809 0.15000001 -5.52000809
		 6.5999999 0.070008002 -5.52000809 -6.5999999 -0.070008002 -5.52000809 -6.52000809 -0.070008002 -5.5999999
		 -6.52000809 -0.15000001 -5.52000809 6.52000809 -0.15000001 -5.52000809 6.52000809 -0.070008002 -5.5999999
		 6.5999999 -0.070008002 -5.52000809;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "StartPad" -p "Level1";
	rename -uid "1362645E-4117-0A1B-B72A-82AC20917401";
	setAttr ".t" -type "double3" 4 0.01 3 ;
createNode mesh -n "StartPadShape" -p "StartPad";
	rename -uid "5599D290-4F5F-8F39-D452-55867AEE9C8E";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".vt[0:7]"  -0.69999999 -0.0099999998 0.69999999 0.69999999 -0.0099999998 0.69999999
		 -0.69999999 0.0099999998 0.69999999 0.69999999 0.0099999998 0.69999999 -0.69999999 0.0099999998 -0.69999999
		 0.69999999 0.0099999998 -0.69999999 -0.69999999 -0.0099999998 -0.69999999 0.69999999 -0.0099999998 -0.69999999;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Ball" -p "Level1";
	rename -uid "CF58B64B-432B-7521-381F-98BA0612F134";
	setAttr ".t" -type "double3" 4 0.37 3 ;
createNode mesh -n "BallShape" -p "Ball";
	rename -uid "398ABD5E-4D45-BB1C-E665-D29DFCB8489F";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 559 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0 0.0625 0.03125 0.0625 0.0625
		 0.0625 0.09375 0.0625 0.125 0.0625 0.15625 0.0625 0.1875 0.0625 0.21875 0.0625 0.25
		 0.0625 0.28125 0.0625 0.3125 0.0625 0.34375 0.0625 0.375 0.0625 0.40625 0.0625 0.4375
		 0.0625 0.46875 0.0625 0.5 0.0625 0.53125 0.0625 0.5625 0.0625 0.59375 0.0625 0.625
		 0.0625 0.65625 0.0625 0.6875 0.0625 0.71875 0.0625 0.75 0.0625 0.78125 0.0625 0.8125
		 0.0625 0.84375 0.0625 0.875 0.0625 0.90625 0.0625 0.9375 0.0625 0.96875 0.0625 1
		 0.0625 0 0.125 0.03125 0.125 0.0625 0.125 0.09375 0.125 0.125 0.125 0.15625 0.125
		 0.1875 0.125 0.21875 0.125 0.25 0.125 0.28125 0.125 0.3125 0.125 0.34375 0.125 0.375
		 0.125 0.40625 0.125 0.4375 0.125 0.46875 0.125 0.5 0.125 0.53125 0.125 0.5625 0.125
		 0.59375 0.125 0.625 0.125 0.65625 0.125 0.6875 0.125 0.71875 0.125 0.75 0.125 0.78125
		 0.125 0.8125 0.125 0.84375 0.125 0.875 0.125 0.90625 0.125 0.9375 0.125 0.96875 0.125
		 1 0.125 0 0.1875 0.03125 0.1875 0.0625 0.1875 0.09375 0.1875 0.125 0.1875 0.15625
		 0.1875 0.1875 0.1875 0.21875 0.1875 0.25 0.1875 0.28125 0.1875 0.3125 0.1875 0.34375
		 0.1875 0.375 0.1875 0.40625 0.1875 0.4375 0.1875 0.46875 0.1875 0.5 0.1875 0.53125
		 0.1875 0.5625 0.1875 0.59375 0.1875 0.625 0.1875 0.65625 0.1875 0.6875 0.1875 0.71875
		 0.1875 0.75 0.1875 0.78125 0.1875 0.8125 0.1875 0.84375 0.1875 0.875 0.1875 0.90625
		 0.1875 0.9375 0.1875 0.96875 0.1875 1 0.1875 0 0.25 0.03125 0.25 0.0625 0.25 0.09375
		 0.25 0.125 0.25 0.15625 0.25 0.1875 0.25 0.21875 0.25 0.25 0.25 0.28125 0.25 0.3125
		 0.25 0.34375 0.25 0.375 0.25 0.40625 0.25 0.4375 0.25 0.46875 0.25 0.5 0.25 0.53125
		 0.25 0.5625 0.25 0.59375 0.25 0.625 0.25 0.65625 0.25 0.6875 0.25 0.71875 0.25 0.75
		 0.25 0.78125 0.25 0.8125 0.25 0.84375 0.25 0.875 0.25 0.90625 0.25 0.9375 0.25 0.96875
		 0.25 1 0.25 0 0.3125 0.03125 0.3125 0.0625 0.3125 0.09375 0.3125 0.125 0.3125 0.15625
		 0.3125 0.1875 0.3125 0.21875 0.3125 0.25 0.3125 0.28125 0.3125 0.3125 0.3125 0.34375
		 0.3125 0.375 0.3125 0.40625 0.3125 0.4375 0.3125 0.46875 0.3125 0.5 0.3125 0.53125
		 0.3125 0.5625 0.3125 0.59375 0.3125 0.625 0.3125 0.65625 0.3125 0.6875 0.3125 0.71875
		 0.3125 0.75 0.3125 0.78125 0.3125 0.8125 0.3125 0.84375 0.3125 0.875 0.3125 0.90625
		 0.3125 0.9375 0.3125 0.96875 0.3125 1 0.3125 0 0.375 0.03125 0.375 0.0625 0.375 0.09375
		 0.375 0.125 0.375 0.15625 0.375 0.1875 0.375 0.21875 0.375 0.25 0.375 0.28125 0.375
		 0.3125 0.375 0.34375 0.375 0.375 0.375 0.40625 0.375 0.4375 0.375 0.46875 0.375 0.5
		 0.375 0.53125 0.375 0.5625 0.375 0.59375 0.375 0.625 0.375 0.65625 0.375 0.6875 0.375
		 0.71875 0.375 0.75 0.375 0.78125 0.375 0.8125 0.375 0.84375 0.375 0.875 0.375 0.90625
		 0.375 0.9375 0.375 0.96875 0.375 1 0.375 0 0.4375 0.03125 0.4375 0.0625 0.4375 0.09375
		 0.4375 0.125 0.4375 0.15625 0.4375 0.1875 0.4375 0.21875 0.4375 0.25 0.4375 0.28125
		 0.4375 0.3125 0.4375 0.34375 0.4375 0.375 0.4375 0.40625 0.4375 0.4375 0.4375 0.46875
		 0.4375 0.5 0.4375 0.53125 0.4375 0.5625 0.4375 0.59375 0.4375 0.625 0.4375 0.65625
		 0.4375 0.6875 0.4375 0.71875 0.4375 0.75 0.4375 0.78125 0.4375 0.8125 0.4375 0.84375
		 0.4375 0.875 0.4375 0.90625 0.4375 0.9375 0.4375 0.96875 0.4375 1 0.4375 0 0.5 0.03125
		 0.5 0.0625 0.5 0.09375 0.5 0.125 0.5 0.15625 0.5 0.1875 0.5 0.21875 0.5 0.25 0.5
		 0.28125 0.5 0.3125 0.5 0.34375 0.5 0.375 0.5 0.40625 0.5 0.4375 0.5 0.46875 0.5 0.5
		 0.5 0.53125 0.5 0.5625 0.5;
	setAttr ".uvst[0].uvsp[250:499]" 0.59375 0.5 0.625 0.5 0.65625 0.5 0.6875 0.5
		 0.71875 0.5 0.75 0.5 0.78125 0.5 0.8125 0.5 0.84375 0.5 0.875 0.5 0.90625 0.5 0.9375
		 0.5 0.96875 0.5 1 0.5 0 0.5625 0.03125 0.5625 0.0625 0.5625 0.09375 0.5625 0.125
		 0.5625 0.15625 0.5625 0.1875 0.5625 0.21875 0.5625 0.25 0.5625 0.28125 0.5625 0.3125
		 0.5625 0.34375 0.5625 0.375 0.5625 0.40625 0.5625 0.4375 0.5625 0.46875 0.5625 0.5
		 0.5625 0.53125 0.5625 0.5625 0.5625 0.59375 0.5625 0.625 0.5625 0.65625 0.5625 0.6875
		 0.5625 0.71875 0.5625 0.75 0.5625 0.78125 0.5625 0.8125 0.5625 0.84375 0.5625 0.875
		 0.5625 0.90625 0.5625 0.9375 0.5625 0.96875 0.5625 1 0.5625 0 0.625 0.03125 0.625
		 0.0625 0.625 0.09375 0.625 0.125 0.625 0.15625 0.625 0.1875 0.625 0.21875 0.625 0.25
		 0.625 0.28125 0.625 0.3125 0.625 0.34375 0.625 0.375 0.625 0.40625 0.625 0.4375 0.625
		 0.46875 0.625 0.5 0.625 0.53125 0.625 0.5625 0.625 0.59375 0.625 0.625 0.625 0.65625
		 0.625 0.6875 0.625 0.71875 0.625 0.75 0.625 0.78125 0.625 0.8125 0.625 0.84375 0.625
		 0.875 0.625 0.90625 0.625 0.9375 0.625 0.96875 0.625 1 0.625 0 0.6875 0.03125 0.6875
		 0.0625 0.6875 0.09375 0.6875 0.125 0.6875 0.15625 0.6875 0.1875 0.6875 0.21875 0.6875
		 0.25 0.6875 0.28125 0.6875 0.3125 0.6875 0.34375 0.6875 0.375 0.6875 0.40625 0.6875
		 0.4375 0.6875 0.46875 0.6875 0.5 0.6875 0.53125 0.6875 0.5625 0.6875 0.59375 0.6875
		 0.625 0.6875 0.65625 0.6875 0.6875 0.6875 0.71875 0.6875 0.75 0.6875 0.78125 0.6875
		 0.8125 0.6875 0.84375 0.6875 0.875 0.6875 0.90625 0.6875 0.9375 0.6875 0.96875 0.6875
		 1 0.6875 0 0.75 0.03125 0.75 0.0625 0.75 0.09375 0.75 0.125 0.75 0.15625 0.75 0.1875
		 0.75 0.21875 0.75 0.25 0.75 0.28125 0.75 0.3125 0.75 0.34375 0.75 0.375 0.75 0.40625
		 0.75 0.4375 0.75 0.46875 0.75 0.5 0.75 0.53125 0.75 0.5625 0.75 0.59375 0.75 0.625
		 0.75 0.65625 0.75 0.6875 0.75 0.71875 0.75 0.75 0.75 0.78125 0.75 0.8125 0.75 0.84375
		 0.75 0.875 0.75 0.90625 0.75 0.9375 0.75 0.96875 0.75 1 0.75 0 0.8125 0.03125 0.8125
		 0.0625 0.8125 0.09375 0.8125 0.125 0.8125 0.15625 0.8125 0.1875 0.8125 0.21875 0.8125
		 0.25 0.8125 0.28125 0.8125 0.3125 0.8125 0.34375 0.8125 0.375 0.8125 0.40625 0.8125
		 0.4375 0.8125 0.46875 0.8125 0.5 0.8125 0.53125 0.8125 0.5625 0.8125 0.59375 0.8125
		 0.625 0.8125 0.65625 0.8125 0.6875 0.8125 0.71875 0.8125 0.75 0.8125 0.78125 0.8125
		 0.8125 0.8125 0.84375 0.8125 0.875 0.8125 0.90625 0.8125 0.9375 0.8125 0.96875 0.8125
		 1 0.8125 0 0.875 0.03125 0.875 0.0625 0.875 0.09375 0.875 0.125 0.875 0.15625 0.875
		 0.1875 0.875 0.21875 0.875 0.25 0.875 0.28125 0.875 0.3125 0.875 0.34375 0.875 0.375
		 0.875 0.40625 0.875 0.4375 0.875 0.46875 0.875 0.5 0.875 0.53125 0.875 0.5625 0.875
		 0.59375 0.875 0.625 0.875 0.65625 0.875 0.6875 0.875 0.71875 0.875 0.75 0.875 0.78125
		 0.875 0.8125 0.875 0.84375 0.875 0.875 0.875 0.90625 0.875 0.9375 0.875 0.96875 0.875
		 1 0.875 0 0.9375 0.03125 0.9375 0.0625 0.9375 0.09375 0.9375 0.125 0.9375 0.15625
		 0.9375 0.1875 0.9375 0.21875 0.9375 0.25 0.9375 0.28125 0.9375 0.3125 0.9375 0.34375
		 0.9375 0.375 0.9375 0.40625 0.9375 0.4375 0.9375 0.46875 0.9375 0.5 0.9375 0.53125
		 0.9375 0.5625 0.9375 0.59375 0.9375 0.625 0.9375 0.65625 0.9375 0.6875 0.9375 0.71875
		 0.9375 0.75 0.9375 0.78125 0.9375 0.8125 0.9375 0.84375 0.9375 0.875 0.9375 0.90625
		 0.9375 0.9375 0.9375 0.96875 0.9375 1 0.9375 0.015625 0 0.046875 0 0.078125 0 0.109375
		 0 0.140625 0;
	setAttr ".uvst[0].uvsp[500:558]" 0.171875 0 0.203125 0 0.234375 0 0.265625
		 0 0.296875 0 0.328125 0 0.359375 0 0.390625 0 0.421875 0 0.453125 0 0.484375 0 0.515625
		 0 0.546875 0 0.578125 0 0.609375 0 0.640625 0 0.671875 0 0.703125 0 0.734375 0 0.765625
		 0 0.796875 0 0.828125 0 0.859375 0 0.890625 0 0.921875 0 0.953125 0 0.984375 0 0.015625
		 1 0.046875 1 0.078125 1 0.109375 1 0.140625 1 0.171875 1 0.203125 1 0.234375 1 0.265625
		 1 0.296875 1 0.328125 1 0.359375 1 0.390625 1 0.421875 1 0.453125 1 0.484375 1 0.515625
		 1 0.546875 1 0.578125 1 0.609375 1 0.640625 1 0.671875 1 0.703125 1 0.734375 1 0.765625
		 1 0.796875 1 0.828125 1 0.859375 1 0.890625 1 0.921875 1 0.953125 1 0.984375 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 482 ".vt";
	setAttr ".vt[0:165]"  0.066969521 -0.34327483 -0.013321034 0.063083917 -0.34327483 -0.026130183
		 0.056774039 -0.34327483 -0.037935164 0.048282363 -0.34327483 -0.048282318 0.03793522 -0.34327483 -0.056774005
		 0.026130244 -0.34327483 -0.063083909 0.013321099 -0.34327483 -0.066969529 3.0524259e-08 -0.34327483 -0.068281546
		 -0.013321039 -0.34327483 -0.066969544 -0.02613019 -0.34327483 -0.063083939 -0.037935175 -0.34327483 -0.056774054
		 -0.048282333 -0.34327483 -0.04828237 -0.056774031 -0.34327483 -0.037935223 -0.063083932 -0.34327483 -0.026130244
		 -0.066969544 -0.34327483 -0.013321094 -0.068281569 -0.34327483 -2.2384457e-08 -0.066969566 -0.34327483 0.013321053
		 -0.063083962 -0.34327483 0.026130209 -0.056774069 -0.34327483 0.037935194 -0.048282381 -0.34327483 0.048282351
		 -0.037935227 -0.34327483 0.056774054 -0.026130242 -0.34327483 0.063083954 -0.013321089 -0.34327483 0.066969573
		 -1.1192228e-08 -0.34327483 0.068281591 0.013321068 -0.34327483 0.066969588 0.026130227 -0.34327483 0.063083977
		 0.037935216 -0.34327483 0.056774084 0.048282381 -0.34327483 0.048282389 0.056774076 -0.34327483 0.037935235
		 0.063083977 -0.34327483 0.026130242 0.066969603 -0.34327483 0.013321081 0.068281613 -0.34327483 0
		 0.13136546 -0.32335782 -0.026130149 0.12374357 -0.32335782 -0.051256198 0.11136629 -0.32335782 -0.074412502
		 0.094709262 -0.32335782 -0.09470918 0.074412614 -0.32335782 -0.11136623 0.051256321 -0.32335782 -0.12374354
		 0.026130278 -0.32335782 -0.13136546 5.9875489e-08 -0.32335782 -0.13393909 -0.026130158 -0.32335782 -0.13136549
		 -0.051256217 -0.32335782 -0.1237436 -0.074412525 -0.32335782 -0.11136632 -0.094709203 -0.32335782 -0.094709285
		 -0.11136627 -0.32335782 -0.074412622 -0.12374358 -0.32335782 -0.051256321 -0.13136551 -0.32335782 -0.026130268
		 -0.13393912 -0.32335782 -4.3908695e-08 -0.13136554 -0.32335782 0.026130188 -0.12374364 -0.32335782 0.051256251
		 -0.11136635 -0.32335782 0.074412562 -0.0947093 -0.32335782 0.094709255 -0.074412629 -0.32335782 0.11136632
		 -0.051256318 -0.32335782 0.12374363 -0.026130257 -0.32335782 0.13136555 -2.1954348e-08 -0.32335782 0.13393918
		 0.026130218 -0.32335782 0.13136558 0.051256288 -0.32335782 0.12374368 0.074412607 -0.32335782 0.11136637
		 0.0947093 -0.32335782 0.094709322 0.11136637 -0.32335782 0.074412636 0.12374368 -0.32335782 0.051256314
		 0.1313656 -0.32335782 0.026130244 0.13393921 -0.32335782 0 0.19071306 -0.29101437 -0.037935093
		 0.1796478 -0.29101437 -0.074412458 0.16167879 -0.29101437 -0.10803021 0.13749653 -0.29101437 -0.13749641
		 0.10803036 -0.29101437 -0.1616787 0.074412644 -0.29101437 -0.17964777 0.037935279 -0.29101437 -0.19071308
		 8.6925738e-08 -0.29101437 -0.19444938 -0.037935108 -0.29101437 -0.19071312 -0.074412487 -0.29101437 -0.17964785
		 -0.10803023 -0.29101437 -0.16167881 -0.13749646 -0.29101437 -0.13749656 -0.16167875 -0.29101437 -0.10803038
		 -0.17964783 -0.29101437 -0.074412644 -0.19071314 -0.29101437 -0.037935268 -0.19444944 -0.29101437 -6.3745539e-08
		 -0.19071318 -0.29101437 0.037935149 -0.17964791 -0.29101437 0.07441254 -0.16167887 -0.29101437 0.10803029
		 -0.13749659 -0.29101437 0.13749652 -0.10803039 -0.29101437 0.16167881 -0.074412636 -0.29101437 0.17964791
		 -0.037935253 -0.29101437 0.19071321 -3.1872769e-08 -0.29101437 0.19444951 0.037935194 -0.29101437 0.19071323
		 0.074412592 -0.29101437 0.17964797 0.10803036 -0.29101437 0.16167891 0.13749658 -0.29101437 0.13749662
		 0.16167888 -0.29101437 0.10803039 0.17964797 -0.29101437 0.074412629 0.19071327 -0.29101437 0.037935231
		 0.19444957 -0.29101437 0 0.24273171 -0.24748737 -0.048282217 0.22864828 -0.24748737 -0.094709098
		 0.20577806 -0.24748737 -0.13749637 0.17499989 -0.24748737 -0.17499973 0.13749658 -0.24748737 -0.20577794
		 0.094709329 -0.24748737 -0.22864825 0.048282456 -0.24748737 -0.24273172 1.1063548e-07 -0.24748737 -0.24748714
		 -0.048282236 -0.24748737 -0.24273176 -0.094709128 -0.24748737 -0.22864836 -0.13749641 -0.24748737 -0.20577811
		 -0.17499979 -0.24748737 -0.17499992 -0.20577803 -0.24748737 -0.13749659 -0.22864832 -0.24748737 -0.094709329
		 -0.24273178 -0.24748737 -0.048282441 -0.2474872 -0.24748737 -8.1132683e-08 -0.24273184 -0.24748737 0.048282288
		 -0.22864841 -0.24748737 0.094709195 -0.20577817 -0.24748737 0.13749649 -0.17499997 -0.24748737 0.17499986
		 -0.13749661 -0.24748737 0.20577811 -0.094709322 -0.24748737 0.22864841 -0.048282418 -0.24748737 0.24273187
		 -4.0566341e-08 -0.24748737 0.24748729 0.04828234 -0.24748737 0.24273191 0.094709262 -0.24748737 0.22864848
		 0.13749656 -0.24748737 0.20577821 0.17499997 -0.24748737 0.175 0.2057782 -0.24748737 0.13749662
		 0.22864848 -0.24748737 0.094709322 0.24273197 -0.24748737 0.048282389 0.24748737 -0.24748737 0
		 0.2854223 -0.19444956 -0.056773886 0.26886195 -0.19444956 -0.11136613 0.24196941 -0.19444956 -0.16167864
		 0.20577812 -0.19444956 -0.20577793 0.16167888 -0.19444956 -0.24196929 0.1113664 -0.19444956 -0.26886192
		 0.056774162 -0.19444956 -0.28542233 1.3009357e-07 -0.19444956 -0.29101411 -0.056773912 -0.19444956 -0.28542238
		 -0.11136617 -0.19444956 -0.26886204 -0.1616787 -0.19444956 -0.24196947 -0.205778 -0.19444956 -0.20577817
		 -0.24196938 -0.19444956 -0.16167891 -0.26886201 -0.19444956 -0.1113664 -0.28542241 -0.19444956 -0.056774151
		 -0.29101419 -0.19444956 -9.5401944e-08 -0.28542247 -0.19444956 0.056773968 -0.26886213 -0.19444956 0.11136624
		 -0.24196954 -0.19444956 0.16167878 -0.2057782 -0.19444956 0.20577808 -0.16167893 -0.19444956 0.24196947
		 -0.11136638 -0.19444956 0.26886213 -0.056774121 -0.19444956 0.2854225 -4.7700972e-08 -0.19444956 0.29101428
		 0.056774035 -0.19444956 0.28542256 0.11136632 -0.19444956 0.26886219 0.16167887 -0.19444956 0.2419696
		 0.2057782 -0.19444956 0.20577824 0.24196959 -0.19444956 0.16167893 0.26886222 -0.19444956 0.11136638
		 0.28542262 -0.19444956 0.056774091 0.29101437 -0.19444956 0 0.31714422 -0.13393921 -0.063083753
		 0.29874337 -0.13393921 -0.12374339 0.26886198 -0.13393921 -0.17964765 0.22864836 -0.13393921 -0.22864814
		 0.17964792 -0.13393921 -0.26886183 0.1237437 -0.13393921 -0.29874331;
	setAttr ".vt[166:331]" 0.063084066 -0.13393921 -0.31714424 1.445522e-07 -0.13393921 -0.32335749
		 -0.063083775 -0.13393921 -0.3171443 -0.12374344 -0.13393921 -0.29874343 -0.17964771 -0.13393921 -0.26886204
		 -0.22864823 -0.13393921 -0.22864839 -0.26886192 -0.13393921 -0.17964794 -0.2987434 -0.13393921 -0.1237437
		 -0.31714433 -0.13393921 -0.063084044 -0.32335758 -0.13393921 -1.0600495e-07 -0.31714442 -0.13393921 0.063083842
		 -0.29874355 -0.13393921 0.12374353 -0.26886213 -0.13393921 0.1796478 -0.22864845 -0.13393921 0.22864832
		 -0.17964797 -0.13393921 0.26886204 -0.12374368 -0.13393921 0.29874352 -0.063084014 -0.13393921 0.31714445
		 -5.3002477e-08 -0.13393921 0.3233577 0.063083917 -0.13393921 0.31714451 0.12374361 -0.13393921 0.29874361
		 0.17964791 -0.13393921 0.26886216 0.22864844 -0.13393921 0.22864848 0.26886216 -0.13393921 0.17964798
		 0.29874364 -0.13393921 0.12374368 0.31714457 -0.13393921 0.063083977 0.32335782 -0.13393921 0
		 0.33667853 -0.068281621 -0.066969365 0.31714427 -0.068281621 -0.1313653 0.28542235 -0.068281621 -0.19071294
		 0.24273182 -0.068281621 -0.24273159 0.19071323 -0.068281621 -0.28542221 0.13136561 -0.068281621 -0.31714422
		 0.066969685 -0.068281621 -0.33667853 1.534558e-07 -0.068281621 -0.3432745 -0.066969387 -0.068281621 -0.33667862
		 -0.13136534 -0.068281621 -0.31714436 -0.190713 -0.068281621 -0.28542241 -0.24273169 -0.068281621 -0.24273185
		 -0.2854223 -0.068281621 -0.19071326 -0.3171443 -0.068281621 -0.13136561 -0.33667865 -0.068281621 -0.066969663
		 -0.34327462 -0.068281621 -1.1253426e-07 -0.33667874 -0.068281621 0.066969454 -0.31714448 -0.068281621 0.13136543
		 -0.2854225 -0.068281621 0.19071311 -0.24273191 -0.068281621 0.24273178 -0.19071327 -0.068281621 0.28542241
		 -0.1313656 -0.068281621 0.31714445 -0.066969641 -0.068281621 0.33667877 -5.626713e-08 -0.068281621 0.34327471
		 0.066969536 -0.068281621 0.33667886 0.13136552 -0.068281621 0.31714454 0.19071321 -0.068281621 0.28542256
		 0.2427319 -0.068281621 0.24273197 0.28542256 -0.068281621 0.19071329 0.31714457 -0.068281621 0.1313656
		 0.33667889 -0.068281621 0.066969603 0.34327483 -0.068281621 0 0.34327447 0 -0.068281367
		 0.32335749 0 -0.13393889 0.29101413 0 -0.19444923 0.24748722 0 -0.24748699 0.19444951 0 -0.29101396
		 0.13393922 0 -0.32335746 0.068281703 0 -0.3432745 1.5646219e-07 0 -0.34999967 -0.06828139 0 -0.34327453
		 -0.13393894 0 -0.32335758 -0.19444929 0 -0.29101419 -0.24748707 0 -0.24748726 -0.29101408 0 -0.19444954
		 -0.32335755 0 -0.13393922 -0.34327456 0 -0.06828168 -0.34999979 0 -1.1473894e-07
		 -0.34327468 0 0.068281472 -0.3233577 0 0.13393903 -0.29101428 0 0.19444941 -0.24748734 0 0.24748719
		 -0.19444956 0 0.29101419 -0.13393921 0 0.3233577 -0.068281651 0 0.34327471 -5.7369469e-08 0 0.34999987
		 0.068281546 0 0.34327477 0.13393912 0 0.32335776 0.1944495 0 0.29101431 0.24748729 0 0.24748737
		 0.29101431 0 0.19444957 0.32335782 0 0.13393921 0.34327483 0 0.068281613 0.34999999 0 0
		 0.33667853 0.068281621 -0.066969365 0.31714427 0.068281621 -0.1313653 0.28542235 0.068281621 -0.19071294
		 0.24273182 0.068281621 -0.24273159 0.19071323 0.068281621 -0.28542221 0.13136561 0.068281621 -0.31714422
		 0.066969685 0.068281621 -0.33667853 1.534558e-07 0.068281621 -0.3432745 -0.066969387 0.068281621 -0.33667862
		 -0.13136534 0.068281621 -0.31714436 -0.190713 0.068281621 -0.28542241 -0.24273169 0.068281621 -0.24273185
		 -0.2854223 0.068281621 -0.19071326 -0.3171443 0.068281621 -0.13136561 -0.33667865 0.068281621 -0.066969663
		 -0.34327462 0.068281621 -1.1253426e-07 -0.33667874 0.068281621 0.066969454 -0.31714448 0.068281621 0.13136543
		 -0.2854225 0.068281621 0.19071311 -0.24273191 0.068281621 0.24273178 -0.19071327 0.068281621 0.28542241
		 -0.1313656 0.068281621 0.31714445 -0.066969641 0.068281621 0.33667877 -5.626713e-08 0.068281621 0.34327471
		 0.066969536 0.068281621 0.33667886 0.13136552 0.068281621 0.31714454 0.19071321 0.068281621 0.28542256
		 0.2427319 0.068281621 0.24273197 0.28542256 0.068281621 0.19071329 0.31714457 0.068281621 0.1313656
		 0.33667889 0.068281621 0.066969603 0.34327483 0.068281621 0 0.31714422 0.13393921 -0.063083753
		 0.29874337 0.13393921 -0.12374339 0.26886198 0.13393921 -0.17964765 0.22864836 0.13393921 -0.22864814
		 0.17964792 0.13393921 -0.26886183 0.1237437 0.13393921 -0.29874331 0.063084066 0.13393921 -0.31714424
		 1.445522e-07 0.13393921 -0.32335749 -0.063083775 0.13393921 -0.3171443 -0.12374344 0.13393921 -0.29874343
		 -0.17964771 0.13393921 -0.26886204 -0.22864823 0.13393921 -0.22864839 -0.26886192 0.13393921 -0.17964794
		 -0.2987434 0.13393921 -0.1237437 -0.31714433 0.13393921 -0.063084044 -0.32335758 0.13393921 -1.0600495e-07
		 -0.31714442 0.13393921 0.063083842 -0.29874355 0.13393921 0.12374353 -0.26886213 0.13393921 0.1796478
		 -0.22864845 0.13393921 0.22864832 -0.17964797 0.13393921 0.26886204 -0.12374368 0.13393921 0.29874352
		 -0.063084014 0.13393921 0.31714445 -5.3002477e-08 0.13393921 0.3233577 0.063083917 0.13393921 0.31714451
		 0.12374361 0.13393921 0.29874361 0.17964791 0.13393921 0.26886216 0.22864844 0.13393921 0.22864848
		 0.26886216 0.13393921 0.17964798 0.29874364 0.13393921 0.12374368 0.31714457 0.13393921 0.063083977
		 0.32335782 0.13393921 0 0.2854223 0.19444956 -0.056773886 0.26886195 0.19444956 -0.11136613
		 0.24196941 0.19444956 -0.16167864 0.20577812 0.19444956 -0.20577793 0.16167888 0.19444956 -0.24196929
		 0.1113664 0.19444956 -0.26886192 0.056774162 0.19444956 -0.28542233 1.3009357e-07 0.19444956 -0.29101411
		 -0.056773912 0.19444956 -0.28542238 -0.11136617 0.19444956 -0.26886204 -0.1616787 0.19444956 -0.24196947
		 -0.205778 0.19444956 -0.20577817;
	setAttr ".vt[332:481]" -0.24196938 0.19444956 -0.16167891 -0.26886201 0.19444956 -0.1113664
		 -0.28542241 0.19444956 -0.056774151 -0.29101419 0.19444956 -9.5401944e-08 -0.28542247 0.19444956 0.056773968
		 -0.26886213 0.19444956 0.11136624 -0.24196954 0.19444956 0.16167878 -0.2057782 0.19444956 0.20577808
		 -0.16167893 0.19444956 0.24196947 -0.11136638 0.19444956 0.26886213 -0.056774121 0.19444956 0.2854225
		 -4.7700972e-08 0.19444956 0.29101428 0.056774035 0.19444956 0.28542256 0.11136632 0.19444956 0.26886219
		 0.16167887 0.19444956 0.2419696 0.2057782 0.19444956 0.20577824 0.24196959 0.19444956 0.16167893
		 0.26886222 0.19444956 0.11136638 0.28542262 0.19444956 0.056774091 0.29101437 0.19444956 0
		 0.24273171 0.24748737 -0.048282217 0.22864828 0.24748737 -0.094709098 0.20577806 0.24748737 -0.13749637
		 0.17499989 0.24748737 -0.17499973 0.13749658 0.24748737 -0.20577794 0.094709329 0.24748737 -0.22864825
		 0.048282456 0.24748737 -0.24273172 1.1063548e-07 0.24748737 -0.24748714 -0.048282236 0.24748737 -0.24273176
		 -0.094709128 0.24748737 -0.22864836 -0.13749641 0.24748737 -0.20577811 -0.17499979 0.24748737 -0.17499992
		 -0.20577803 0.24748737 -0.13749659 -0.22864832 0.24748737 -0.094709329 -0.24273178 0.24748737 -0.048282441
		 -0.2474872 0.24748737 -8.1132683e-08 -0.24273184 0.24748737 0.048282288 -0.22864841 0.24748737 0.094709195
		 -0.20577817 0.24748737 0.13749649 -0.17499997 0.24748737 0.17499986 -0.13749661 0.24748737 0.20577811
		 -0.094709322 0.24748737 0.22864841 -0.048282418 0.24748737 0.24273187 -4.0566341e-08 0.24748737 0.24748729
		 0.04828234 0.24748737 0.24273191 0.094709262 0.24748737 0.22864848 0.13749656 0.24748737 0.20577821
		 0.17499997 0.24748737 0.175 0.2057782 0.24748737 0.13749662 0.22864848 0.24748737 0.094709322
		 0.24273197 0.24748737 0.048282389 0.24748737 0.24748737 0 0.19071306 0.29101437 -0.037935093
		 0.1796478 0.29101437 -0.074412458 0.16167879 0.29101437 -0.10803021 0.13749653 0.29101437 -0.13749641
		 0.10803036 0.29101437 -0.1616787 0.074412644 0.29101437 -0.17964777 0.037935279 0.29101437 -0.19071308
		 8.6925738e-08 0.29101437 -0.19444938 -0.037935108 0.29101437 -0.19071312 -0.074412487 0.29101437 -0.17964785
		 -0.10803023 0.29101437 -0.16167881 -0.13749646 0.29101437 -0.13749656 -0.16167875 0.29101437 -0.10803038
		 -0.17964783 0.29101437 -0.074412644 -0.19071314 0.29101437 -0.037935268 -0.19444944 0.29101437 -6.3745539e-08
		 -0.19071318 0.29101437 0.037935149 -0.17964791 0.29101437 0.07441254 -0.16167887 0.29101437 0.10803029
		 -0.13749659 0.29101437 0.13749652 -0.10803039 0.29101437 0.16167881 -0.074412636 0.29101437 0.17964791
		 -0.037935253 0.29101437 0.19071321 -3.1872769e-08 0.29101437 0.19444951 0.037935194 0.29101437 0.19071323
		 0.074412592 0.29101437 0.17964797 0.10803036 0.29101437 0.16167891 0.13749658 0.29101437 0.13749662
		 0.16167888 0.29101437 0.10803039 0.17964797 0.29101437 0.074412629 0.19071327 0.29101437 0.037935231
		 0.19444957 0.29101437 0 0.13136546 0.32335782 -0.026130149 0.12374357 0.32335782 -0.051256198
		 0.11136629 0.32335782 -0.074412502 0.094709262 0.32335782 -0.09470918 0.074412614 0.32335782 -0.11136623
		 0.051256321 0.32335782 -0.12374354 0.026130278 0.32335782 -0.13136546 5.9875489e-08 0.32335782 -0.13393909
		 -0.026130158 0.32335782 -0.13136549 -0.051256217 0.32335782 -0.1237436 -0.074412525 0.32335782 -0.11136632
		 -0.094709203 0.32335782 -0.094709285 -0.11136627 0.32335782 -0.074412622 -0.12374358 0.32335782 -0.051256321
		 -0.13136551 0.32335782 -0.026130268 -0.13393912 0.32335782 -4.3908695e-08 -0.13136554 0.32335782 0.026130188
		 -0.12374364 0.32335782 0.051256251 -0.11136635 0.32335782 0.074412562 -0.0947093 0.32335782 0.094709255
		 -0.074412629 0.32335782 0.11136632 -0.051256318 0.32335782 0.12374363 -0.026130257 0.32335782 0.13136555
		 -2.1954348e-08 0.32335782 0.13393918 0.026130218 0.32335782 0.13136558 0.051256288 0.32335782 0.12374368
		 0.074412607 0.32335782 0.11136637 0.0947093 0.32335782 0.094709322 0.11136637 0.32335782 0.074412636
		 0.12374368 0.32335782 0.051256314 0.1313656 0.32335782 0.026130244 0.13393921 0.32335782 0
		 0.066969521 0.34327483 -0.013321034 0.063083917 0.34327483 -0.026130183 0.056774039 0.34327483 -0.037935164
		 0.048282363 0.34327483 -0.048282318 0.03793522 0.34327483 -0.056774005 0.026130244 0.34327483 -0.063083909
		 0.013321099 0.34327483 -0.066969529 3.0524259e-08 0.34327483 -0.068281546 -0.013321039 0.34327483 -0.066969544
		 -0.02613019 0.34327483 -0.063083939 -0.037935175 0.34327483 -0.056774054 -0.048282333 0.34327483 -0.04828237
		 -0.056774031 0.34327483 -0.037935223 -0.063083932 0.34327483 -0.026130244 -0.066969544 0.34327483 -0.013321094
		 -0.068281569 0.34327483 -2.2384457e-08 -0.066969566 0.34327483 0.013321053 -0.063083962 0.34327483 0.026130209
		 -0.056774069 0.34327483 0.037935194 -0.048282381 0.34327483 0.048282351 -0.037935227 0.34327483 0.056774054
		 -0.026130242 0.34327483 0.063083954 -0.013321089 0.34327483 0.066969573 -1.1192228e-08 0.34327483 0.068281591
		 0.013321068 0.34327483 0.066969588 0.026130227 0.34327483 0.063083977 0.037935216 0.34327483 0.056774084
		 0.048282381 0.34327483 0.048282389 0.056774076 0.34327483 0.037935235 0.063083977 0.34327483 0.026130242
		 0.066969603 0.34327483 0.013321081 0.068281613 0.34327483 0 0 -0.34999999 0 0 0.34999999 0;
	setAttr -s 992 ".ed";
	setAttr ".ed[0:165]"  0 1 1 1 2 1 2 3 1 3 4 1 4 5 1 5 6 1 6 7 1 7 8 1 8 9 1
		 9 10 1 10 11 1 11 12 1 12 13 1 13 14 1 14 15 1 15 16 1 16 17 1 17 18 1 18 19 1 19 20 1
		 20 21 1 21 22 1 22 23 1 23 24 1 24 25 1 25 26 1 26 27 1 27 28 1 28 29 1 29 30 1 30 31 1
		 31 0 1 32 33 1 33 34 1 34 35 1 35 36 1 36 37 1 37 38 1 38 39 1 39 40 1 40 41 1 41 42 1
		 42 43 1 43 44 1 44 45 1 45 46 1 46 47 1 47 48 1 48 49 1 49 50 1 50 51 1 51 52 1 52 53 1
		 53 54 1 54 55 1 55 56 1 56 57 1 57 58 1 58 59 1 59 60 1 60 61 1 61 62 1 62 63 1 63 32 1
		 64 65 1 65 66 1 66 67 1 67 68 1 68 69 1 69 70 1 70 71 1 71 72 1 72 73 1 73 74 1 74 75 1
		 75 76 1 76 77 1 77 78 1 78 79 1 79 80 1 80 81 1 81 82 1 82 83 1 83 84 1 84 85 1 85 86 1
		 86 87 1 87 88 1 88 89 1 89 90 1 90 91 1 91 92 1 92 93 1 93 94 1 94 95 1 95 64 1 96 97 1
		 97 98 1 98 99 1 99 100 1 100 101 1 101 102 1 102 103 1 103 104 1 104 105 1 105 106 1
		 106 107 1 107 108 1 108 109 1 109 110 1 110 111 1 111 112 1 112 113 1 113 114 1 114 115 1
		 115 116 1 116 117 1 117 118 1 118 119 1 119 120 1 120 121 1 121 122 1 122 123 1 123 124 1
		 124 125 1 125 126 1 126 127 1 127 96 1 128 129 1 129 130 1 130 131 1 131 132 1 132 133 1
		 133 134 1 134 135 1 135 136 1 136 137 1 137 138 1 138 139 1 139 140 1 140 141 1 141 142 1
		 142 143 1 143 144 1 144 145 1 145 146 1 146 147 1 147 148 1 148 149 1 149 150 1 150 151 1
		 151 152 1 152 153 1 153 154 1 154 155 1 155 156 1 156 157 1 157 158 1 158 159 1 159 128 1
		 160 161 1 161 162 1 162 163 1 163 164 1 164 165 1 165 166 1;
	setAttr ".ed[166:331]" 166 167 1 167 168 1 168 169 1 169 170 1 170 171 1 171 172 1
		 172 173 1 173 174 1 174 175 1 175 176 1 176 177 1 177 178 1 178 179 1 179 180 1 180 181 1
		 181 182 1 182 183 1 183 184 1 184 185 1 185 186 1 186 187 1 187 188 1 188 189 1 189 190 1
		 190 191 1 191 160 1 192 193 1 193 194 1 194 195 1 195 196 1 196 197 1 197 198 1 198 199 1
		 199 200 1 200 201 1 201 202 1 202 203 1 203 204 1 204 205 1 205 206 1 206 207 1 207 208 1
		 208 209 1 209 210 1 210 211 1 211 212 1 212 213 1 213 214 1 214 215 1 215 216 1 216 217 1
		 217 218 1 218 219 1 219 220 1 220 221 1 221 222 1 222 223 1 223 192 1 224 225 1 225 226 1
		 226 227 1 227 228 1 228 229 1 229 230 1 230 231 1 231 232 1 232 233 1 233 234 1 234 235 1
		 235 236 1 236 237 1 237 238 1 238 239 1 239 240 1 240 241 1 241 242 1 242 243 1 243 244 1
		 244 245 1 245 246 1 246 247 1 247 248 1 248 249 1 249 250 1 250 251 1 251 252 1 252 253 1
		 253 254 1 254 255 1 255 224 1 256 257 1 257 258 1 258 259 1 259 260 1 260 261 1 261 262 1
		 262 263 1 263 264 1 264 265 1 265 266 1 266 267 1 267 268 1 268 269 1 269 270 1 270 271 1
		 271 272 1 272 273 1 273 274 1 274 275 1 275 276 1 276 277 1 277 278 1 278 279 1 279 280 1
		 280 281 1 281 282 1 282 283 1 283 284 1 284 285 1 285 286 1 286 287 1 287 256 1 288 289 1
		 289 290 1 290 291 1 291 292 1 292 293 1 293 294 1 294 295 1 295 296 1 296 297 1 297 298 1
		 298 299 1 299 300 1 300 301 1 301 302 1 302 303 1 303 304 1 304 305 1 305 306 1 306 307 1
		 307 308 1 308 309 1 309 310 1 310 311 1 311 312 1 312 313 1 313 314 1 314 315 1 315 316 1
		 316 317 1 317 318 1 318 319 1 319 288 1 320 321 1 321 322 1 322 323 1 323 324 1 324 325 1
		 325 326 1 326 327 1 327 328 1 328 329 1 329 330 1 330 331 1 331 332 1;
	setAttr ".ed[332:497]" 332 333 1 333 334 1 334 335 1 335 336 1 336 337 1 337 338 1
		 338 339 1 339 340 1 340 341 1 341 342 1 342 343 1 343 344 1 344 345 1 345 346 1 346 347 1
		 347 348 1 348 349 1 349 350 1 350 351 1 351 320 1 352 353 1 353 354 1 354 355 1 355 356 1
		 356 357 1 357 358 1 358 359 1 359 360 1 360 361 1 361 362 1 362 363 1 363 364 1 364 365 1
		 365 366 1 366 367 1 367 368 1 368 369 1 369 370 1 370 371 1 371 372 1 372 373 1 373 374 1
		 374 375 1 375 376 1 376 377 1 377 378 1 378 379 1 379 380 1 380 381 1 381 382 1 382 383 1
		 383 352 1 384 385 1 385 386 1 386 387 1 387 388 1 388 389 1 389 390 1 390 391 1 391 392 1
		 392 393 1 393 394 1 394 395 1 395 396 1 396 397 1 397 398 1 398 399 1 399 400 1 400 401 1
		 401 402 1 402 403 1 403 404 1 404 405 1 405 406 1 406 407 1 407 408 1 408 409 1 409 410 1
		 410 411 1 411 412 1 412 413 1 413 414 1 414 415 1 415 384 1 416 417 1 417 418 1 418 419 1
		 419 420 1 420 421 1 421 422 1 422 423 1 423 424 1 424 425 1 425 426 1 426 427 1 427 428 1
		 428 429 1 429 430 1 430 431 1 431 432 1 432 433 1 433 434 1 434 435 1 435 436 1 436 437 1
		 437 438 1 438 439 1 439 440 1 440 441 1 441 442 1 442 443 1 443 444 1 444 445 1 445 446 1
		 446 447 1 447 416 1 448 449 1 449 450 1 450 451 1 451 452 1 452 453 1 453 454 1 454 455 1
		 455 456 1 456 457 1 457 458 1 458 459 1 459 460 1 460 461 1 461 462 1 462 463 1 463 464 1
		 464 465 1 465 466 1 466 467 1 467 468 1 468 469 1 469 470 1 470 471 1 471 472 1 472 473 1
		 473 474 1 474 475 1 475 476 1 476 477 1 477 478 1 478 479 1 479 448 1 0 32 1 1 33 1
		 2 34 1 3 35 1 4 36 1 5 37 1 6 38 1 7 39 1 8 40 1 9 41 1 10 42 1 11 43 1 12 44 1 13 45 1
		 14 46 1 15 47 1 16 48 1 17 49 1;
	setAttr ".ed[498:663]" 18 50 1 19 51 1 20 52 1 21 53 1 22 54 1 23 55 1 24 56 1
		 25 57 1 26 58 1 27 59 1 28 60 1 29 61 1 30 62 1 31 63 1 32 64 1 33 65 1 34 66 1 35 67 1
		 36 68 1 37 69 1 38 70 1 39 71 1 40 72 1 41 73 1 42 74 1 43 75 1 44 76 1 45 77 1 46 78 1
		 47 79 1 48 80 1 49 81 1 50 82 1 51 83 1 52 84 1 53 85 1 54 86 1 55 87 1 56 88 1 57 89 1
		 58 90 1 59 91 1 60 92 1 61 93 1 62 94 1 63 95 1 64 96 1 65 97 1 66 98 1 67 99 1 68 100 1
		 69 101 1 70 102 1 71 103 1 72 104 1 73 105 1 74 106 1 75 107 1 76 108 1 77 109 1
		 78 110 1 79 111 1 80 112 1 81 113 1 82 114 1 83 115 1 84 116 1 85 117 1 86 118 1
		 87 119 1 88 120 1 89 121 1 90 122 1 91 123 1 92 124 1 93 125 1 94 126 1 95 127 1
		 96 128 1 97 129 1 98 130 1 99 131 1 100 132 1 101 133 1 102 134 1 103 135 1 104 136 1
		 105 137 1 106 138 1 107 139 1 108 140 1 109 141 1 110 142 1 111 143 1 112 144 1 113 145 1
		 114 146 1 115 147 1 116 148 1 117 149 1 118 150 1 119 151 1 120 152 1 121 153 1 122 154 1
		 123 155 1 124 156 1 125 157 1 126 158 1 127 159 1 128 160 1 129 161 1 130 162 1 131 163 1
		 132 164 1 133 165 1 134 166 1 135 167 1 136 168 1 137 169 1 138 170 1 139 171 1 140 172 1
		 141 173 1 142 174 1 143 175 1 144 176 1 145 177 1 146 178 1 147 179 1 148 180 1 149 181 1
		 150 182 1 151 183 1 152 184 1 153 185 1 154 186 1 155 187 1 156 188 1 157 189 1 158 190 1
		 159 191 1 160 192 1 161 193 1 162 194 1 163 195 1 164 196 1 165 197 1 166 198 1 167 199 1
		 168 200 1 169 201 1 170 202 1 171 203 1 172 204 1 173 205 1 174 206 1 175 207 1 176 208 1
		 177 209 1 178 210 1 179 211 1 180 212 1 181 213 1 182 214 1 183 215 1;
	setAttr ".ed[664:829]" 184 216 1 185 217 1 186 218 1 187 219 1 188 220 1 189 221 1
		 190 222 1 191 223 1 192 224 1 193 225 1 194 226 1 195 227 1 196 228 1 197 229 1 198 230 1
		 199 231 1 200 232 1 201 233 1 202 234 1 203 235 1 204 236 1 205 237 1 206 238 1 207 239 1
		 208 240 1 209 241 1 210 242 1 211 243 1 212 244 1 213 245 1 214 246 1 215 247 1 216 248 1
		 217 249 1 218 250 1 219 251 1 220 252 1 221 253 1 222 254 1 223 255 1 224 256 1 225 257 1
		 226 258 1 227 259 1 228 260 1 229 261 1 230 262 1 231 263 1 232 264 1 233 265 1 234 266 1
		 235 267 1 236 268 1 237 269 1 238 270 1 239 271 1 240 272 1 241 273 1 242 274 1 243 275 1
		 244 276 1 245 277 1 246 278 1 247 279 1 248 280 1 249 281 1 250 282 1 251 283 1 252 284 1
		 253 285 1 254 286 1 255 287 1 256 288 1 257 289 1 258 290 1 259 291 1 260 292 1 261 293 1
		 262 294 1 263 295 1 264 296 1 265 297 1 266 298 1 267 299 1 268 300 1 269 301 1 270 302 1
		 271 303 1 272 304 1 273 305 1 274 306 1 275 307 1 276 308 1 277 309 1 278 310 1 279 311 1
		 280 312 1 281 313 1 282 314 1 283 315 1 284 316 1 285 317 1 286 318 1 287 319 1 288 320 1
		 289 321 1 290 322 1 291 323 1 292 324 1 293 325 1 294 326 1 295 327 1 296 328 1 297 329 1
		 298 330 1 299 331 1 300 332 1 301 333 1 302 334 1 303 335 1 304 336 1 305 337 1 306 338 1
		 307 339 1 308 340 1 309 341 1 310 342 1 311 343 1 312 344 1 313 345 1 314 346 1 315 347 1
		 316 348 1 317 349 1 318 350 1 319 351 1 320 352 1 321 353 1 322 354 1 323 355 1 324 356 1
		 325 357 1 326 358 1 327 359 1 328 360 1 329 361 1 330 362 1 331 363 1 332 364 1 333 365 1
		 334 366 1 335 367 1 336 368 1 337 369 1 338 370 1 339 371 1 340 372 1 341 373 1 342 374 1
		 343 375 1 344 376 1 345 377 1 346 378 1 347 379 1 348 380 1 349 381 1;
	setAttr ".ed[830:991]" 350 382 1 351 383 1 352 384 1 353 385 1 354 386 1 355 387 1
		 356 388 1 357 389 1 358 390 1 359 391 1 360 392 1 361 393 1 362 394 1 363 395 1 364 396 1
		 365 397 1 366 398 1 367 399 1 368 400 1 369 401 1 370 402 1 371 403 1 372 404 1 373 405 1
		 374 406 1 375 407 1 376 408 1 377 409 1 378 410 1 379 411 1 380 412 1 381 413 1 382 414 1
		 383 415 1 384 416 1 385 417 1 386 418 1 387 419 1 388 420 1 389 421 1 390 422 1 391 423 1
		 392 424 1 393 425 1 394 426 1 395 427 1 396 428 1 397 429 1 398 430 1 399 431 1 400 432 1
		 401 433 1 402 434 1 403 435 1 404 436 1 405 437 1 406 438 1 407 439 1 408 440 1 409 441 1
		 410 442 1 411 443 1 412 444 1 413 445 1 414 446 1 415 447 1 416 448 1 417 449 1 418 450 1
		 419 451 1 420 452 1 421 453 1 422 454 1 423 455 1 424 456 1 425 457 1 426 458 1 427 459 1
		 428 460 1 429 461 1 430 462 1 431 463 1 432 464 1 433 465 1 434 466 1 435 467 1 436 468 1
		 437 469 1 438 470 1 439 471 1 440 472 1 441 473 1 442 474 1 443 475 1 444 476 1 445 477 1
		 446 478 1 447 479 1 480 0 1 480 1 1 480 2 1 480 3 1 480 4 1 480 5 1 480 6 1 480 7 1
		 480 8 1 480 9 1 480 10 1 480 11 1 480 12 1 480 13 1 480 14 1 480 15 1 480 16 1 480 17 1
		 480 18 1 480 19 1 480 20 1 480 21 1 480 22 1 480 23 1 480 24 1 480 25 1 480 26 1
		 480 27 1 480 28 1 480 29 1 480 30 1 480 31 1 448 481 1 449 481 1 450 481 1 451 481 1
		 452 481 1 453 481 1 454 481 1 455 481 1 456 481 1 457 481 1 458 481 1 459 481 1 460 481 1
		 461 481 1 462 481 1 463 481 1 464 481 1 465 481 1 466 481 1 467 481 1 468 481 1 469 481 1
		 470 481 1 471 481 1 472 481 1 473 481 1 474 481 1 475 481 1 476 481 1 477 481 1 478 481 1
		 479 481 1;
	setAttr -s 512 -ch 1984 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 481 -33 -481
		mu 0 4 0 1 34 33
		f 4 1 482 -34 -482
		mu 0 4 1 2 35 34
		f 4 2 483 -35 -483
		mu 0 4 2 3 36 35
		f 4 3 484 -36 -484
		mu 0 4 3 4 37 36
		f 4 4 485 -37 -485
		mu 0 4 4 5 38 37
		f 4 5 486 -38 -486
		mu 0 4 5 6 39 38
		f 4 6 487 -39 -487
		mu 0 4 6 7 40 39
		f 4 7 488 -40 -488
		mu 0 4 7 8 41 40
		f 4 8 489 -41 -489
		mu 0 4 8 9 42 41
		f 4 9 490 -42 -490
		mu 0 4 9 10 43 42
		f 4 10 491 -43 -491
		mu 0 4 10 11 44 43
		f 4 11 492 -44 -492
		mu 0 4 11 12 45 44
		f 4 12 493 -45 -493
		mu 0 4 12 13 46 45
		f 4 13 494 -46 -494
		mu 0 4 13 14 47 46
		f 4 14 495 -47 -495
		mu 0 4 14 15 48 47
		f 4 15 496 -48 -496
		mu 0 4 15 16 49 48
		f 4 16 497 -49 -497
		mu 0 4 16 17 50 49
		f 4 17 498 -50 -498
		mu 0 4 17 18 51 50
		f 4 18 499 -51 -499
		mu 0 4 18 19 52 51
		f 4 19 500 -52 -500
		mu 0 4 19 20 53 52
		f 4 20 501 -53 -501
		mu 0 4 20 21 54 53
		f 4 21 502 -54 -502
		mu 0 4 21 22 55 54
		f 4 22 503 -55 -503
		mu 0 4 22 23 56 55
		f 4 23 504 -56 -504
		mu 0 4 23 24 57 56
		f 4 24 505 -57 -505
		mu 0 4 24 25 58 57
		f 4 25 506 -58 -506
		mu 0 4 25 26 59 58
		f 4 26 507 -59 -507
		mu 0 4 26 27 60 59
		f 4 27 508 -60 -508
		mu 0 4 27 28 61 60
		f 4 28 509 -61 -509
		mu 0 4 28 29 62 61
		f 4 29 510 -62 -510
		mu 0 4 29 30 63 62
		f 4 30 511 -63 -511
		mu 0 4 30 31 64 63
		f 4 31 480 -64 -512
		mu 0 4 31 32 65 64
		f 4 32 513 -65 -513
		mu 0 4 33 34 67 66
		f 4 33 514 -66 -514
		mu 0 4 34 35 68 67
		f 4 34 515 -67 -515
		mu 0 4 35 36 69 68
		f 4 35 516 -68 -516
		mu 0 4 36 37 70 69
		f 4 36 517 -69 -517
		mu 0 4 37 38 71 70
		f 4 37 518 -70 -518
		mu 0 4 38 39 72 71
		f 4 38 519 -71 -519
		mu 0 4 39 40 73 72
		f 4 39 520 -72 -520
		mu 0 4 40 41 74 73
		f 4 40 521 -73 -521
		mu 0 4 41 42 75 74
		f 4 41 522 -74 -522
		mu 0 4 42 43 76 75
		f 4 42 523 -75 -523
		mu 0 4 43 44 77 76
		f 4 43 524 -76 -524
		mu 0 4 44 45 78 77
		f 4 44 525 -77 -525
		mu 0 4 45 46 79 78
		f 4 45 526 -78 -526
		mu 0 4 46 47 80 79
		f 4 46 527 -79 -527
		mu 0 4 47 48 81 80
		f 4 47 528 -80 -528
		mu 0 4 48 49 82 81
		f 4 48 529 -81 -529
		mu 0 4 49 50 83 82
		f 4 49 530 -82 -530
		mu 0 4 50 51 84 83
		f 4 50 531 -83 -531
		mu 0 4 51 52 85 84
		f 4 51 532 -84 -532
		mu 0 4 52 53 86 85
		f 4 52 533 -85 -533
		mu 0 4 53 54 87 86
		f 4 53 534 -86 -534
		mu 0 4 54 55 88 87
		f 4 54 535 -87 -535
		mu 0 4 55 56 89 88
		f 4 55 536 -88 -536
		mu 0 4 56 57 90 89
		f 4 56 537 -89 -537
		mu 0 4 57 58 91 90
		f 4 57 538 -90 -538
		mu 0 4 58 59 92 91
		f 4 58 539 -91 -539
		mu 0 4 59 60 93 92
		f 4 59 540 -92 -540
		mu 0 4 60 61 94 93
		f 4 60 541 -93 -541
		mu 0 4 61 62 95 94
		f 4 61 542 -94 -542
		mu 0 4 62 63 96 95
		f 4 62 543 -95 -543
		mu 0 4 63 64 97 96
		f 4 63 512 -96 -544
		mu 0 4 64 65 98 97
		f 4 64 545 -97 -545
		mu 0 4 66 67 100 99
		f 4 65 546 -98 -546
		mu 0 4 67 68 101 100
		f 4 66 547 -99 -547
		mu 0 4 68 69 102 101
		f 4 67 548 -100 -548
		mu 0 4 69 70 103 102
		f 4 68 549 -101 -549
		mu 0 4 70 71 104 103
		f 4 69 550 -102 -550
		mu 0 4 71 72 105 104
		f 4 70 551 -103 -551
		mu 0 4 72 73 106 105
		f 4 71 552 -104 -552
		mu 0 4 73 74 107 106
		f 4 72 553 -105 -553
		mu 0 4 74 75 108 107
		f 4 73 554 -106 -554
		mu 0 4 75 76 109 108
		f 4 74 555 -107 -555
		mu 0 4 76 77 110 109
		f 4 75 556 -108 -556
		mu 0 4 77 78 111 110
		f 4 76 557 -109 -557
		mu 0 4 78 79 112 111
		f 4 77 558 -110 -558
		mu 0 4 79 80 113 112
		f 4 78 559 -111 -559
		mu 0 4 80 81 114 113
		f 4 79 560 -112 -560
		mu 0 4 81 82 115 114
		f 4 80 561 -113 -561
		mu 0 4 82 83 116 115
		f 4 81 562 -114 -562
		mu 0 4 83 84 117 116
		f 4 82 563 -115 -563
		mu 0 4 84 85 118 117
		f 4 83 564 -116 -564
		mu 0 4 85 86 119 118
		f 4 84 565 -117 -565
		mu 0 4 86 87 120 119
		f 4 85 566 -118 -566
		mu 0 4 87 88 121 120
		f 4 86 567 -119 -567
		mu 0 4 88 89 122 121
		f 4 87 568 -120 -568
		mu 0 4 89 90 123 122
		f 4 88 569 -121 -569
		mu 0 4 90 91 124 123
		f 4 89 570 -122 -570
		mu 0 4 91 92 125 124
		f 4 90 571 -123 -571
		mu 0 4 92 93 126 125
		f 4 91 572 -124 -572
		mu 0 4 93 94 127 126
		f 4 92 573 -125 -573
		mu 0 4 94 95 128 127
		f 4 93 574 -126 -574
		mu 0 4 95 96 129 128
		f 4 94 575 -127 -575
		mu 0 4 96 97 130 129
		f 4 95 544 -128 -576
		mu 0 4 97 98 131 130
		f 4 96 577 -129 -577
		mu 0 4 99 100 133 132
		f 4 97 578 -130 -578
		mu 0 4 100 101 134 133
		f 4 98 579 -131 -579
		mu 0 4 101 102 135 134
		f 4 99 580 -132 -580
		mu 0 4 102 103 136 135
		f 4 100 581 -133 -581
		mu 0 4 103 104 137 136
		f 4 101 582 -134 -582
		mu 0 4 104 105 138 137
		f 4 102 583 -135 -583
		mu 0 4 105 106 139 138
		f 4 103 584 -136 -584
		mu 0 4 106 107 140 139
		f 4 104 585 -137 -585
		mu 0 4 107 108 141 140
		f 4 105 586 -138 -586
		mu 0 4 108 109 142 141
		f 4 106 587 -139 -587
		mu 0 4 109 110 143 142
		f 4 107 588 -140 -588
		mu 0 4 110 111 144 143
		f 4 108 589 -141 -589
		mu 0 4 111 112 145 144
		f 4 109 590 -142 -590
		mu 0 4 112 113 146 145
		f 4 110 591 -143 -591
		mu 0 4 113 114 147 146
		f 4 111 592 -144 -592
		mu 0 4 114 115 148 147
		f 4 112 593 -145 -593
		mu 0 4 115 116 149 148
		f 4 113 594 -146 -594
		mu 0 4 116 117 150 149
		f 4 114 595 -147 -595
		mu 0 4 117 118 151 150
		f 4 115 596 -148 -596
		mu 0 4 118 119 152 151
		f 4 116 597 -149 -597
		mu 0 4 119 120 153 152
		f 4 117 598 -150 -598
		mu 0 4 120 121 154 153
		f 4 118 599 -151 -599
		mu 0 4 121 122 155 154
		f 4 119 600 -152 -600
		mu 0 4 122 123 156 155
		f 4 120 601 -153 -601
		mu 0 4 123 124 157 156
		f 4 121 602 -154 -602
		mu 0 4 124 125 158 157
		f 4 122 603 -155 -603
		mu 0 4 125 126 159 158
		f 4 123 604 -156 -604
		mu 0 4 126 127 160 159
		f 4 124 605 -157 -605
		mu 0 4 127 128 161 160
		f 4 125 606 -158 -606
		mu 0 4 128 129 162 161
		f 4 126 607 -159 -607
		mu 0 4 129 130 163 162
		f 4 127 576 -160 -608
		mu 0 4 130 131 164 163
		f 4 128 609 -161 -609
		mu 0 4 132 133 166 165
		f 4 129 610 -162 -610
		mu 0 4 133 134 167 166
		f 4 130 611 -163 -611
		mu 0 4 134 135 168 167
		f 4 131 612 -164 -612
		mu 0 4 135 136 169 168
		f 4 132 613 -165 -613
		mu 0 4 136 137 170 169
		f 4 133 614 -166 -614
		mu 0 4 137 138 171 170
		f 4 134 615 -167 -615
		mu 0 4 138 139 172 171
		f 4 135 616 -168 -616
		mu 0 4 139 140 173 172
		f 4 136 617 -169 -617
		mu 0 4 140 141 174 173
		f 4 137 618 -170 -618
		mu 0 4 141 142 175 174
		f 4 138 619 -171 -619
		mu 0 4 142 143 176 175
		f 4 139 620 -172 -620
		mu 0 4 143 144 177 176
		f 4 140 621 -173 -621
		mu 0 4 144 145 178 177
		f 4 141 622 -174 -622
		mu 0 4 145 146 179 178
		f 4 142 623 -175 -623
		mu 0 4 146 147 180 179
		f 4 143 624 -176 -624
		mu 0 4 147 148 181 180
		f 4 144 625 -177 -625
		mu 0 4 148 149 182 181
		f 4 145 626 -178 -626
		mu 0 4 149 150 183 182
		f 4 146 627 -179 -627
		mu 0 4 150 151 184 183
		f 4 147 628 -180 -628
		mu 0 4 151 152 185 184
		f 4 148 629 -181 -629
		mu 0 4 152 153 186 185
		f 4 149 630 -182 -630
		mu 0 4 153 154 187 186
		f 4 150 631 -183 -631
		mu 0 4 154 155 188 187
		f 4 151 632 -184 -632
		mu 0 4 155 156 189 188
		f 4 152 633 -185 -633
		mu 0 4 156 157 190 189
		f 4 153 634 -186 -634
		mu 0 4 157 158 191 190
		f 4 154 635 -187 -635
		mu 0 4 158 159 192 191
		f 4 155 636 -188 -636
		mu 0 4 159 160 193 192
		f 4 156 637 -189 -637
		mu 0 4 160 161 194 193
		f 4 157 638 -190 -638
		mu 0 4 161 162 195 194
		f 4 158 639 -191 -639
		mu 0 4 162 163 196 195
		f 4 159 608 -192 -640
		mu 0 4 163 164 197 196
		f 4 160 641 -193 -641
		mu 0 4 165 166 199 198
		f 4 161 642 -194 -642
		mu 0 4 166 167 200 199
		f 4 162 643 -195 -643
		mu 0 4 167 168 201 200
		f 4 163 644 -196 -644
		mu 0 4 168 169 202 201
		f 4 164 645 -197 -645
		mu 0 4 169 170 203 202
		f 4 165 646 -198 -646
		mu 0 4 170 171 204 203
		f 4 166 647 -199 -647
		mu 0 4 171 172 205 204
		f 4 167 648 -200 -648
		mu 0 4 172 173 206 205
		f 4 168 649 -201 -649
		mu 0 4 173 174 207 206
		f 4 169 650 -202 -650
		mu 0 4 174 175 208 207
		f 4 170 651 -203 -651
		mu 0 4 175 176 209 208
		f 4 171 652 -204 -652
		mu 0 4 176 177 210 209
		f 4 172 653 -205 -653
		mu 0 4 177 178 211 210
		f 4 173 654 -206 -654
		mu 0 4 178 179 212 211
		f 4 174 655 -207 -655
		mu 0 4 179 180 213 212
		f 4 175 656 -208 -656
		mu 0 4 180 181 214 213
		f 4 176 657 -209 -657
		mu 0 4 181 182 215 214
		f 4 177 658 -210 -658
		mu 0 4 182 183 216 215
		f 4 178 659 -211 -659
		mu 0 4 183 184 217 216
		f 4 179 660 -212 -660
		mu 0 4 184 185 218 217
		f 4 180 661 -213 -661
		mu 0 4 185 186 219 218
		f 4 181 662 -214 -662
		mu 0 4 186 187 220 219
		f 4 182 663 -215 -663
		mu 0 4 187 188 221 220
		f 4 183 664 -216 -664
		mu 0 4 188 189 222 221
		f 4 184 665 -217 -665
		mu 0 4 189 190 223 222
		f 4 185 666 -218 -666
		mu 0 4 190 191 224 223
		f 4 186 667 -219 -667
		mu 0 4 191 192 225 224
		f 4 187 668 -220 -668
		mu 0 4 192 193 226 225
		f 4 188 669 -221 -669
		mu 0 4 193 194 227 226
		f 4 189 670 -222 -670
		mu 0 4 194 195 228 227
		f 4 190 671 -223 -671
		mu 0 4 195 196 229 228
		f 4 191 640 -224 -672
		mu 0 4 196 197 230 229
		f 4 192 673 -225 -673
		mu 0 4 198 199 232 231
		f 4 193 674 -226 -674
		mu 0 4 199 200 233 232
		f 4 194 675 -227 -675
		mu 0 4 200 201 234 233
		f 4 195 676 -228 -676
		mu 0 4 201 202 235 234
		f 4 196 677 -229 -677
		mu 0 4 202 203 236 235
		f 4 197 678 -230 -678
		mu 0 4 203 204 237 236
		f 4 198 679 -231 -679
		mu 0 4 204 205 238 237
		f 4 199 680 -232 -680
		mu 0 4 205 206 239 238
		f 4 200 681 -233 -681
		mu 0 4 206 207 240 239
		f 4 201 682 -234 -682
		mu 0 4 207 208 241 240
		f 4 202 683 -235 -683
		mu 0 4 208 209 242 241
		f 4 203 684 -236 -684
		mu 0 4 209 210 243 242
		f 4 204 685 -237 -685
		mu 0 4 210 211 244 243
		f 4 205 686 -238 -686
		mu 0 4 211 212 245 244
		f 4 206 687 -239 -687
		mu 0 4 212 213 246 245
		f 4 207 688 -240 -688
		mu 0 4 213 214 247 246
		f 4 208 689 -241 -689
		mu 0 4 214 215 248 247
		f 4 209 690 -242 -690
		mu 0 4 215 216 249 248
		f 4 210 691 -243 -691
		mu 0 4 216 217 250 249
		f 4 211 692 -244 -692
		mu 0 4 217 218 251 250
		f 4 212 693 -245 -693
		mu 0 4 218 219 252 251
		f 4 213 694 -246 -694
		mu 0 4 219 220 253 252
		f 4 214 695 -247 -695
		mu 0 4 220 221 254 253
		f 4 215 696 -248 -696
		mu 0 4 221 222 255 254
		f 4 216 697 -249 -697
		mu 0 4 222 223 256 255
		f 4 217 698 -250 -698
		mu 0 4 223 224 257 256
		f 4 218 699 -251 -699
		mu 0 4 224 225 258 257
		f 4 219 700 -252 -700
		mu 0 4 225 226 259 258
		f 4 220 701 -253 -701
		mu 0 4 226 227 260 259
		f 4 221 702 -254 -702
		mu 0 4 227 228 261 260
		f 4 222 703 -255 -703
		mu 0 4 228 229 262 261
		f 4 223 672 -256 -704
		mu 0 4 229 230 263 262
		f 4 224 705 -257 -705
		mu 0 4 231 232 265 264
		f 4 225 706 -258 -706
		mu 0 4 232 233 266 265
		f 4 226 707 -259 -707
		mu 0 4 233 234 267 266
		f 4 227 708 -260 -708
		mu 0 4 234 235 268 267
		f 4 228 709 -261 -709
		mu 0 4 235 236 269 268
		f 4 229 710 -262 -710
		mu 0 4 236 237 270 269
		f 4 230 711 -263 -711
		mu 0 4 237 238 271 270
		f 4 231 712 -264 -712
		mu 0 4 238 239 272 271
		f 4 232 713 -265 -713
		mu 0 4 239 240 273 272
		f 4 233 714 -266 -714
		mu 0 4 240 241 274 273
		f 4 234 715 -267 -715
		mu 0 4 241 242 275 274
		f 4 235 716 -268 -716
		mu 0 4 242 243 276 275
		f 4 236 717 -269 -717
		mu 0 4 243 244 277 276
		f 4 237 718 -270 -718
		mu 0 4 244 245 278 277
		f 4 238 719 -271 -719
		mu 0 4 245 246 279 278
		f 4 239 720 -272 -720
		mu 0 4 246 247 280 279
		f 4 240 721 -273 -721
		mu 0 4 247 248 281 280
		f 4 241 722 -274 -722
		mu 0 4 248 249 282 281
		f 4 242 723 -275 -723
		mu 0 4 249 250 283 282
		f 4 243 724 -276 -724
		mu 0 4 250 251 284 283
		f 4 244 725 -277 -725
		mu 0 4 251 252 285 284
		f 4 245 726 -278 -726
		mu 0 4 252 253 286 285
		f 4 246 727 -279 -727
		mu 0 4 253 254 287 286
		f 4 247 728 -280 -728
		mu 0 4 254 255 288 287
		f 4 248 729 -281 -729
		mu 0 4 255 256 289 288
		f 4 249 730 -282 -730
		mu 0 4 256 257 290 289
		f 4 250 731 -283 -731
		mu 0 4 257 258 291 290
		f 4 251 732 -284 -732
		mu 0 4 258 259 292 291
		f 4 252 733 -285 -733
		mu 0 4 259 260 293 292
		f 4 253 734 -286 -734
		mu 0 4 260 261 294 293
		f 4 254 735 -287 -735
		mu 0 4 261 262 295 294
		f 4 255 704 -288 -736
		mu 0 4 262 263 296 295
		f 4 256 737 -289 -737
		mu 0 4 264 265 298 297
		f 4 257 738 -290 -738
		mu 0 4 265 266 299 298
		f 4 258 739 -291 -739
		mu 0 4 266 267 300 299
		f 4 259 740 -292 -740
		mu 0 4 267 268 301 300
		f 4 260 741 -293 -741
		mu 0 4 268 269 302 301
		f 4 261 742 -294 -742
		mu 0 4 269 270 303 302
		f 4 262 743 -295 -743
		mu 0 4 270 271 304 303
		f 4 263 744 -296 -744
		mu 0 4 271 272 305 304
		f 4 264 745 -297 -745
		mu 0 4 272 273 306 305
		f 4 265 746 -298 -746
		mu 0 4 273 274 307 306
		f 4 266 747 -299 -747
		mu 0 4 274 275 308 307
		f 4 267 748 -300 -748
		mu 0 4 275 276 309 308
		f 4 268 749 -301 -749
		mu 0 4 276 277 310 309
		f 4 269 750 -302 -750
		mu 0 4 277 278 311 310
		f 4 270 751 -303 -751
		mu 0 4 278 279 312 311
		f 4 271 752 -304 -752
		mu 0 4 279 280 313 312
		f 4 272 753 -305 -753
		mu 0 4 280 281 314 313
		f 4 273 754 -306 -754
		mu 0 4 281 282 315 314
		f 4 274 755 -307 -755
		mu 0 4 282 283 316 315
		f 4 275 756 -308 -756
		mu 0 4 283 284 317 316
		f 4 276 757 -309 -757
		mu 0 4 284 285 318 317
		f 4 277 758 -310 -758
		mu 0 4 285 286 319 318
		f 4 278 759 -311 -759
		mu 0 4 286 287 320 319
		f 4 279 760 -312 -760
		mu 0 4 287 288 321 320
		f 4 280 761 -313 -761
		mu 0 4 288 289 322 321
		f 4 281 762 -314 -762
		mu 0 4 289 290 323 322
		f 4 282 763 -315 -763
		mu 0 4 290 291 324 323
		f 4 283 764 -316 -764
		mu 0 4 291 292 325 324
		f 4 284 765 -317 -765
		mu 0 4 292 293 326 325
		f 4 285 766 -318 -766
		mu 0 4 293 294 327 326
		f 4 286 767 -319 -767
		mu 0 4 294 295 328 327
		f 4 287 736 -320 -768
		mu 0 4 295 296 329 328
		f 4 288 769 -321 -769
		mu 0 4 297 298 331 330
		f 4 289 770 -322 -770
		mu 0 4 298 299 332 331
		f 4 290 771 -323 -771
		mu 0 4 299 300 333 332
		f 4 291 772 -324 -772
		mu 0 4 300 301 334 333
		f 4 292 773 -325 -773
		mu 0 4 301 302 335 334
		f 4 293 774 -326 -774
		mu 0 4 302 303 336 335
		f 4 294 775 -327 -775
		mu 0 4 303 304 337 336
		f 4 295 776 -328 -776
		mu 0 4 304 305 338 337
		f 4 296 777 -329 -777
		mu 0 4 305 306 339 338
		f 4 297 778 -330 -778
		mu 0 4 306 307 340 339
		f 4 298 779 -331 -779
		mu 0 4 307 308 341 340
		f 4 299 780 -332 -780
		mu 0 4 308 309 342 341
		f 4 300 781 -333 -781
		mu 0 4 309 310 343 342
		f 4 301 782 -334 -782
		mu 0 4 310 311 344 343
		f 4 302 783 -335 -783
		mu 0 4 311 312 345 344
		f 4 303 784 -336 -784
		mu 0 4 312 313 346 345
		f 4 304 785 -337 -785
		mu 0 4 313 314 347 346
		f 4 305 786 -338 -786
		mu 0 4 314 315 348 347
		f 4 306 787 -339 -787
		mu 0 4 315 316 349 348
		f 4 307 788 -340 -788
		mu 0 4 316 317 350 349
		f 4 308 789 -341 -789
		mu 0 4 317 318 351 350
		f 4 309 790 -342 -790
		mu 0 4 318 319 352 351
		f 4 310 791 -343 -791
		mu 0 4 319 320 353 352
		f 4 311 792 -344 -792
		mu 0 4 320 321 354 353
		f 4 312 793 -345 -793
		mu 0 4 321 322 355 354
		f 4 313 794 -346 -794
		mu 0 4 322 323 356 355
		f 4 314 795 -347 -795
		mu 0 4 323 324 357 356
		f 4 315 796 -348 -796
		mu 0 4 324 325 358 357
		f 4 316 797 -349 -797
		mu 0 4 325 326 359 358
		f 4 317 798 -350 -798
		mu 0 4 326 327 360 359
		f 4 318 799 -351 -799
		mu 0 4 327 328 361 360
		f 4 319 768 -352 -800
		mu 0 4 328 329 362 361
		f 4 320 801 -353 -801
		mu 0 4 330 331 364 363
		f 4 321 802 -354 -802
		mu 0 4 331 332 365 364
		f 4 322 803 -355 -803
		mu 0 4 332 333 366 365
		f 4 323 804 -356 -804
		mu 0 4 333 334 367 366
		f 4 324 805 -357 -805
		mu 0 4 334 335 368 367
		f 4 325 806 -358 -806
		mu 0 4 335 336 369 368
		f 4 326 807 -359 -807
		mu 0 4 336 337 370 369
		f 4 327 808 -360 -808
		mu 0 4 337 338 371 370
		f 4 328 809 -361 -809
		mu 0 4 338 339 372 371
		f 4 329 810 -362 -810
		mu 0 4 339 340 373 372
		f 4 330 811 -363 -811
		mu 0 4 340 341 374 373
		f 4 331 812 -364 -812
		mu 0 4 341 342 375 374
		f 4 332 813 -365 -813
		mu 0 4 342 343 376 375
		f 4 333 814 -366 -814
		mu 0 4 343 344 377 376
		f 4 334 815 -367 -815
		mu 0 4 344 345 378 377
		f 4 335 816 -368 -816
		mu 0 4 345 346 379 378
		f 4 336 817 -369 -817
		mu 0 4 346 347 380 379
		f 4 337 818 -370 -818
		mu 0 4 347 348 381 380
		f 4 338 819 -371 -819
		mu 0 4 348 349 382 381
		f 4 339 820 -372 -820
		mu 0 4 349 350 383 382
		f 4 340 821 -373 -821
		mu 0 4 350 351 384 383
		f 4 341 822 -374 -822
		mu 0 4 351 352 385 384
		f 4 342 823 -375 -823
		mu 0 4 352 353 386 385
		f 4 343 824 -376 -824
		mu 0 4 353 354 387 386
		f 4 344 825 -377 -825
		mu 0 4 354 355 388 387
		f 4 345 826 -378 -826
		mu 0 4 355 356 389 388
		f 4 346 827 -379 -827
		mu 0 4 356 357 390 389
		f 4 347 828 -380 -828
		mu 0 4 357 358 391 390
		f 4 348 829 -381 -829
		mu 0 4 358 359 392 391
		f 4 349 830 -382 -830
		mu 0 4 359 360 393 392
		f 4 350 831 -383 -831
		mu 0 4 360 361 394 393
		f 4 351 800 -384 -832
		mu 0 4 361 362 395 394
		f 4 352 833 -385 -833
		mu 0 4 363 364 397 396
		f 4 353 834 -386 -834
		mu 0 4 364 365 398 397
		f 4 354 835 -387 -835
		mu 0 4 365 366 399 398
		f 4 355 836 -388 -836
		mu 0 4 366 367 400 399
		f 4 356 837 -389 -837
		mu 0 4 367 368 401 400
		f 4 357 838 -390 -838
		mu 0 4 368 369 402 401
		f 4 358 839 -391 -839
		mu 0 4 369 370 403 402
		f 4 359 840 -392 -840
		mu 0 4 370 371 404 403
		f 4 360 841 -393 -841
		mu 0 4 371 372 405 404
		f 4 361 842 -394 -842
		mu 0 4 372 373 406 405
		f 4 362 843 -395 -843
		mu 0 4 373 374 407 406
		f 4 363 844 -396 -844
		mu 0 4 374 375 408 407
		f 4 364 845 -397 -845
		mu 0 4 375 376 409 408
		f 4 365 846 -398 -846
		mu 0 4 376 377 410 409
		f 4 366 847 -399 -847
		mu 0 4 377 378 411 410
		f 4 367 848 -400 -848
		mu 0 4 378 379 412 411
		f 4 368 849 -401 -849
		mu 0 4 379 380 413 412
		f 4 369 850 -402 -850
		mu 0 4 380 381 414 413
		f 4 370 851 -403 -851
		mu 0 4 381 382 415 414
		f 4 371 852 -404 -852
		mu 0 4 382 383 416 415
		f 4 372 853 -405 -853
		mu 0 4 383 384 417 416
		f 4 373 854 -406 -854
		mu 0 4 384 385 418 417
		f 4 374 855 -407 -855
		mu 0 4 385 386 419 418
		f 4 375 856 -408 -856
		mu 0 4 386 387 420 419
		f 4 376 857 -409 -857
		mu 0 4 387 388 421 420
		f 4 377 858 -410 -858
		mu 0 4 388 389 422 421
		f 4 378 859 -411 -859
		mu 0 4 389 390 423 422
		f 4 379 860 -412 -860
		mu 0 4 390 391 424 423
		f 4 380 861 -413 -861
		mu 0 4 391 392 425 424
		f 4 381 862 -414 -862
		mu 0 4 392 393 426 425
		f 4 382 863 -415 -863
		mu 0 4 393 394 427 426
		f 4 383 832 -416 -864
		mu 0 4 394 395 428 427
		f 4 384 865 -417 -865
		mu 0 4 396 397 430 429
		f 4 385 866 -418 -866
		mu 0 4 397 398 431 430
		f 4 386 867 -419 -867
		mu 0 4 398 399 432 431
		f 4 387 868 -420 -868
		mu 0 4 399 400 433 432
		f 4 388 869 -421 -869
		mu 0 4 400 401 434 433
		f 4 389 870 -422 -870
		mu 0 4 401 402 435 434
		f 4 390 871 -423 -871
		mu 0 4 402 403 436 435
		f 4 391 872 -424 -872
		mu 0 4 403 404 437 436
		f 4 392 873 -425 -873
		mu 0 4 404 405 438 437
		f 4 393 874 -426 -874
		mu 0 4 405 406 439 438
		f 4 394 875 -427 -875
		mu 0 4 406 407 440 439
		f 4 395 876 -428 -876
		mu 0 4 407 408 441 440
		f 4 396 877 -429 -877
		mu 0 4 408 409 442 441
		f 4 397 878 -430 -878
		mu 0 4 409 410 443 442
		f 4 398 879 -431 -879
		mu 0 4 410 411 444 443
		f 4 399 880 -432 -880
		mu 0 4 411 412 445 444
		f 4 400 881 -433 -881
		mu 0 4 412 413 446 445
		f 4 401 882 -434 -882
		mu 0 4 413 414 447 446
		f 4 402 883 -435 -883
		mu 0 4 414 415 448 447
		f 4 403 884 -436 -884
		mu 0 4 415 416 449 448
		f 4 404 885 -437 -885
		mu 0 4 416 417 450 449
		f 4 405 886 -438 -886
		mu 0 4 417 418 451 450
		f 4 406 887 -439 -887
		mu 0 4 418 419 452 451
		f 4 407 888 -440 -888
		mu 0 4 419 420 453 452
		f 4 408 889 -441 -889
		mu 0 4 420 421 454 453
		f 4 409 890 -442 -890
		mu 0 4 421 422 455 454
		f 4 410 891 -443 -891
		mu 0 4 422 423 456 455
		f 4 411 892 -444 -892
		mu 0 4 423 424 457 456
		f 4 412 893 -445 -893
		mu 0 4 424 425 458 457
		f 4 413 894 -446 -894
		mu 0 4 425 426 459 458
		f 4 414 895 -447 -895
		mu 0 4 426 427 460 459
		f 4 415 864 -448 -896
		mu 0 4 427 428 461 460
		f 4 416 897 -449 -897
		mu 0 4 429 430 463 462
		f 4 417 898 -450 -898
		mu 0 4 430 431 464 463
		f 4 418 899 -451 -899
		mu 0 4 431 432 465 464
		f 4 419 900 -452 -900
		mu 0 4 432 433 466 465
		f 4 420 901 -453 -901
		mu 0 4 433 434 467 466
		f 4 421 902 -454 -902
		mu 0 4 434 435 468 467
		f 4 422 903 -455 -903
		mu 0 4 435 436 469 468
		f 4 423 904 -456 -904
		mu 0 4 436 437 470 469
		f 4 424 905 -457 -905
		mu 0 4 437 438 471 470
		f 4 425 906 -458 -906
		mu 0 4 438 439 472 471
		f 4 426 907 -459 -907
		mu 0 4 439 440 473 472
		f 4 427 908 -460 -908
		mu 0 4 440 441 474 473
		f 4 428 909 -461 -909
		mu 0 4 441 442 475 474
		f 4 429 910 -462 -910
		mu 0 4 442 443 476 475
		f 4 430 911 -463 -911
		mu 0 4 443 444 477 476
		f 4 431 912 -464 -912
		mu 0 4 444 445 478 477
		f 4 432 913 -465 -913
		mu 0 4 445 446 479 478
		f 4 433 914 -466 -914
		mu 0 4 446 447 480 479
		f 4 434 915 -467 -915
		mu 0 4 447 448 481 480
		f 4 435 916 -468 -916
		mu 0 4 448 449 482 481
		f 4 436 917 -469 -917
		mu 0 4 449 450 483 482
		f 4 437 918 -470 -918
		mu 0 4 450 451 484 483
		f 4 438 919 -471 -919
		mu 0 4 451 452 485 484
		f 4 439 920 -472 -920
		mu 0 4 452 453 486 485
		f 4 440 921 -473 -921
		mu 0 4 453 454 487 486
		f 4 441 922 -474 -922
		mu 0 4 454 455 488 487
		f 4 442 923 -475 -923
		mu 0 4 455 456 489 488
		f 4 443 924 -476 -924
		mu 0 4 456 457 490 489
		f 4 444 925 -477 -925
		mu 0 4 457 458 491 490
		f 4 445 926 -478 -926
		mu 0 4 458 459 492 491
		f 4 446 927 -479 -927
		mu 0 4 459 460 493 492
		f 4 447 896 -480 -928
		mu 0 4 460 461 494 493
		f 3 -1 -929 929
		mu 0 3 1 0 495
		f 3 -2 -930 930
		mu 0 3 2 1 496
		f 3 -3 -931 931
		mu 0 3 3 2 497
		f 3 -4 -932 932
		mu 0 3 4 3 498
		f 3 -5 -933 933
		mu 0 3 5 4 499
		f 3 -6 -934 934
		mu 0 3 6 5 500
		f 3 -7 -935 935
		mu 0 3 7 6 501
		f 3 -8 -936 936
		mu 0 3 8 7 502
		f 3 -9 -937 937
		mu 0 3 9 8 503
		f 3 -10 -938 938
		mu 0 3 10 9 504
		f 3 -11 -939 939
		mu 0 3 11 10 505
		f 3 -12 -940 940
		mu 0 3 12 11 506
		f 3 -13 -941 941
		mu 0 3 13 12 507
		f 3 -14 -942 942
		mu 0 3 14 13 508
		f 3 -15 -943 943
		mu 0 3 15 14 509
		f 3 -16 -944 944
		mu 0 3 16 15 510
		f 3 -17 -945 945
		mu 0 3 17 16 511
		f 3 -18 -946 946
		mu 0 3 18 17 512
		f 3 -19 -947 947
		mu 0 3 19 18 513
		f 3 -20 -948 948
		mu 0 3 20 19 514
		f 3 -21 -949 949
		mu 0 3 21 20 515
		f 3 -22 -950 950
		mu 0 3 22 21 516
		f 3 -23 -951 951
		mu 0 3 23 22 517
		f 3 -24 -952 952
		mu 0 3 24 23 518
		f 3 -25 -953 953
		mu 0 3 25 24 519
		f 3 -26 -954 954
		mu 0 3 26 25 520
		f 3 -27 -955 955
		mu 0 3 27 26 521
		f 3 -28 -956 956
		mu 0 3 28 27 522
		f 3 -29 -957 957
		mu 0 3 29 28 523
		f 3 -30 -958 958
		mu 0 3 30 29 524
		f 3 -31 -959 959
		mu 0 3 31 30 525
		f 3 -32 -960 928
		mu 0 3 32 31 526
		f 3 448 961 -961
		mu 0 3 462 463 527
		f 3 449 962 -962
		mu 0 3 463 464 528
		f 3 450 963 -963
		mu 0 3 464 465 529
		f 3 451 964 -964
		mu 0 3 465 466 530
		f 3 452 965 -965
		mu 0 3 466 467 531
		f 3 453 966 -966
		mu 0 3 467 468 532
		f 3 454 967 -967
		mu 0 3 468 469 533
		f 3 455 968 -968
		mu 0 3 469 470 534
		f 3 456 969 -969
		mu 0 3 470 471 535
		f 3 457 970 -970
		mu 0 3 471 472 536
		f 3 458 971 -971
		mu 0 3 472 473 537
		f 3 459 972 -972
		mu 0 3 473 474 538
		f 3 460 973 -973
		mu 0 3 474 475 539
		f 3 461 974 -974
		mu 0 3 475 476 540
		f 3 462 975 -975
		mu 0 3 476 477 541
		f 3 463 976 -976
		mu 0 3 477 478 542
		f 3 464 977 -977
		mu 0 3 478 479 543
		f 3 465 978 -978
		mu 0 3 479 480 544
		f 3 466 979 -979
		mu 0 3 480 481 545
		f 3 467 980 -980
		mu 0 3 481 482 546;
	setAttr ".fc[500:511]"
		f 3 468 981 -981
		mu 0 3 482 483 547
		f 3 469 982 -982
		mu 0 3 483 484 548
		f 3 470 983 -983
		mu 0 3 484 485 549
		f 3 471 984 -984
		mu 0 3 485 486 550
		f 3 472 985 -985
		mu 0 3 486 487 551
		f 3 473 986 -986
		mu 0 3 487 488 552
		f 3 474 987 -987
		mu 0 3 488 489 553
		f 3 475 988 -988
		mu 0 3 489 490 554
		f 3 476 989 -989
		mu 0 3 490 491 555
		f 3 477 990 -990
		mu 0 3 491 492 556
		f 3 478 991 -991
		mu 0 3 492 493 557
		f 3 479 960 -992
		mu 0 3 493 494 558;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Goal" -p "Level1";
	rename -uid "CC7F6AF0-44EC-0943-0C03-64AB9F7ADF26";
	setAttr ".t" -type "double3" -4 0.6 -3 ;
createNode mesh -n "GoalShape" -p "Goal";
	rename -uid "7380D747-4874-2537-4CC1-958DB1FE960D";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 96 ".uvst[0].uvsp[0:95]" -type "float2" 0.34212002 0.99090999
		 0.33000001 0.99090999 0.33000001 0.75909001 0.34212002 0.75909001 0.34212002 0.0083324835
		 0.34211999 9.3132257e-10 0.65121329 -9.3132257e-10 0.65121335 0.008332476 0.31800121
		 0.008332476 0.34212002 0.0083324835 0.34211999 0.24166749 0.31800121 0.24166751 0.6633333
		 0.99090999 0.65121335 0.99090999 0.65121335 0.75909001 0.66333336 0.75909001 0.65121335
		 0.008332476 0.6755746 0.0083324835 0.67557454 0.24166749 0.65121335 0.24166751 0.33000001
		 0.25909001 0.34212002 0.25909001 0.34212002 0.49090999 0.33000001 0.49090999 0.34212002
		 0.25909001 0.34211999 0.24166749 0.65121335 0.24166751 0.65121335 0.25909001 0.65121335
		 0.25909001 0.66333336 0.25909001 0.6633333 0.49090999 0.65121335 0.49090999 0.33000001
		 0.50833249 0.34212002 0.50833249 0.34211999 0.74166751 0.33000004 0.74166751 0.34212002
		 0.50833249 0.34212002 0.49090999 0.65121335 0.49090999 0.65121335 0.50833249 0.65121335
		 0.50833249 0.66333336 0.50833249 0.66333336 0.74166745 0.65121335 0.74166751 0.34212002
		 0.75909001 0.34211999 0.74166751 0.65121335 0.74166751 0.65121335 0.75909001 0.34212002
		 0.0083324835 0.65121335 0.008332476 0.65121335 0.24166751 0.34211999 0.24166749 0.34212002
		 0.25909001 0.65121335 0.25909001 0.65121335 0.49090999 0.34212002 0.49090999 0.34212002
		 0.50833249 0.65121335 0.50833249 0.65121335 0.74166751 0.34211999 0.74166751 0.34212002
		 0.75909001 0.65121335 0.75909001 0.65121335 0.99090999 0.34212002 0.99090999 0.6755746
		 0.0083324835 0.98775882 0.008332476 0.98775882 0.24166751 0.67557454 0.24166749 0.011998818
		 0.0083324835 0.31800121 0.008332476 0.31800121 0.24166751 0.011998789 0.24166749
		 0.34211999 9.3132257e-10 0.34212002 0.0083324835 0.31800121 0.008332476 0.6755746
		 0.0083324835 0.65121335 0.008332476 0.65121329 -9.3132257e-10 0.31800121 0.24166751
		 0.34211999 0.24166749 0.34212002 0.25909001 0.65121335 0.25909001 0.65121335 0.24166751
		 0.67557454 0.24166749 0.33000001 0.49090999 0.34212002 0.49090999 0.34212002 0.50833249
		 0.65121335 0.50833249 0.65121335 0.49090999 0.6633333 0.49090999 0.33000004 0.74166751
		 0.34211999 0.74166751 0.34212002 0.75909001 0.65121335 0.75909001 0.65121335 0.74166751
		 0.66333336 0.74166745;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 24 ".vt[0:23]"  -0.51000398 -0.60000002 0.51000398 -0.51000398 -0.560004 0.55000001
		 -0.55000001 -0.560004 0.51000398 0.55000001 -0.560004 0.51000398 0.51000398 -0.560004 0.55000001
		 0.51000398 -0.60000002 0.51000398 -0.55000001 0.560004 0.51000398 -0.51000398 0.560004 0.55000001
		 -0.51000398 0.60000002 0.51000398 0.51000398 0.60000002 0.51000398 0.51000398 0.560004 0.55000001
		 0.55000001 0.560004 0.51000398 -0.55000001 0.560004 -0.51000398 -0.51000398 0.60000002 -0.51000398
		 -0.51000398 0.560004 -0.55000001 0.51000398 0.560004 -0.55000001 0.51000398 0.60000002 -0.51000398
		 0.55000001 0.560004 -0.51000398 -0.55000001 -0.560004 -0.51000398 -0.51000398 -0.560004 -0.55000001
		 -0.51000398 -0.60000002 -0.51000398 0.51000398 -0.60000002 -0.51000398 0.51000398 -0.560004 -0.55000001
		 0.55000001 -0.560004 -0.51000398;
	setAttr -s 48 ".ed[0:47]"  0 2 0 2 18 0 18 20 0 20 0 0 1 0 0 0 5 0 5 4 0
		 4 1 0 2 1 0 1 7 0 7 6 0 6 2 0 3 5 0 5 21 0 21 23 0 23 3 0 4 3 0 3 11 0 11 10 0 10 4 0
		 6 8 0 8 13 0 13 12 0 12 6 0 8 7 0 7 10 0 10 9 0 9 8 0 9 11 0 11 17 0 17 16 0 16 9 0
		 12 14 0 14 19 0 19 18 0 18 12 0 14 13 0 13 16 0 16 15 0 15 14 0 15 17 0 17 23 0 23 22 0
		 22 15 0 20 19 0 19 22 0 22 21 0 21 20 0;
	setAttr -s 26 -ch 96 ".fc[0:25]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 60
		f 4 4 5 6 7
		mu 0 4 9 5 77 49
		f 4 8 9 10 11
		mu 0 4 69 9 25 70
		f 4 12 13 14 15
		mu 0 4 12 13 47 15
		f 4 16 17 18 19
		mu 0 4 49 17 83 26
		f 4 20 21 22 23
		mu 0 4 20 52 37 23
		f 4 24 25 26 27
		mu 0 4 52 25 26 53
		f 4 28 29 30 31
		mu 0 4 53 29 89 38
		f 4 32 33 34 35
		mu 0 4 32 56 45 35
		f 4 36 37 38 39
		mu 0 4 56 37 38 57
		f 4 40 41 42 43
		mu 0 4 57 41 42 46
		f 4 44 45 46 47
		mu 0 4 60 45 46 47
		f 4 -8 -20 -26 -10
		mu 0 4 9 49 26 25
		f 4 -28 -32 -38 -22
		mu 0 4 52 53 38 37
		f 4 -40 -44 -46 -34
		mu 0 4 56 57 46 45
		f 4 -48 -14 -6 -4
		mu 0 4 60 47 13 0
		f 4 -16 -42 -30 -18
		mu 0 4 17 65 66 83
		f 4 -2 -12 -24 -36
		mu 0 4 68 69 70 71
		f 3 -5 -9 -1
		mu 0 3 5 9 69
		f 3 -17 -7 -13
		mu 0 3 17 49 77
		f 3 -11 -25 -21
		mu 0 3 70 25 52
		f 3 -27 -19 -29
		mu 0 3 53 26 83
		f 3 -23 -37 -33
		mu 0 3 23 37 56
		f 3 -39 -31 -41
		mu 0 3 57 38 89
		f 3 -35 -45 -3
		mu 0 3 35 45 60
		f 3 -47 -43 -15
		mu 0 3 47 46 42;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
createNode transform -n "Preview_GRP";
	rename -uid "26602848-42F0-1463-B14A-D5BE52F93895";
	setAttr ".rp" -type "double3" 0 6.7257320479125839 4.8032710689018705 ;
	setAttr ".sp" -type "double3" 0 6.7257320479125839 4.8032710689018705 ;
createNode transform -n "Sun" -p "Preview_GRP";
	rename -uid "41C495E4-4A79-3336-98B6-B1987E3CB1C6";
	setAttr ".r" -type "double3" -59.999999999999993 35 0 ;
createNode directionalLight -n "SunShape" -p "Sun";
	rename -uid "E88E82C5-4EAB-0971-18F2-8EB11C0C1EF5";
	setAttr -k off ".v";
	setAttr ".in" 1.2999999523162842;
createNode transform -n "Ambient" -p "Preview_GRP";
	rename -uid "6623610B-475D-0D34-A809-D6A8EC9A015E";
createNode ambientLight -n "AmbientShape" -p "Ambient";
	rename -uid "CA02D581-4E94-098F-97B9-BBBF63194A04";
	setAttr -k off ".v";
	setAttr ".in" 0.34999999403953552;
createNode transform -n "Preview_CAM1" -p "Preview_GRP";
	rename -uid "2F2E53DD-4E59-A4E5-FB39-AEB94876B8F7";
	setAttr ".t" -type "double3" 0 13.440000000000003 9.6000000000000014 ;
	setAttr ".r" -type "double3" -54.462322208025618 0 0 ;
createNode camera -n "Preview_CAMShape1" -p "Preview_CAM1";
	rename -uid "6774AE5A-43CD-83B6-9C5B-5ABE6A34FA66";
	setAttr -k off ".v";
	setAttr ".imn" -type "string" "Preview_CAM1";
	setAttr ".den" -type "string" "Preview_CAM1_depth";
	setAttr ".man" -type "string" "Preview_CAM1_mask";
createNode lightLinker -s -n "lightLinker1";
	rename -uid "6C49B587-4C41-C04C-9148-2BAB8C4E3558";
	setAttr -s 11 ".lnk";
	setAttr -s 11 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "04ECFC67-487B-571B-8E5E-65B8EDB45CF0";
createNode displayLayer -n "defaultLayer";
	rename -uid "F67E57C2-4292-34DF-E8E9-B6AF4D247762";
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "3530C684-4BF8-30DA-1264-09B977A03A7A";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "39754208-4DE2-C120-40C3-ECA21BEC1282";
	setAttr ".g" yes;
createNode lambert -n "Level1_Floor_MAT";
	rename -uid "D661E86D-4355-E184-1B8E-3489957B4A1F";
	setAttr ".c" -type "float3" 0.62 0.62 0.63999999 ;
createNode shadingEngine -n "Level1_Floor_MATSG";
	rename -uid "2D682523-4116-7A11-A567-EA94D21FF88F";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "5857AAC8-4532-AF74-8841-2FBC047F6BB7";
createNode lambert -n "Wall_MAT";
	rename -uid "1964C574-4A12-A6AE-6314-40831F935685";
	setAttr ".c" -type "float3" 0.23999999 0.23999999 0.25 ;
createNode shadingEngine -n "Wall_MATSG";
	rename -uid "A0419C72-4710-E913-E0A8-1797D237A58E";
	setAttr ".ihi" 0;
	setAttr -s 30 ".dsm";
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo2";
	rename -uid "35F2323D-455F-7F9E-E246-FCA500A91A27";
createNode lambert -n "Pillar_MAT";
	rename -uid "6921D246-4A99-4839-4F7D-959CED9EAF5D";
	setAttr ".c" -type "float3" 0.13 0.13 0.14 ;
createNode shadingEngine -n "Pillar_MATSG";
	rename -uid "46D7B24A-48B0-5626-D391-6FB35F7B1505";
	setAttr ".ihi" 0;
	setAttr -s 30 ".dsm";
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo3";
	rename -uid "6DCCF882-466A-7A0E-B6B4-B6A75F8853C3";
createNode lambert -n "Goal_MAT";
	rename -uid "CB481837-45A1-2801-98FE-A4B9A4E17458";
	setAttr ".c" -type "float3" 0.15000001 0.85000002 0.15000001 ;
	setAttr ".ic" -type "float3" 0.045000002 0.255 0.045000002 ;
createNode shadingEngine -n "Goal_MATSG";
	rename -uid "8970C68D-423B-D405-7359-0DB2FB097A11";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo4";
	rename -uid "B96ACDC4-4CEF-FB77-9F93-55B9C4CCED66";
createNode lambert -n "Start_MAT";
	rename -uid "CB93837E-4018-A2C0-B197-DDBBF265A2FD";
	setAttr ".c" -type "float3" 0.85000002 0.85000002 0.89999998 ;
createNode shadingEngine -n "Start_MATSG";
	rename -uid "E99B2724-4154-5315-59CC-B194694656A3";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo5";
	rename -uid "E7E9CC3B-4DA5-F979-6969-0FB52A271712";
createNode lambert -n "Spinner_MAT";
	rename -uid "9F972D6F-4D7A-F764-A81B-D0A93B5A54A5";
	setAttr ".c" -type "float3" 0.89999998 0.079999998 0.1 ;
	setAttr ".ic" -type "float3" 0.13500001 0.012 0.015 ;
createNode shadingEngine -n "Spinner_MATSG";
	rename -uid "0C60757D-4CAA-D859-01E4-A3987C346EFB";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo6";
	rename -uid "3330CDC4-40D1-CBCF-8E02-B6BD9629181A";
createNode lambert -n "Gate_MAT";
	rename -uid "C60977B9-49CB-7071-16D3-759D5A7E8A86";
	setAttr ".c" -type "float3" 1 0.86000001 0.050000001 ;
	setAttr ".ic" -type "float3" 0.5 0.43000001 0.025 ;
createNode shadingEngine -n "Gate_MATSG";
	rename -uid "6C35B1BE-4CF6-36D0-3B1A-5E8F7BB75FE6";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo7";
	rename -uid "1DB11DAA-439B-B0D3-5DFD-9C8A2DF88376";
createNode lambert -n "Hub_MAT";
	rename -uid "A074D6E3-43B3-646E-594E-6BA427C89A9A";
	setAttr ".c" -type "float3" 0.1 0.1 0.1 ;
createNode shadingEngine -n "Hub_MATSG";
	rename -uid "D9803FA6-4041-1FDD-62AA-4BA5BC30B984";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo8";
	rename -uid "063A9AFE-4BD7-63C1-0451-EEBC1B2FE5CA";
createNode blinn -n "Ball_MAT";
	rename -uid "CEAF4FD9-49A2-4BB7-15BC-929FD3F02455";
	setAttr ".c" -type "float3" 0.94999999 0.94999999 0.97000003 ;
createNode shadingEngine -n "Ball_MATSG";
	rename -uid "EB1BBB09-4B4F-D580-FA64-A6A2893CF0A7";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo9";
	rename -uid "70E042D3-43B9-DBD0-83EB-7D946F02BC02";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "84657F03-4DB1-BA1D-AEFB-F2B510DB0C48";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "5F92EE12-454C-F2E9-8CE3-0F9DF4697106";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 120 -ast 1 -aet 200 ";
	setAttr ".st" 6;
select -ne :time1;
	setAttr ".o" 1;
	setAttr ".unw" 1;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
select -ne :renderPartition;
	setAttr -s 11 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 14 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
select -ne :lightList1;
	setAttr -s 2 ".l";
select -ne :initialShadingGroup;
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".dss" -type "string" "lambert1";
select -ne :defaultResolution;
	setAttr ".w" 1280;
	setAttr ".h" 800;
	setAttr ".pa" 1;
select -ne :defaultLightSet;
	setAttr -s 2 ".dsm";
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".wsn" -type "string" "ACEScg";
select -ne :hardwareRenderGlobals;
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Level1_Floor_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Wall_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Pillar_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Goal_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Start_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Spinner_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Gate_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Hub_MATSG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "Ball_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Level1_Floor_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Wall_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Pillar_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Goal_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Start_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Spinner_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Gate_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Hub_MATSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "Ball_MATSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "Level1_Floor_MAT.oc" "Level1_Floor_MATSG.ss";
connectAttr "FloorShape.iog" "Level1_Floor_MATSG.dsm" -na;
connectAttr "Level1_Floor_MATSG.msg" "materialInfo1.sg";
connectAttr "Wall_MAT.oc" "Wall_MATSG.ss";
connectAttr "Wall_001Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_002Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_003Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_004Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_005Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_006Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_007Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_008Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_009Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_010Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_011Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_012Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_013Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_014Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_015Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_016Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_017Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_018Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_019Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_020Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_021Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_022Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_023Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_024Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_025Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_026Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_027Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_028Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_029Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_030Shape.iog" "Wall_MATSG.dsm" -na;
connectAttr "Wall_MATSG.msg" "materialInfo2.sg";
connectAttr "Pillar_MAT.oc" "Pillar_MATSG.ss";
connectAttr "Pillar_001Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_002Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_003Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_004Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_005Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_006Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_007Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_008Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_009Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_010Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_011Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_012Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_013Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_014Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_015Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_016Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_017Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_018Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_019Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_020Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_021Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_022Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_023Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_024Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_025Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_026Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_027Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_028Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_029Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_030Shape.iog" "Pillar_MATSG.dsm" -na;
connectAttr "Pillar_MATSG.msg" "materialInfo3.sg";
connectAttr "Goal_MAT.oc" "Goal_MATSG.ss";
connectAttr "GoalShape.iog" "Goal_MATSG.dsm" -na;
connectAttr "Goal_MATSG.msg" "materialInfo4.sg";
connectAttr "Start_MAT.oc" "Start_MATSG.ss";
connectAttr "StartPadShape.iog" "Start_MATSG.dsm" -na;
connectAttr "Start_MATSG.msg" "materialInfo5.sg";
connectAttr "Spinner_MAT.oc" "Spinner_MATSG.ss";
connectAttr "Spinner_01_BarShape.iog" "Spinner_MATSG.dsm" -na;
connectAttr "Spinner_MATSG.msg" "materialInfo6.sg";
connectAttr "Gate_MAT.oc" "Gate_MATSG.ss";
connectAttr "Gate_01Shape.iog" "Gate_MATSG.dsm" -na;
connectAttr "Gate_MATSG.msg" "materialInfo7.sg";
connectAttr "Hub_MAT.oc" "Hub_MATSG.ss";
connectAttr "Spinner_01_HubShape.iog" "Hub_MATSG.dsm" -na;
connectAttr "Hub_MATSG.msg" "materialInfo8.sg";
connectAttr "Ball_MAT.oc" "Ball_MATSG.ss";
connectAttr "BallShape.iog" "Ball_MATSG.dsm" -na;
connectAttr "Ball_MATSG.msg" "materialInfo9.sg";
connectAttr "Level1_Floor_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Wall_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Pillar_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Goal_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Start_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Spinner_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Gate_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Hub_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Ball_MATSG.pa" ":renderPartition.st" -na;
connectAttr "Level1_Floor_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Wall_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Pillar_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Goal_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Start_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Spinner_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Gate_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Hub_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "Ball_MAT.msg" ":defaultShaderList1.s" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "SunShape.ltd" ":lightList1.l" -na;
connectAttr "AmbientShape.ltd" ":lightList1.l" -na;
connectAttr "Sun.iog" ":defaultLightSet.dsm" -na;
connectAttr "Ambient.iog" ":defaultLightSet.dsm" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"|Preview_GRP|Sun|SunShape\" \"dmapName\" \"depthmap\" 2097411553 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of Level1.ma
