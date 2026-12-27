/* _ZN9HealthBar12processTouchEl
 * HealthBar::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16638
 * Address: 0x00431bc0  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16638
 * Status: analysis listing
 */

00431bc0 <_ZN9HealthBar12processTouchEl>:
  431bc0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  431bc4:	e59f40a8 	ldr	r4, [pc, #168]	; 431c74 <_ZN9HealthBar12processTouchEl+0xb4>
  431bc8:	e59f30a8 	ldr	r3, [pc, #168]	; 431c78 <_ZN9HealthBar12processTouchEl+0xb8>
  431bcc:	e1a05000 	mov	r5, r0
  431bd0:	e08f4004 	add	r4, pc, r4
  431bd4:	e7947003 	ldr	r7, [r4, r3]
  431bd8:	e5973000 	ldr	r3, [r7]
  431bdc:	e3130001 	tst	r3, #1	; 0x1
  431be0:	0a000012 	beq	431c30 <_ZN9HealthBar12processTouchEl+0x70>
  431be4:	e59f6090 	ldr	r6, [pc, #144]	; 431c7c <_ZN9HealthBar12processTouchEl+0xbc>
  431be8:	e7940006 	ldr	r0, [r4, r6]
  431bec:	e3a01000 	mov	r1, #0	; 0x0
  431bf0:	ebffcae9 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  431bf4:	e5953000 	ldr	r3, [r5]
  431bf8:	e1a00005 	mov	r0, r5
  431bfc:	e1a0e00f 	mov	lr, pc
  431c00:	e593f018 	ldr	pc, [r3, #24]
  431c04:	e3500000 	cmp	r0, #0	; 0x0
  431c08:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  431c0c:	e5953000 	ldr	r3, [r5]
  431c10:	e1a00005 	mov	r0, r5
  431c14:	e1a0e00f 	mov	lr, pc
  431c18:	e593f020 	ldr	pc, [r3, #32]
  431c1c:	e3500000 	cmp	r0, #0	; 0x0
  431c20:	05953024 	ldreq	r3, [r5, #36]
  431c24:	03833002 	orreq	r3, r3, #2	; 0x2
  431c28:	05853024 	streq	r3, [r5, #36]
  431c2c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  431c30:	e1a00007 	mov	r0, r7
  431c34:	ebfcfc9f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  431c38:	e3500000 	cmp	r0, #0	; 0x0
  431c3c:	0affffe8 	beq	431be4 <_ZN9HealthBar12processTouchEl+0x24>
  431c40:	e59f6034 	ldr	r6, [pc, #52]	; 431c7c <_ZN9HealthBar12processTouchEl+0xbc>
  431c44:	e7948006 	ldr	r8, [r4, r6]
  431c48:	e1a00008 	mov	r0, r8
  431c4c:	ebffb9a9 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  431c50:	e1a00007 	mov	r0, r7
  431c54:	ebfcfd45 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  431c58:	e59f3020 	ldr	r3, [pc, #32]	; 431c80 <_ZN9HealthBar12processTouchEl+0xc0>
  431c5c:	e1a00008 	mov	r0, r8
  431c60:	e7941003 	ldr	r1, [r4, r3]
  431c64:	e59f3018 	ldr	r3, [pc, #24]	; 431c84 <_ZN9HealthBar12processTouchEl+0xc4>
  431c68:	e7942003 	ldr	r2, [r4, r3]
  431c6c:	ebfcfb6b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  431c70:	eaffffdc 	b	431be8 <_ZN9HealthBar12processTouchEl+0x28>
  431c74:	00a538d4 	.word	0x00a538d4
  431c78:	00002200 	.word	0x00002200
  431c7c:	00002558 	.word	0x00002558
  431c80:	00002714 	.word	0x00002714
  431c84:	00001838 	.word	0x00001838
