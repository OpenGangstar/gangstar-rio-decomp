/* _ZN13Update2DebugsC1EPN6glitch7IDeviceE
 * Update2Debugs::Update2Debugs(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18450
 * Address: 0x003a2fb0  Size: 0x518
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Update2Debugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18450
 * Status: analysis listing
 */

003a2fb0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE>:
  3a2fb0:	e92d4070 	push	{r4, r5, r6, lr}
  3a2fb4:	e59f53f0 	ldr	r5, [pc, #1008]	; 3a33ac <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x3fc>
  3a2fb8:	e1a04000 	mov	r4, r0
  3a2fbc:	e1a06001 	mov	r6, r1
  3a2fc0:	eb15ae7b 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a2fc4:	e59f03e4 	ldr	r0, [pc, #996]	; 3a33b0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x400>
  3a2fc8:	e08f5005 	add	r5, pc, r5
  3a2fcc:	e59f13e0 	ldr	r1, [pc, #992]	; 3a33b4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x404>
  3a2fd0:	e3a0c000 	mov	ip, #0	; 0x0
  3a2fd4:	e3a03001 	mov	r3, #1	; 0x1
  3a2fd8:	e7950000 	ldr	r0, [r5, r0]
  3a2fdc:	e3a02007 	mov	r2, #7	; 0x7
  3a2fe0:	e5c4c05b 	strb	ip, [r4, #91]
  3a2fe4:	e08f1001 	add	r1, pc, r1
  3a2fe8:	e5c4c058 	strb	ip, [r4, #88]
  3a2fec:	e2800008 	add	r0, r0, #8	; 0x8
  3a2ff0:	e5c4305a 	strb	r3, [r4, #90]
  3a2ff4:	e5c43059 	strb	r3, [r4, #89]
  3a2ff8:	e5840000 	str	r0, [r4]
  3a2ffc:	e2840040 	add	r0, r4, #64	; 0x40
  3a3000:	e5846054 	str	r6, [r4, #84]
  3a3004:	eb23335f 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a3008:	e59f13a8 	ldr	r1, [pc, #936]	; 3a33b8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x408>
  3a300c:	e1a00004 	mov	r0, r4
  3a3010:	e08f1001 	add	r1, pc, r1
  3a3014:	ebffa301 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3018:	e59f139c 	ldr	r1, [pc, #924]	; 3a33bc <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x40c>
  3a301c:	e1a00004 	mov	r0, r4
  3a3020:	e2842059 	add	r2, r4, #89	; 0x59
  3a3024:	e08f1001 	add	r1, pc, r1
  3a3028:	ebffa259 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a302c:	e59f138c 	ldr	r1, [pc, #908]	; 3a33c0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x410>
  3a3030:	e1a00004 	mov	r0, r4
  3a3034:	e284205a 	add	r2, r4, #90	; 0x5a
  3a3038:	e08f1001 	add	r1, pc, r1
  3a303c:	ebffa254 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3040:	e59f337c 	ldr	r3, [pc, #892]	; 3a33c4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x414>
  3a3044:	e59f137c 	ldr	r1, [pc, #892]	; 3a33c8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x418>
  3a3048:	e1a00004 	mov	r0, r4
  3a304c:	e7952003 	ldr	r2, [r5, r3]
  3a3050:	e08f1001 	add	r1, pc, r1
  3a3054:	ebffa21b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a3058:	e594303c 	ldr	r3, [r4, #60]
  3a305c:	e59f1368 	ldr	r1, [pc, #872]	; 3a33cc <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x41c>
  3a3060:	e1a00004 	mov	r0, r4
  3a3064:	e593301c 	ldr	r3, [r3, #28]
  3a3068:	e08f1001 	add	r1, pc, r1
  3a306c:	e584303c 	str	r3, [r4, #60]
  3a3070:	ebffa2ea 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3074:	e59f3354 	ldr	r3, [pc, #852]	; 3a33d0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x420>
  3a3078:	e59f1354 	ldr	r1, [pc, #852]	; 3a33d4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x424>
  3a307c:	e1a00004 	mov	r0, r4
  3a3080:	e7952003 	ldr	r2, [r5, r3]
  3a3084:	e08f1001 	add	r1, pc, r1
  3a3088:	ebffa1db 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a308c:	e59f3344 	ldr	r3, [pc, #836]	; 3a33d8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x428>
  3a3090:	e59f1344 	ldr	r1, [pc, #836]	; 3a33dc <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x42c>
  3a3094:	e1a00004 	mov	r0, r4
  3a3098:	e7952003 	ldr	r2, [r5, r3]
  3a309c:	e08f1001 	add	r1, pc, r1
  3a30a0:	ebffa1d5 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a30a4:	e59f3334 	ldr	r3, [pc, #820]	; 3a33e0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x430>
  3a30a8:	e59f1334 	ldr	r1, [pc, #820]	; 3a33e4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x434>
  3a30ac:	e1a00004 	mov	r0, r4
  3a30b0:	e7952003 	ldr	r2, [r5, r3]
  3a30b4:	e08f1001 	add	r1, pc, r1
  3a30b8:	ebffa1cf 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a30bc:	e59f3324 	ldr	r3, [pc, #804]	; 3a33e8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x438>
  3a30c0:	e59f1324 	ldr	r1, [pc, #804]	; 3a33ec <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x43c>
  3a30c4:	e1a00004 	mov	r0, r4
  3a30c8:	e7952003 	ldr	r2, [r5, r3]
  3a30cc:	e08f1001 	add	r1, pc, r1
  3a30d0:	ebffa1c9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a30d4:	e59f3314 	ldr	r3, [pc, #788]	; 3a33f0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x440>
  3a30d8:	e59f1314 	ldr	r1, [pc, #788]	; 3a33f4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x444>
  3a30dc:	e1a00004 	mov	r0, r4
  3a30e0:	e7952003 	ldr	r2, [r5, r3]
  3a30e4:	e08f1001 	add	r1, pc, r1
  3a30e8:	ebffa1c3 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a30ec:	e59f3304 	ldr	r3, [pc, #772]	; 3a33f8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x448>
  3a30f0:	e59f1304 	ldr	r1, [pc, #772]	; 3a33fc <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x44c>
  3a30f4:	e1a00004 	mov	r0, r4
  3a30f8:	e7952003 	ldr	r2, [r5, r3]
  3a30fc:	e08f1001 	add	r1, pc, r1
  3a3100:	ebffa1bd 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3104:	e59f32f4 	ldr	r3, [pc, #756]	; 3a3400 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x450>
  3a3108:	e59f12f4 	ldr	r1, [pc, #756]	; 3a3404 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x454>
  3a310c:	e1a00004 	mov	r0, r4
  3a3110:	e7952003 	ldr	r2, [r5, r3]
  3a3114:	e08f1001 	add	r1, pc, r1
  3a3118:	ebffa1b7 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a311c:	e59f32e4 	ldr	r3, [pc, #740]	; 3a3408 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x458>
  3a3120:	e59f12e4 	ldr	r1, [pc, #740]	; 3a340c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x45c>
  3a3124:	e1a00004 	mov	r0, r4
  3a3128:	e7952003 	ldr	r2, [r5, r3]
  3a312c:	e08f1001 	add	r1, pc, r1
  3a3130:	ebffa1b1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3134:	e59f32d4 	ldr	r3, [pc, #724]	; 3a3410 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x460>
  3a3138:	e59f12d4 	ldr	r1, [pc, #724]	; 3a3414 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x464>
  3a313c:	e1a00004 	mov	r0, r4
  3a3140:	e7952003 	ldr	r2, [r5, r3]
  3a3144:	e08f1001 	add	r1, pc, r1
  3a3148:	ebffa1ab 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a314c:	e59f32c4 	ldr	r3, [pc, #708]	; 3a3418 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x468>
  3a3150:	e59f12c4 	ldr	r1, [pc, #708]	; 3a341c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x46c>
  3a3154:	e1a00004 	mov	r0, r4
  3a3158:	e7952003 	ldr	r2, [r5, r3]
  3a315c:	e08f1001 	add	r1, pc, r1
  3a3160:	ebffa1a5 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3164:	e59f12b4 	ldr	r1, [pc, #692]	; 3a3420 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x470>
  3a3168:	e1a00004 	mov	r0, r4
  3a316c:	e08f1001 	add	r1, pc, r1
  3a3170:	ebffa2aa 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3174:	e59f32a8 	ldr	r3, [pc, #680]	; 3a3424 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x474>
  3a3178:	e59f12a8 	ldr	r1, [pc, #680]	; 3a3428 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x478>
  3a317c:	e1a00004 	mov	r0, r4
  3a3180:	e7952003 	ldr	r2, [r5, r3]
  3a3184:	e08f1001 	add	r1, pc, r1
  3a3188:	ebffa19b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a318c:	e59f3298 	ldr	r3, [pc, #664]	; 3a342c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x47c>
  3a3190:	e59f1298 	ldr	r1, [pc, #664]	; 3a3430 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x480>
  3a3194:	e1a00004 	mov	r0, r4
  3a3198:	e7952003 	ldr	r2, [r5, r3]
  3a319c:	e08f1001 	add	r1, pc, r1
  3a31a0:	ebffa195 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a31a4:	e59f3288 	ldr	r3, [pc, #648]	; 3a3434 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x484>
  3a31a8:	e59f1288 	ldr	r1, [pc, #648]	; 3a3438 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x488>
  3a31ac:	e1a00004 	mov	r0, r4
  3a31b0:	e7952003 	ldr	r2, [r5, r3]
  3a31b4:	e08f1001 	add	r1, pc, r1
  3a31b8:	ebffa18f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a31bc:	e59f3278 	ldr	r3, [pc, #632]	; 3a343c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x48c>
  3a31c0:	e59f1278 	ldr	r1, [pc, #632]	; 3a3440 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x490>
  3a31c4:	e1a00004 	mov	r0, r4
  3a31c8:	e7952003 	ldr	r2, [r5, r3]
  3a31cc:	e08f1001 	add	r1, pc, r1
  3a31d0:	ebffa189 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a31d4:	e594303c 	ldr	r3, [r4, #60]
  3a31d8:	e59f1264 	ldr	r1, [pc, #612]	; 3a3444 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x494>
  3a31dc:	e1a00004 	mov	r0, r4
  3a31e0:	e593301c 	ldr	r3, [r3, #28]
  3a31e4:	e08f1001 	add	r1, pc, r1
  3a31e8:	e584303c 	str	r3, [r4, #60]
  3a31ec:	ebffa28b 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a31f0:	e59f3250 	ldr	r3, [pc, #592]	; 3a3448 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x498>
  3a31f4:	e59f1250 	ldr	r1, [pc, #592]	; 3a344c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x49c>
  3a31f8:	e1a00004 	mov	r0, r4
  3a31fc:	e7952003 	ldr	r2, [r5, r3]
  3a3200:	e08f1001 	add	r1, pc, r1
  3a3204:	ebffa17c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3208:	e59f3240 	ldr	r3, [pc, #576]	; 3a3450 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4a0>
  3a320c:	e59f1240 	ldr	r1, [pc, #576]	; 3a3454 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4a4>
  3a3210:	e1a00004 	mov	r0, r4
  3a3214:	e7952003 	ldr	r2, [r5, r3]
  3a3218:	e08f1001 	add	r1, pc, r1
  3a321c:	ebffa176 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3220:	e59f3230 	ldr	r3, [pc, #560]	; 3a3458 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4a8>
  3a3224:	e59f1230 	ldr	r1, [pc, #560]	; 3a345c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4ac>
  3a3228:	e1a00004 	mov	r0, r4
  3a322c:	e7952003 	ldr	r2, [r5, r3]
  3a3230:	e08f1001 	add	r1, pc, r1
  3a3234:	ebffa170 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3238:	e59f3220 	ldr	r3, [pc, #544]	; 3a3460 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4b0>
  3a323c:	e59f1220 	ldr	r1, [pc, #544]	; 3a3464 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4b4>
  3a3240:	e1a00004 	mov	r0, r4
  3a3244:	e7952003 	ldr	r2, [r5, r3]
  3a3248:	e08f1001 	add	r1, pc, r1
  3a324c:	ebffa16a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3250:	e59f3210 	ldr	r3, [pc, #528]	; 3a3468 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4b8>
  3a3254:	e59f1210 	ldr	r1, [pc, #528]	; 3a346c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4bc>
  3a3258:	e1a00004 	mov	r0, r4
  3a325c:	e7952003 	ldr	r2, [r5, r3]
  3a3260:	e08f1001 	add	r1, pc, r1
  3a3264:	ebffa164 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3268:	e59f3200 	ldr	r3, [pc, #512]	; 3a3470 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4c0>
  3a326c:	e59f1200 	ldr	r1, [pc, #512]	; 3a3474 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4c4>
  3a3270:	e1a00004 	mov	r0, r4
  3a3274:	e7952003 	ldr	r2, [r5, r3]
  3a3278:	e08f1001 	add	r1, pc, r1
  3a327c:	ebffa15e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3280:	e59f31f0 	ldr	r3, [pc, #496]	; 3a3478 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4c8>
  3a3284:	e59f11f0 	ldr	r1, [pc, #496]	; 3a347c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4cc>
  3a3288:	e1a00004 	mov	r0, r4
  3a328c:	e7952003 	ldr	r2, [r5, r3]
  3a3290:	e08f1001 	add	r1, pc, r1
  3a3294:	ebffa158 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3298:	e59f31e0 	ldr	r3, [pc, #480]	; 3a3480 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4d0>
  3a329c:	e59f11e0 	ldr	r1, [pc, #480]	; 3a3484 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4d4>
  3a32a0:	e1a00004 	mov	r0, r4
  3a32a4:	e7952003 	ldr	r2, [r5, r3]
  3a32a8:	e08f1001 	add	r1, pc, r1
  3a32ac:	ebffa152 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a32b0:	e59f31d0 	ldr	r3, [pc, #464]	; 3a3488 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4d8>
  3a32b4:	e59f11d0 	ldr	r1, [pc, #464]	; 3a348c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4dc>
  3a32b8:	e1a00004 	mov	r0, r4
  3a32bc:	e7952003 	ldr	r2, [r5, r3]
  3a32c0:	e08f1001 	add	r1, pc, r1
  3a32c4:	ebffa14c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a32c8:	e59f31c0 	ldr	r3, [pc, #448]	; 3a3490 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4e0>
  3a32cc:	e59f11c0 	ldr	r1, [pc, #448]	; 3a3494 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4e4>
  3a32d0:	e1a00004 	mov	r0, r4
  3a32d4:	e7952003 	ldr	r2, [r5, r3]
  3a32d8:	e08f1001 	add	r1, pc, r1
  3a32dc:	ebffa146 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a32e0:	e594303c 	ldr	r3, [r4, #60]
  3a32e4:	e59f11ac 	ldr	r1, [pc, #428]	; 3a3498 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4e8>
  3a32e8:	e1a00004 	mov	r0, r4
  3a32ec:	e593301c 	ldr	r3, [r3, #28]
  3a32f0:	e08f1001 	add	r1, pc, r1
  3a32f4:	e584303c 	str	r3, [r4, #60]
  3a32f8:	ebffa248 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a32fc:	e59f3198 	ldr	r3, [pc, #408]	; 3a349c <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4ec>
  3a3300:	e59f1198 	ldr	r1, [pc, #408]	; 3a34a0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4f0>
  3a3304:	e1a00004 	mov	r0, r4
  3a3308:	e7952003 	ldr	r2, [r5, r3]
  3a330c:	e08f1001 	add	r1, pc, r1
  3a3310:	ebffa139 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3314:	e59f3188 	ldr	r3, [pc, #392]	; 3a34a4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4f4>
  3a3318:	e59f1188 	ldr	r1, [pc, #392]	; 3a34a8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4f8>
  3a331c:	e1a00004 	mov	r0, r4
  3a3320:	e7952003 	ldr	r2, [r5, r3]
  3a3324:	e08f1001 	add	r1, pc, r1
  3a3328:	ebffa133 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a332c:	e594303c 	ldr	r3, [r4, #60]
  3a3330:	e59f1174 	ldr	r1, [pc, #372]	; 3a34ac <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x4fc>
  3a3334:	e1a00004 	mov	r0, r4
  3a3338:	e593301c 	ldr	r3, [r3, #28]
  3a333c:	e08f1001 	add	r1, pc, r1
  3a3340:	e584303c 	str	r3, [r4, #60]
  3a3344:	e593301c 	ldr	r3, [r3, #28]
  3a3348:	e584303c 	str	r3, [r4, #60]
  3a334c:	ebffa233 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3350:	e59f3158 	ldr	r3, [pc, #344]	; 3a34b0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x500>
  3a3354:	e59f1158 	ldr	r1, [pc, #344]	; 3a34b4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x504>
  3a3358:	e1a00004 	mov	r0, r4
  3a335c:	e7952003 	ldr	r2, [r5, r3]
  3a3360:	e08f1001 	add	r1, pc, r1
  3a3364:	ebffa124 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3368:	e59f3148 	ldr	r3, [pc, #328]	; 3a34b8 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x508>
  3a336c:	e59f1148 	ldr	r1, [pc, #328]	; 3a34bc <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x50c>
  3a3370:	e1a00004 	mov	r0, r4
  3a3374:	e7952003 	ldr	r2, [r5, r3]
  3a3378:	e08f1001 	add	r1, pc, r1
  3a337c:	ebffa11e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3380:	e59f3138 	ldr	r3, [pc, #312]	; 3a34c0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x510>
  3a3384:	e59f1138 	ldr	r1, [pc, #312]	; 3a34c4 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE+0x514>
  3a3388:	e1a00004 	mov	r0, r4
  3a338c:	e7952003 	ldr	r2, [r5, r3]
  3a3390:	e08f1001 	add	r1, pc, r1
  3a3394:	ebffa118 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3398:	e594303c 	ldr	r3, [r4, #60]
  3a339c:	e1a00004 	mov	r0, r4
  3a33a0:	e593301c 	ldr	r3, [r3, #28]
  3a33a4:	e584303c 	str	r3, [r4, #60]
  3a33a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a33ac:	00ae24dc 	.word	0x00ae24dc
  3a33b0:	000028a0 	.word	0x000028a0
  3a33b4:	0098885c 	.word	0x0098885c
  3a33b8:	00988838 	.word	0x00988838
  3a33bc:	00988834 	.word	0x00988834
  3a33c0:	00988830 	.word	0x00988830
  3a33c4:	00003e14 	.word	0x00003e14
  3a33c8:	0098882c 	.word	0x0098882c
  3a33cc:	00988824 	.word	0x00988824
  3a33d0:	00000910 	.word	0x00000910
  3a33d4:	00988818 	.word	0x00988818
  3a33d8:	00002d18 	.word	0x00002d18
  3a33dc:	0098880c 	.word	0x0098880c
  3a33e0:	000033f8 	.word	0x000033f8
  3a33e4:	00988800 	.word	0x00988800
  3a33e8:	000045d4 	.word	0x000045d4
  3a33ec:	009887f4 	.word	0x009887f4
  3a33f0:	000047b8 	.word	0x000047b8
  3a33f4:	009887f0 	.word	0x009887f0
  3a33f8:	00004354 	.word	0x00004354
  3a33fc:	009887ec 	.word	0x009887ec
  3a3400:	000046bc 	.word	0x000046bc
  3a3404:	009887e0 	.word	0x009887e0
  3a3408:	000014d8 	.word	0x000014d8
  3a340c:	009887d8 	.word	0x009887d8
  3a3410:	0000357c 	.word	0x0000357c
  3a3414:	009887d0 	.word	0x009887d0
  3a3418:	00004520 	.word	0x00004520
  3a341c:	009887c0 	.word	0x009887c0
  3a3420:	009887c0 	.word	0x009887c0
  3a3424:	000010c8 	.word	0x000010c8
  3a3428:	009887c0 	.word	0x009887c0
  3a342c:	00001f34 	.word	0x00001f34
  3a3430:	009887cc 	.word	0x009887cc
  3a3434:	00003824 	.word	0x00003824
  3a3438:	009887d0 	.word	0x009887d0
  3a343c:	00004668 	.word	0x00004668
  3a3440:	009887dc 	.word	0x009887dc
  3a3444:	009887e0 	.word	0x009887e0
  3a3448:	000027b4 	.word	0x000027b4
  3a344c:	009887d4 	.word	0x009887d4
  3a3450:	00000b9c 	.word	0x00000b9c
  3a3454:	009887cc 	.word	0x009887cc
  3a3458:	00002d08 	.word	0x00002d08
  3a345c:	009887c8 	.word	0x009887c8
  3a3460:	000036f8 	.word	0x000036f8
  3a3464:	009887c4 	.word	0x009887c4
  3a3468:	0000191c 	.word	0x0000191c
  3a346c:	009887c0 	.word	0x009887c0
  3a3470:	00003fac 	.word	0x00003fac
  3a3474:	009887b4 	.word	0x009887b4
  3a3478:	000031b0 	.word	0x000031b0
  3a347c:	009887a8 	.word	0x009887a8
  3a3480:	00001dbc 	.word	0x00001dbc
  3a3484:	0098879c 	.word	0x0098879c
  3a3488:	00001c40 	.word	0x00001c40
  3a348c:	00988794 	.word	0x00988794
  3a3490:	00002fa8 	.word	0x00002fa8
  3a3494:	00988788 	.word	0x00988788
  3a3498:	0098877c 	.word	0x0098877c
  3a349c:	00002a84 	.word	0x00002a84
  3a34a0:	00988770 	.word	0x00988770
  3a34a4:	0000160c 	.word	0x0000160c
  3a34a8:	00988770 	.word	0x00988770
  3a34ac:	0098878c 	.word	0x0098878c
  3a34b0:	000040f8 	.word	0x000040f8
  3a34b4:	00988778 	.word	0x00988778
  3a34b8:	00004568 	.word	0x00004568
  3a34bc:	00988774 	.word	0x00988774
  3a34c0:	00002250 	.word	0x00002250
  3a34c4:	0098876c 	.word	0x0098876c
