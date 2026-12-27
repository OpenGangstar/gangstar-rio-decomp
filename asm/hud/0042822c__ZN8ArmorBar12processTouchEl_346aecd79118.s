/* _ZN8ArmorBar12processTouchEl
 * ArmorBar::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13420
 * Address: 0x0042822c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13420
 * Status: analysis listing
 */

0042822c <_ZN8ArmorBar12processTouchEl>:
  42822c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  428230:	e59f40a8 	ldr	r4, [pc, #168]	; 4282e0 <_ZN8ArmorBar12processTouchEl+0xb4>
  428234:	e59f30a8 	ldr	r3, [pc, #168]	; 4282e4 <_ZN8ArmorBar12processTouchEl+0xb8>
  428238:	e1a05000 	mov	r5, r0
  42823c:	e08f4004 	add	r4, pc, r4
  428240:	e7947003 	ldr	r7, [r4, r3]
  428244:	e5973000 	ldr	r3, [r7]
  428248:	e3130001 	tst	r3, #1	; 0x1
  42824c:	0a000012 	beq	42829c <_ZN8ArmorBar12processTouchEl+0x70>
  428250:	e59f6090 	ldr	r6, [pc, #144]	; 4282e8 <_ZN8ArmorBar12processTouchEl+0xbc>
  428254:	e7940006 	ldr	r0, [r4, r6]
  428258:	e3a01000 	mov	r1, #0	; 0x0
  42825c:	ebfff17a 	bl	42484c <_ZN11CHudManager12pokeArmorBarEb>
  428260:	e5953000 	ldr	r3, [r5]
  428264:	e1a00005 	mov	r0, r5
  428268:	e1a0e00f 	mov	lr, pc
  42826c:	e593f018 	ldr	pc, [r3, #24]
  428270:	e3500000 	cmp	r0, #0	; 0x0
  428274:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  428278:	e5953000 	ldr	r3, [r5]
  42827c:	e1a00005 	mov	r0, r5
  428280:	e1a0e00f 	mov	lr, pc
  428284:	e593f020 	ldr	pc, [r3, #32]
  428288:	e3500000 	cmp	r0, #0	; 0x0
  42828c:	05953024 	ldreq	r3, [r5, #36]
  428290:	03833002 	orreq	r3, r3, #2	; 0x2
  428294:	05853024 	streq	r3, [r5, #36]
  428298:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  42829c:	e1a00007 	mov	r0, r7
  4282a0:	ebfd2304 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4282a4:	e3500000 	cmp	r0, #0	; 0x0
  4282a8:	0affffe8 	beq	428250 <_ZN8ArmorBar12processTouchEl+0x24>
  4282ac:	e59f6034 	ldr	r6, [pc, #52]	; 4282e8 <_ZN8ArmorBar12processTouchEl+0xbc>
  4282b0:	e7948006 	ldr	r8, [r4, r6]
  4282b4:	e1a00008 	mov	r0, r8
  4282b8:	ebffe00e 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  4282bc:	e1a00007 	mov	r0, r7
  4282c0:	ebfd23aa 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4282c4:	e59f3020 	ldr	r3, [pc, #32]	; 4282ec <_ZN8ArmorBar12processTouchEl+0xc0>
  4282c8:	e1a00008 	mov	r0, r8
  4282cc:	e7941003 	ldr	r1, [r4, r3]
  4282d0:	e59f3018 	ldr	r3, [pc, #24]	; 4282f0 <_ZN8ArmorBar12processTouchEl+0xc4>
  4282d4:	e7942003 	ldr	r2, [r4, r3]
  4282d8:	ebfd21d0 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4282dc:	eaffffdc 	b	428254 <_ZN8ArmorBar12processTouchEl+0x28>
  4282e0:	00a5d268 	.word	0x00a5d268
  4282e4:	00002200 	.word	0x00002200
  4282e8:	00002558 	.word	0x00002558
  4282ec:	00002714 	.word	0x00002714
  4282f0:	00001838 	.word	0x00001838
