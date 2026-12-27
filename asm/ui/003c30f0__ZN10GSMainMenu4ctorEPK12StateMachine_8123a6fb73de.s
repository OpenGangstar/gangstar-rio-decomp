/* _ZN10GSMainMenu4ctorEPK12StateMachine
 * GSMainMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7037
 * Address: 0x003c30f0  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7037
 * Status: analysis listing
 */

003c30f0 <_ZN10GSMainMenu4ctorEPK12StateMachine>:
  3c30f0:	e92d4030 	push	{r4, r5, lr}
  3c30f4:	e59f4118 	ldr	r4, [pc, #280]	; 3c3214 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x124>
  3c30f8:	e59f3118 	ldr	r3, [pc, #280]	; 3c3218 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x128>
  3c30fc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c3100:	e08f4004 	add	r4, pc, r4
  3c3104:	e7943003 	ldr	r3, [r4, r3]
  3c3108:	e5930000 	ldr	r0, [r3]
  3c310c:	eb05b121 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c3110:	e59f3104 	ldr	r3, [pc, #260]	; 3c321c <_ZN10GSMainMenu4ctorEPK12StateMachine+0x12c>
  3c3114:	e3a01000 	mov	r1, #0	; 0x0
  3c3118:	e7945003 	ldr	r5, [r4, r3]
  3c311c:	e5950000 	ldr	r0, [r5]
  3c3120:	ebff578c 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c3124:	e5950000 	ldr	r0, [r5]
  3c3128:	e3a01001 	mov	r1, #1	; 0x1
  3c312c:	ebff5789 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c3130:	ebff36ba 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c3134:	e3e02000 	mvn	r2, #0	; 0x0
  3c3138:	e1a03002 	mov	r3, r2
  3c313c:	e3a01000 	mov	r1, #0	; 0x0
  3c3140:	eb064f92 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c3144:	ebff36b5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c3148:	e59f10d0 	ldr	r1, [pc, #208]	; 3c3220 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x130>
  3c314c:	e3a02000 	mov	r2, #0	; 0x0
  3c3150:	e08f1001 	add	r1, pc, r1
  3c3154:	eb064d76 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c3158:	e59f30c4 	ldr	r3, [pc, #196]	; 3c3224 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x134>
  3c315c:	e7943003 	ldr	r3, [r4, r3]
  3c3160:	e3500000 	cmp	r0, #0	; 0x0
  3c3164:	e1a05000 	mov	r5, r0
  3c3168:	e5830000 	str	r0, [r3]
  3c316c:	0a000003 	beq	3c3180 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x90>
  3c3170:	eb030145 	bl	48368c <_ZN6Script3runEv>
  3c3174:	e1a00005 	mov	r0, r5
  3c3178:	e3a01000 	mov	r1, #0	; 0x0
  3c317c:	eb03002c 	bl	483234 <_ZN6Script6updateEi>
  3c3180:	e59f30a0 	ldr	r3, [pc, #160]	; 3c3228 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x138>
  3c3184:	e3a05001 	mov	r5, #1	; 0x1
  3c3188:	e7943003 	ldr	r3, [r4, r3]
  3c318c:	e5c35000 	strb	r5, [r3]
  3c3190:	ebff1e58 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3194:	eb017f0f 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c3198:	ebff1e56 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c319c:	eb017f2f 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c31a0:	e59f3084 	ldr	r3, [pc, #132]	; 3c322c <_ZN10GSMainMenu4ctorEPK12StateMachine+0x13c>
  3c31a4:	e7943003 	ldr	r3, [r4, r3]
  3c31a8:	e5c35000 	strb	r5, [r3]
  3c31ac:	eb04f8fc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c31b0:	eeb77a00 	fconsts	s14, #112
  3c31b4:	e3a03000 	mov	r3, #0	; 0x0
  3c31b8:	eddf7a12 	flds	s15, [pc, #72]
  3c31bc:	eddf6a12 	flds	s13, [pc, #72]
  3c31c0:	e5c03037 	strb	r3, [r0, #55]
  3c31c4:	edcd6a07 	fsts	s13, [sp, #28]
  3c31c8:	edcd7a02 	fsts	s15, [sp, #8]
  3c31cc:	eddf6a0f 	flds	s13, [pc, #60]
  3c31d0:	edcd7a09 	fsts	s15, [sp, #36]
  3c31d4:	edcd6a08 	fsts	s13, [sp, #32]
  3c31d8:	edcd7a04 	fsts	s15, [sp, #16]
  3c31dc:	edcd7a06 	fsts	s15, [sp, #24]
  3c31e0:	edcd7a01 	fsts	s15, [sp, #4]
  3c31e4:	ed8d7a03 	fsts	s14, [sp, #12]
  3c31e8:	ed8d7a05 	fsts	s14, [sp, #20]
  3c31ec:	ebff36cf 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c31f0:	e28d101c 	add	r1, sp, #28	; 0x1c
  3c31f4:	e28d2010 	add	r2, sp, #16	; 0x10
  3c31f8:	e28d3004 	add	r3, sp, #4	; 0x4
  3c31fc:	eb05fa8f 	bl	541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  3c3200:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c3204:	e8bd8030 	pop	{r4, r5, pc}
  3c3208:	00000000 	.word	0x00000000
  3c320c:	c9742400 	.word	0xc9742400
  3c3210:	49742400 	.word	0x49742400
  3c3214:	00ac23a4 	.word	0x00ac23a4
  3c3218:	00000654 	.word	0x00000654
  3c321c:	000047e0 	.word	0x000047e0
  3c3220:	0096a66c 	.word	0x0096a66c
  3c3224:	000019d4 	.word	0x000019d4
  3c3228:	00000e50 	.word	0x00000e50
  3c322c:	0000469c 	.word	0x0000469c
