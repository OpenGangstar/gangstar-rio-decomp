/* _ZN14ScriptCommands8CineStop5setupEv
 * ScriptCommands::CineStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19905
 * Address: 0x00604c0c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19905
 * Status: analysis listing
 */

00604c0c <_ZN14ScriptCommands8CineStop5setupEv>:
  604c0c:	e92d4070 	push	{r4, r5, r6, lr}
  604c10:	e1a05000 	mov	r5, r0
  604c14:	ebf63001 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604c18:	e59f4088 	ldr	r4, [pc, #136]	; 604ca8 <_ZN14ScriptCommands8CineStop5setupEv+0x9c>
  604c1c:	e08f4004 	add	r4, pc, r4
  604c20:	e590300c 	ldr	r3, [r0, #12]
  604c24:	e3530002 	cmp	r3, #2	; 0x2
  604c28:	0a000017 	beq	604c8c <_ZN14ScriptCommands8CineStop5setupEv+0x80>
  604c2c:	e59f3078 	ldr	r3, [pc, #120]	; 604cac <_ZN14ScriptCommands8CineStop5setupEv+0xa0>
  604c30:	e3a01078 	mov	r1, #120	; 0x78
  604c34:	e3a02000 	mov	r2, #0	; 0x0
  604c38:	e7945003 	ldr	r5, [r4, r3]
  604c3c:	e5953000 	ldr	r3, [r5]
  604c40:	e1a00003 	mov	r0, r3
  604c44:	e5933000 	ldr	r3, [r3]
  604c48:	e1a0e00f 	mov	lr, pc
  604c4c:	e593f028 	ldr	pc, [r3, #40]
  604c50:	e5950000 	ldr	r0, [r5]
  604c54:	ebfe3c40 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  604c58:	e3500000 	cmp	r0, #0	; 0x0
  604c5c:	0a000001 	beq	604c68 <_ZN14ScriptCommands8CineStop5setupEv+0x5c>
  604c60:	e5950000 	ldr	r0, [r5]
  604c64:	ebfac44e 	bl	4b5da4 <_ZN6Player9clearGotoEv>
  604c68:	e59f3040 	ldr	r3, [pc, #64]	; 604cb0 <_ZN14ScriptCommands8CineStop5setupEv+0xa4>
  604c6c:	e3a01000 	mov	r1, #0	; 0x0
  604c70:	e7940003 	ldr	r0, [r4, r3]
  604c74:	e59f3038 	ldr	r3, [pc, #56]	; 604cb4 <_ZN14ScriptCommands8CineStop5setupEv+0xa8>
  604c78:	e7942003 	ldr	r2, [r4, r3]
  604c7c:	e59f3034 	ldr	r3, [pc, #52]	; 604cb8 <_ZN14ScriptCommands8CineStop5setupEv+0xac>
  604c80:	e7943003 	ldr	r3, [r4, r3]
  604c84:	e8bd4070 	pop	{r4, r5, r6, lr}
  604c88:	eaff660f 	b	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  604c8c:	e5953004 	ldr	r3, [r5, #4]
  604c90:	e3a02000 	mov	r2, #0	; 0x0
  604c94:	e5c32028 	strb	r2, [r3, #40]
  604c98:	ebf62fe0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604c9c:	e3a01003 	mov	r1, #3	; 0x3
  604ca0:	ebfd475d 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  604ca4:	eaffffe0 	b	604c2c <_ZN14ScriptCommands8CineStop5setupEv+0x20>
  604ca8:	00880888 	.word	0x00880888
  604cac:	00003748 	.word	0x00003748
  604cb0:	00003600 	.word	0x00003600
  604cb4:	00003b5c 	.word	0x00003b5c
  604cb8:	000042e4 	.word	0x000042e4
