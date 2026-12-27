/* _ZN14ScriptCommands9CineStart6updateEi
 * ScriptCommands::CineStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2368
 * Address: 0x006049b0  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2368
 * Status: analysis listing
 */

006049b0 <_ZN14ScriptCommands9CineStart6updateEi>:
  6049b0:	e92d4070 	push	{r4, r5, r6, lr}
  6049b4:	e1a05000 	mov	r5, r0
  6049b8:	eb000059 	bl	604b24 <_ZN14ScriptCommands9CineStart17canStartCinematicEv>
  6049bc:	e59f4074 	ldr	r4, [pc, #116]	; 604a38 <_ZN14ScriptCommands9CineStart6updateEi+0x88>
  6049c0:	e08f4004 	add	r4, pc, r4
  6049c4:	e3500000 	cmp	r0, #0	; 0x0
  6049c8:	08bd8070 	popeq	{r4, r5, r6, pc}
  6049cc:	e59f3068 	ldr	r3, [pc, #104]	; 604a3c <_ZN14ScriptCommands9CineStart6updateEi+0x8c>
  6049d0:	e3a01000 	mov	r1, #0	; 0x0
  6049d4:	e7940003 	ldr	r0, [r4, r3]
  6049d8:	e59f3060 	ldr	r3, [pc, #96]	; 604a40 <_ZN14ScriptCommands9CineStart6updateEi+0x90>
  6049dc:	e7942003 	ldr	r2, [r4, r3]
  6049e0:	e59f305c 	ldr	r3, [pc, #92]	; 604a44 <_ZN14ScriptCommands9CineStart6updateEi+0x94>
  6049e4:	e7943003 	ldr	r3, [r4, r3]
  6049e8:	ebff66b7 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  6049ec:	ebffd6e4 	bl	5fa584 <_Z23checkVehicleForQuickFixv>
  6049f0:	e59f3050 	ldr	r3, [pc, #80]	; 604a48 <_ZN14ScriptCommands9CineStart6updateEi+0x98>
  6049f4:	e7943003 	ldr	r3, [r4, r3]
  6049f8:	e5d33000 	ldrb	r3, [r3]
  6049fc:	e3530000 	cmp	r3, #0	; 0x0
  604a00:	1a000007 	bne	604a24 <_ZN14ScriptCommands9CineStart6updateEi+0x74>
  604a04:	ebf63085 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604a08:	e3a01001 	mov	r1, #1	; 0x1
  604a0c:	ebfd4802 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  604a10:	e5952004 	ldr	r2, [r5, #4]
  604a14:	e3a03001 	mov	r3, #1	; 0x1
  604a18:	e1a00003 	mov	r0, r3
  604a1c:	e5c23028 	strb	r3, [r2, #40]
  604a20:	e8bd8070 	pop	{r4, r5, r6, pc}
  604a24:	e59f0020 	ldr	r0, [pc, #32]	; 604a4c <_ZN14ScriptCommands9CineStart6updateEi+0x9c>
  604a28:	e1a01005 	mov	r1, r5
  604a2c:	e08f0000 	add	r0, pc, r0
  604a30:	eb0c0134 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  604a34:	eafffff2 	b	604a04 <_ZN14ScriptCommands9CineStart6updateEi+0x54>
  604a38:	00880ae4 	.word	0x00880ae4
  604a3c:	00003600 	.word	0x00003600
  604a40:	0000103c 	.word	0x0000103c
  604a44:	00003b44 	.word	0x00003b44
  604a48:	000044e4 	.word	0x000044e4
  604a4c:	0074f4b4 	.word	0x0074f4b4
