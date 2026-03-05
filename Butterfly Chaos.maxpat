{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 10,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			100.0,
			100.0,
			900.0,
			600.0
		],
		"openrect": [
			0.0,
			0.0,
			500.0,
			169.0
		],
		"openinpresentation": 1,
		"default_fontsize": 10.0,
		"default_fontname": "Arial Bold",
		"gridsize": [
			8.0,
			8.0
		],
		"boxanimatetime": 500,
		"title": "Butterfly Chaos",
		"devicewidth": 500.0,
		"boxes": [
			{
				"box": {
					"id": "obj-title",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						10.0,
						120.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						6.0,
						2.0,
						120.0,
						16.0
					],
					"text": "BUTTERFLY CHAOS",
					"fontface": 1,
					"fontsize": 10.0,
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-perturb-btn",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						150.0,
						160.0,
						52.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						406.0,
						4.0,
						36.0,
						14.0
					],
					"parameter_enable": 1,
					"mode": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Hz Mode",
							"parameter_shortname": "Hz",
							"parameter_type": 2,
							"parameter_mmax": 1.0,
							"parameter_modmode": 0,
							"parameter_enum": [
								"Spd",
								"Hz"
							],
							"parameter_info": "Toggle between Speed (0-5) and Hz frequency mode"
						}
					},
					"text": "Spd",
					"texton": "Hz",
					"fontsize": 8.0,
					"varname": "hz_mode",
					"annotation": "Toggle Hz frequency mode",
					"hint": "Toggle Hz frequency mode",
					"annotation_name": "Hz Mode"
				}
			},
			{
				"box": {
					"id": "obj-reset-btn",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						220.0,
						160.0,
						45.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						206.0,
						1.0,
						36.0,
						14.0
					],
					"parameter_enable": 1,
					"mode": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Reset",
							"parameter_shortname": "Reset",
							"parameter_type": 2,
							"parameter_mmax": 1.0,
							"parameter_modmode": 0,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_info": "Returns attractor to starting position"
						}
					},
					"text": "Reset",
					"texton": "Reset",
					"fontsize": 8.0,
					"varname": "reset",
					"annotation": "Returns attractor to starting position",
					"hint": "Returns attractor to starting position",
					"annotation_name": "Reset"
				}
			},
			{
				"box": {
					"id": "obj-ms-x",
					"maxclass": "multislider",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						50.0,
						330.0,
						14.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						6.0,
						20.0,
						14.0,
						146.0
					],
					"setminmax": [
						0.0,
						1.0
					],
					"size": 1,
					"slidercolor": [
						0.95,
						0.3,
						0.3,
						1.0
					],
					"bgcolor": [
						0.15,
						0.12,
						0.12,
						1.0
					],
					"candicane2": [
						0.95,
						0.3,
						0.3,
						1.0
					],
					"orientation": 1,
					"setstyle": 0,
					"parameter_enable": 0,
					"annotation": "X axis output level",
					"annotation_name": "X Output"
				}
			},
			{
				"box": {
					"id": "obj-ms-y",
					"maxclass": "multislider",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						110.0,
						330.0,
						14.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						22.0,
						20.0,
						14.0,
						146.0
					],
					"setminmax": [
						0.0,
						1.0
					],
					"size": 1,
					"slidercolor": [
						0.3,
						0.95,
						0.4,
						1.0
					],
					"bgcolor": [
						0.1,
						0.15,
						0.1,
						1.0
					],
					"candicane2": [
						0.3,
						0.95,
						0.4,
						1.0
					],
					"orientation": 1,
					"setstyle": 0,
					"parameter_enable": 0,
					"annotation": "Y axis output level",
					"annotation_name": "Y Output"
				}
			},
			{
				"box": {
					"id": "obj-ms-z",
					"maxclass": "multislider",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						170.0,
						330.0,
						14.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						38.0,
						20.0,
						14.0,
						146.0
					],
					"setminmax": [
						0.0,
						1.0
					],
					"size": 1,
					"slidercolor": [
						0.3,
						0.5,
						0.95,
						1.0
					],
					"bgcolor": [
						0.1,
						0.1,
						0.15,
						1.0
					],
					"candicane2": [
						0.3,
						0.5,
						0.95,
						1.0
					],
					"orientation": 1,
					"setstyle": 0,
					"parameter_enable": 0,
					"annotation": "Z axis output level",
					"annotation_name": "Z Output"
				}
			},
			{
				"box": {
					"id": "obj-jsui",
					"maxclass": "jsui",
					"border": 0,
					"filename": "butterfly_vis.js",
					"varname": "jsui_viz",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						50.0,
						460.0,
						200.0,
						146.0
					],
					"presentation": 1,
					"presentation_rect": [
						56.0,
						20.0,
						200.0,
						146.0
					],
					"annotation": "Lorenz attractor visualization. The three axes of chaotic motion are projected as a 2D trail",
					"annotation_name": "Visualization"
				}
			},
			{
				"box": {
					"id": "obj-sigma",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						340.0,
						80.0,
						36.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						262.0,
						18.0,
						36.0,
						48.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Sigma",
							"parameter_shortname": "\u03c3",
							"parameter_type": 0,
							"parameter_unitstyle": 1,
							"parameter_mmin": 1.0,
							"parameter_mmax": 30.0,
							"parameter_initial": [
								10.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Sigma: Controls divergence rate. Higher = wider, more chaotic motion"
						}
					},
					"varname": "sigma",
					"annotation": "Sigma: Controls divergence rate. Higher = wider, more chaotic motion",
					"hint": "Sigma: Controls divergence rate. Higher = wider, more chaotic motion",
					"annotation_name": "Sigma"
				}
			},
			{
				"box": {
					"id": "obj-rho",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						400.0,
						80.0,
						36.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						310.0,
						18.0,
						36.0,
						48.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rho",
							"parameter_shortname": "\u03c1",
							"parameter_type": 0,
							"parameter_unitstyle": 1,
							"parameter_mmin": 1.0,
							"parameter_mmax": 60.0,
							"parameter_initial": [
								28.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Rho: System energy. ~28 = classic butterfly. Lower converges, higher = erratic"
						}
					},
					"varname": "rho",
					"annotation": "Rho: System energy. ~28 = classic butterfly. Lower converges, higher = erratic",
					"hint": "Rho: System energy. ~28 = classic butterfly. Lower converges, higher = erratic",
					"annotation_name": "Rho"
				}
			},
			{
				"box": {
					"id": "obj-beta",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						460.0,
						80.0,
						36.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						358.0,
						18.0,
						36.0,
						48.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Beta",
							"parameter_shortname": "\u03b2",
							"parameter_type": 0,
							"parameter_unitstyle": 1,
							"parameter_mmin": 0.1,
							"parameter_mmax": 10.0,
							"parameter_initial": [
								2.667
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Beta: Vertical damping. Default 2.667 = classic attractor shape"
						}
					},
					"varname": "beta",
					"annotation": "Beta: Vertical damping. Default 2.667 = classic attractor shape",
					"hint": "Beta: Vertical damping. Default 2.667 = classic attractor shape",
					"annotation_name": "Beta"
				}
			},
			{
				"box": {
					"id": "obj-speed",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						520.0,
						80.0,
						36.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						406.0,
						18.0,
						36.0,
						48.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Speed",
							"parameter_shortname": "Spd",
							"parameter_type": 0,
							"parameter_unitstyle": 1,
							"parameter_mmin": 0.01,
							"parameter_mmax": 5.0,
							"parameter_initial": [
								1.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Speed: How fast the attractor evolves"
						}
					},
					"varname": "speed",
					"annotation": "Speed: How fast the attractor evolves",
					"hint": "Speed: How fast the attractor evolves",
					"annotation_name": "Speed"
				}
			},
			{
				"box": {
					"id": "obj-smoothing",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						580.0,
						80.0,
						36.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						454.0,
						18.0,
						36.0,
						48.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Smooth",
							"parameter_shortname": "Smo",
							"parameter_type": 0,
							"parameter_unitstyle": 1,
							"parameter_mmin": 0.0,
							"parameter_mmax": 0.99,
							"parameter_initial": [
								0.3
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Smoothing: Exponential averaging. Higher = slower, more gradual changes"
						}
					},
					"varname": "smooth",
					"annotation": "Smoothing: Exponential averaging. Higher = slower, more gradual changes",
					"hint": "Smoothing: Exponential averaging. Higher = slower, more gradual changes",
					"annotation_name": "Smoothing"
				}
			},
			{
				"box": {
					"id": "obj-map-hdr",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						200.0,
						80.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						262.0,
						70.0,
						80.0,
						12.0
					],
					"text": "Mapping",
					"fontface": 1,
					"fontsize": 8.0,
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-x-label",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						220.0,
						14.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						264.0,
						85.0,
						12.0,
						14.0
					],
					"text": "X",
					"fontface": 1,
					"fontsize": 9.0,
					"textcolor": [
						0.95,
						0.3,
						0.3,
						1.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-amount-x",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						300.0,
						330.0,
						44.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						278.0,
						84.0,
						36.0,
						15.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "X Amount",
							"parameter_shortname": "XAmt",
							"parameter_type": 0,
							"parameter_unitstyle": 5,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial": [
								100.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "X Amount: Modulation depth of X axis"
						}
					},
					"varname": "x_amount",
					"annotation": "X Amount: Modulation depth of X axis",
					"hint": "X Amount: Modulation depth of X axis",
					"annotation_name": "X Amount"
				}
			},
			{
				"box": {
					"id": "obj-mapbtn-x",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						660.0,
						220.0,
						52.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						318.0,
						83.0,
						48.0,
						16.0
					],
					"parameter_enable": 1,
					"mode": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Map X",
							"parameter_shortname": "Map X",
							"parameter_type": 2,
							"parameter_mmax": 1.0,
							"parameter_modmode": 0,
							"parameter_enum": [
								"Map X",
								"Mapping..."
							],
							"parameter_info": "Click to map X axis to a parameter. Click again to unmap"
						}
					},
					"text": "Map X",
					"texton": "Map...",
					"fontface": 1,
					"fontsize": 8.0,
					"varname": "mapbtn_0",
					"annotation": "Click to map X axis to a parameter. Click again to unmap",
					"hint": "Click to map X axis to a parameter. Click again to unmap",
					"annotation_name": "Map X"
				}
			},
			{
				"box": {
					"id": "obj-dest-x",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						240.0,
						160.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						370.0,
						85.0,
						126.0,
						14.0
					],
					"text": "---",
					"fontsize": 8.0,
					"varname": "dest_0",
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-y-label",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						270.0,
						14.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						264.0,
						105.0,
						12.0,
						14.0
					],
					"text": "Y",
					"fontface": 1,
					"fontsize": 9.0,
					"textcolor": [
						0.3,
						0.95,
						0.4,
						1.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-amount-y",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						300.0,
						380.0,
						44.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						278.0,
						104.0,
						36.0,
						15.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Y Amount",
							"parameter_shortname": "YAmt",
							"parameter_type": 0,
							"parameter_unitstyle": 5,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial": [
								100.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Y Amount: Modulation depth of Y axis"
						}
					},
					"varname": "y_amount",
					"annotation": "Y Amount: Modulation depth of Y axis",
					"hint": "Y Amount: Modulation depth of Y axis",
					"annotation_name": "Y Amount"
				}
			},
			{
				"box": {
					"id": "obj-mapbtn-y",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						660.0,
						280.0,
						52.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						318.0,
						103.0,
						48.0,
						16.0
					],
					"parameter_enable": 1,
					"mode": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Map Y",
							"parameter_shortname": "Map Y",
							"parameter_type": 2,
							"parameter_mmax": 1.0,
							"parameter_modmode": 0,
							"parameter_enum": [
								"Map Y",
								"Mapping..."
							],
							"parameter_info": "Click to map Y axis to a parameter. Click again to unmap"
						}
					},
					"text": "Map Y",
					"texton": "Map...",
					"fontface": 1,
					"fontsize": 8.0,
					"varname": "mapbtn_1",
					"annotation": "Click to map Y axis to a parameter. Click again to unmap",
					"hint": "Click to map Y axis to a parameter. Click again to unmap",
					"annotation_name": "Map Y"
				}
			},
			{
				"box": {
					"id": "obj-dest-y",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						300.0,
						160.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						370.0,
						105.0,
						126.0,
						14.0
					],
					"text": "---",
					"fontsize": 8.0,
					"varname": "dest_1",
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-z-label",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						320.0,
						14.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						264.0,
						125.0,
						12.0,
						14.0
					],
					"text": "Z",
					"fontface": 1,
					"fontsize": 9.0,
					"textcolor": [
						0.3,
						0.5,
						0.95,
						1.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-amount-z",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						300.0,
						430.0,
						44.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						278.0,
						124.0,
						36.0,
						15.0
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Z Amount",
							"parameter_shortname": "ZAmt",
							"parameter_type": 0,
							"parameter_unitstyle": 5,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial": [
								100.0
							],
							"parameter_initial_enable": 1,
							"parameter_modmode": 0,
							"parameter_info": "Z Amount: Modulation depth of Z axis"
						}
					},
					"varname": "z_amount",
					"annotation": "Z Amount: Modulation depth of Z axis",
					"hint": "Z Amount: Modulation depth of Z axis",
					"annotation_name": "Z Amount"
				}
			},
			{
				"box": {
					"id": "obj-mapbtn-z",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						660.0,
						340.0,
						52.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						318.0,
						123.0,
						48.0,
						16.0
					],
					"parameter_enable": 1,
					"mode": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Map Z",
							"parameter_shortname": "Map Z",
							"parameter_type": 2,
							"parameter_mmax": 1.0,
							"parameter_modmode": 0,
							"parameter_enum": [
								"Map Z",
								"Mapping..."
							],
							"parameter_info": "Click to map Z axis to a parameter. Click again to unmap"
						}
					},
					"text": "Map Z",
					"texton": "Map...",
					"fontface": 1,
					"fontsize": 8.0,
					"varname": "mapbtn_2",
					"annotation": "Click to map Z axis to a parameter. Click again to unmap",
					"hint": "Click to map Z axis to a parameter. Click again to unmap",
					"annotation_name": "Map Z"
				}
			},
			{
				"box": {
					"id": "obj-dest-z",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						360.0,
						160.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						370.0,
						125.0,
						126.0,
						14.0
					],
					"text": "---",
					"fontsize": 8.0,
					"varname": "dest_2",
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-param-hdr",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						400.0,
						200.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						262.0,
						152.0,
						200.0,
						12.0
					],
					"text": "Lorenz Attractor Modulation",
					"fontsize": 7.0,
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-live-thisdevice",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						30.0,
						30.0,
						100.0,
						20.0
					],
					"text": "live.thisdevice"
				}
			},
			{
				"box": {
					"id": "obj-js",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						50.0,
						250.0,
						200.0,
						20.0
					],
					"text": "js butterfly_chaos.js @autowatch 1"
				}
			},
			{
				"box": {
					"id": "obj-metro",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						50.0,
						220.0,
						100.0,
						20.0
					],
					"text": "metro 20 @active 1"
				}
			},
			{
				"box": {
					"id": "obj-unpack",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"float",
						"float",
						"float"
					],
					"patching_rect": [
						50.0,
						290.0,
						120.0,
						20.0
					],
					"text": "unpack f f f"
				}
			},
			{
				"box": {
					"id": "obj-msg-perturb",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						150.0,
						185.0,
						50.0,
						20.0
					],
					"text": "set_hz_mode $1"
				}
			},
			{
				"box": {
					"id": "obj-msg-reset",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						220.0,
						185.0,
						40.0,
						20.0
					],
					"text": "reset"
				}
			},
			{
				"box": {
					"id": "obj-msg-sigma",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						340.0,
						140.0,
						80.0,
						20.0
					],
					"text": "prepend set_sigma"
				}
			},
			{
				"box": {
					"id": "obj-msg-rho",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400.0,
						140.0,
						80.0,
						20.0
					],
					"text": "prepend set_rho"
				}
			},
			{
				"box": {
					"id": "obj-msg-beta",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460.0,
						140.0,
						80.0,
						20.0
					],
					"text": "prepend set_beta"
				}
			},
			{
				"box": {
					"id": "obj-msg-speed",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520.0,
						140.0,
						85.0,
						20.0
					],
					"text": "prepend set_speed"
				}
			},
			{
				"box": {
					"id": "obj-msg-smooth",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580.0,
						140.0,
						100.0,
						20.0
					],
					"text": "prepend set_smoothing"
				}
			},
			{
				"box": {
					"id": "obj-msg-amtx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300.0,
						355.0,
						100.0,
						20.0
					],
					"text": "prepend set_amount_x"
				}
			},
			{
				"box": {
					"id": "obj-msg-amty",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300.0,
						405.0,
						100.0,
						20.0
					],
					"text": "prepend set_amount_y"
				}
			},
			{
				"box": {
					"id": "obj-msg-amtz",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300.0,
						455.0,
						100.0,
						20.0
					],
					"text": "prepend set_amount_z"
				}
			},
			{
				"box": {
					"id": "obj-msg-mapx",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						660.0,
						200.0,
						70.0,
						20.0
					],
					"text": "start_map 0"
				}
			},
			{
				"box": {
					"id": "obj-msg-mapy",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						660.0,
						260.0,
						70.0,
						20.0
					],
					"text": "start_map 1"
				}
			},
			{
				"box": {
					"id": "obj-msg-mapz",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						660.0,
						320.0,
						70.0,
						20.0
					],
					"text": "start_map 2"
				}
			},
			{
				"box": {
					"id": "obj-midiin",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						50.0,
						500.0,
						50.0,
						20.0
					],
					"text": "midiin"
				}
			},
			{
				"box": {
					"id": "obj-midiout",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						50.0,
						530.0,
						55.0,
						20.0
					],
					"text": "midiout"
				}
			},
			{
				"box": {
					"id": "obj-panel-map",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						800.0,
						700.0,
						100.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						258.0,
						68.0,
						238.0,
						76.0
					],
					"mode": 0,
					"rounded": 4
				}
			},
			{
				"box": {
					"id": "obj-panel-bg",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						800.0,
						600.0,
						100.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						500.0,
						169.0
					],
					"mode": 0,
					"rounded": 0
				}
			},
			{
				"box": {
					"id": "obj-route-dest",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						280.0,
						70.0,
						20.0
					],
					"text": "route dest"
				}
			},
			{
				"box": {
					"id": "obj-route-slot",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						400.0,
						310.0,
						70.0,
						20.0
					],
					"text": "route 0 1 2"
				}
			},
			{
				"box": {
					"id": "obj-set-dest-x",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400.0,
						340.0,
						65.0,
						20.0
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "obj-set-dest-y",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480.0,
						340.0,
						65.0,
						20.0
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "obj-set-dest-z",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560.0,
						340.0,
						65.0,
						20.0
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "obj-print-mapx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						750.0,
						220.0,
						90.0,
						20.0
					],
					"text": "print BC_MAPX"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-metro",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-js",
						0
					],
					"destination": [
						"obj-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-js",
						1
					],
					"destination": [
						"obj-jsui",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-unpack",
						0
					],
					"destination": [
						"obj-ms-x",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-unpack",
						1
					],
					"destination": [
						"obj-ms-y",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-unpack",
						2
					],
					"destination": [
						"obj-ms-z",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-sigma",
						0
					],
					"destination": [
						"obj-msg-sigma",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-sigma",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-rho",
						0
					],
					"destination": [
						"obj-msg-rho",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-rho",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-beta",
						0
					],
					"destination": [
						"obj-msg-beta",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-beta",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-speed",
						0
					],
					"destination": [
						"obj-msg-speed",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-speed",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-smoothing",
						0
					],
					"destination": [
						"obj-msg-smooth",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-smooth",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-perturb-btn",
						0
					],
					"destination": [
						"obj-msg-perturb",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-perturb",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-reset-btn",
						0
					],
					"destination": [
						"obj-msg-reset",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-reset",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-amount-x",
						0
					],
					"destination": [
						"obj-msg-amtx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-amtx",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-amount-y",
						0
					],
					"destination": [
						"obj-msg-amty",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-amty",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-amount-z",
						0
					],
					"destination": [
						"obj-msg-amtz",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-amtz",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-mapx",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-mapy",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-msg-mapz",
						0
					],
					"destination": [
						"obj-js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-midiin",
						0
					],
					"destination": [
						"obj-midiout",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-js",
						2
					],
					"destination": [
						"obj-route-dest",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-route-dest",
						0
					],
					"destination": [
						"obj-route-slot",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-route-slot",
						0
					],
					"destination": [
						"obj-set-dest-x",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-route-slot",
						1
					],
					"destination": [
						"obj-set-dest-y",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-route-slot",
						2
					],
					"destination": [
						"obj-set-dest-z",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-set-dest-x",
						0
					],
					"destination": [
						"obj-dest-x",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-set-dest-y",
						0
					],
					"destination": [
						"obj-dest-y",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-set-dest-z",
						0
					],
					"destination": [
						"obj-dest-z",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-mapbtn-x",
						0
					],
					"destination": [
						"obj-print-mapx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-mapbtn-x",
						0
					],
					"destination": [
						"obj-msg-mapx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-mapbtn-y",
						0
					],
					"destination": [
						"obj-msg-mapy",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-mapbtn-z",
						0
					],
					"destination": [
						"obj-msg-mapz",
						0
					]
				}
			}
		],
		"parameters": {
			"obj-sigma": [
				"Sigma",
				"\u03c3",
				0
			],
			"obj-rho": [
				"Rho",
				"\u03c1",
				0
			],
			"obj-beta": [
				"Beta",
				"\u03b2",
				0
			],
			"obj-speed": [
				"Speed",
				"Spd",
				0
			],
			"obj-smoothing": [
				"Smooth",
				"Smo",
				0
			],
			"obj-amount-x": [
				"X Amount",
				"XAmt",
				0
			],
			"obj-amount-y": [
				"Y Amount",
				"YAmt",
				0
			],
			"obj-amount-z": [
				"Z Amount",
				"ZAmt",
				0
			],
			"obj-mapbtn-x": [
				"Map X",
				"Map X",
				0
			],
			"obj-mapbtn-y": [
				"Map Y",
				"Map Y",
				0
			],
			"obj-mapbtn-z": [
				"Map Z",
				"Map Z",
				0
			],
			"obj-perturb-btn": [
				"Hz Mode",
				"Hz",
				0
			],
			"obj-reset-btn": [
				"Reset",
				"Reset",
				0
			]
		},
		"dependency_cache": [
			{
				"name": "butterfly_chaos.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			},
			{
				"name": "butterfly_vis.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			}
		],
		"project": {
			"version": 1,
			"creationdate": 3590052786,
			"modificationdate": 3590052786,
			"viewrect": [
				0.0,
				0.0,
				300.0,
				500.0
			],
			"autoorganize": 1,
			"hideprojectwindow": 1,
			"showdependencies": 1,
			"autolocalize": 0,
			"contents": {
				"patchers": {}
			},
			"layout": {},
			"searchpath": {},
			"detailsvisible": 0,
			"amxdtype": 1835887981,
			"readonly": 0,
			"devpathtype": 0,
			"devpath": ".",
			"sortmode": 0,
			"viewmode": 0,
			"includepackages": 0
		},
		"latency": 0,
		"is_mpe": 0,
		"external_mpe_tuning_enabled": 0,
		"minimum_live_version": "",
		"minimum_max_version": "",
		"platform_compatibility": 0,
		"autosave": 0
	}
}