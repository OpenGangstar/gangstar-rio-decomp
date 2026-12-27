/* _ZN14ScriptCommands18SystemRepeatRandom6updateEi
 * ScriptCommands::SystemRepeatRandom::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13823
 * Address: 0x00612bfc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13823
 * Status: analysis listing
 */

00612bfc <_ZN14ScriptCommands18SystemRepeatRandom6updateEi>:
  612bfc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  612c00:	e590301c 	ldr	r3, [r0, #28]
  612c04:	e3e02009 	mvn	r2, #9	; 0x9
  612c08:	e59f40b4 	ldr	r4, [pc, #180]	; 612cc4 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0xc8>
  612c0c:	e59f60b4 	ldr	r6, [pc, #180]	; 612cc8 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0xcc>
  612c10:	e1a05000 	mov	r5, r0
  612c14:	e0223192 	mla	r2, r2, r1, r3
  612c18:	e08f4004 	add	r4, pc, r4
  612c1c:	e7943006 	ldr	r3, [r4, r6]
  612c20:	e580201c 	str	r2, [r0, #28]
  612c24:	e5d33000 	ldrb	r3, [r3]
  612c28:	e3530000 	cmp	r3, #0	; 0x0
  612c2c:	1a000003 	bne	612c40 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x44>
  612c30:	e3520000 	cmp	r2, #0	; 0x0
  612c34:	da000007 	ble	612c58 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x5c>
  612c38:	e3a00001 	mov	r0, #1	; 0x1
  612c3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  612c40:	e59f0084 	ldr	r0, [pc, #132]	; 612ccc <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0xd0>
  612c44:	e08f0000 	add	r0, pc, r0
  612c48:	eb0bc8ae 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  612c4c:	e595201c 	ldr	r2, [r5, #28]
  612c50:	e3520000 	cmp	r2, #0	; 0x0
  612c54:	cafffff7 	bgt	612c38 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x3c>
  612c58:	ebf57a22 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  612c5c:	e5957018 	ldr	r7, [r5, #24]
  612c60:	e5951014 	ldr	r1, [r5, #20]
  612c64:	e0671001 	rsb	r1, r7, r1
  612c68:	ebf5ba67 	bl	38160c <__aeabi_idivmod>
  612c6c:	e7943006 	ldr	r3, [r4, r6]
  612c70:	e5d33000 	ldrb	r3, [r3]
  612c74:	e3530000 	cmp	r3, #0	; 0x0
  612c78:	e0817007 	add	r7, r1, r7
  612c7c:	1a00000b 	bne	612cb0 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0xb4>
  612c80:	e5953004 	ldr	r3, [r5, #4]
  612c84:	e1a02007 	mov	r2, r7
  612c88:	e3a01000 	mov	r1, #0	; 0x0
  612c8c:	e5933018 	ldr	r3, [r3, #24]
  612c90:	e1a00003 	mov	r0, r3
  612c94:	e5933000 	ldr	r3, [r3]
  612c98:	e1a0e00f 	mov	lr, pc
  612c9c:	e593f028 	ldr	pc, [r3, #40]
  612ca0:	e5953010 	ldr	r3, [r5, #16]
  612ca4:	e3a00001 	mov	r0, #1	; 0x1
  612ca8:	e585301c 	str	r3, [r5, #28]
  612cac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  612cb0:	e59f0018 	ldr	r0, [pc, #24]	; 612cd0 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0xd4>
  612cb4:	e1a01007 	mov	r1, r7
  612cb8:	e08f0000 	add	r0, pc, r0
  612cbc:	eb0bc891 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  612cc0:	eaffffee 	b	612c80 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x84>
  612cc4:	0087288c 	.word	0x0087288c
  612cc8:	000044e4 	.word	0x000044e4
  612ccc:	00741fd8 	.word	0x00741fd8
  612cd0:	00741f78 	.word	0x00741f78
