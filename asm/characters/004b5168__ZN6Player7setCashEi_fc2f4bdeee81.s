/* _ZN6Player7setCashEi
 * Player::setCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36176
 * Address: 0x004b5168  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 36176
 * Status: analysis listing
 */

004b5168 <_ZN6Player7setCashEi>:
  4b5168:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b516c:	e5d03c0c 	ldrb	r3, [r0, #3084]
  4b5170:	e59f40a8 	ldr	r4, [pc, #168]	; 4b5220 <_ZN6Player7setCashEi+0xb8>
  4b5174:	e1a05000 	mov	r5, r0
  4b5178:	e3530000 	cmp	r3, #0	; 0x0
  4b517c:	e1a06001 	mov	r6, r1
  4b5180:	e08f4004 	add	r4, pc, r4
  4b5184:	0a000002 	beq	4b5194 <_ZN6Player7setCashEi+0x2c>
  4b5188:	e5903c10 	ldr	r3, [r0, #3088]
  4b518c:	e1530001 	cmp	r3, r1
  4b5190:	a8bd81f0 	popge	{r4, r5, r6, r7, r8, pc}
  4b5194:	e1a00005 	mov	r0, r5
  4b5198:	eb00008d 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b519c:	e5856c10 	str	r6, [r5, #3088]
  4b51a0:	e1a00005 	mov	r0, r5
  4b51a4:	eb000067 	bl	4b5348 <_ZN6Player6encodeEv>
  4b51a8:	e59f3074 	ldr	r3, [pc, #116]	; 4b5224 <_ZN6Player7setCashEi+0xbc>
  4b51ac:	e5951c10 	ldr	r1, [r5, #3088]
  4b51b0:	e7946003 	ldr	r6, [r4, r3]
  4b51b4:	e59f306c 	ldr	r3, [pc, #108]	; 4b5228 <_ZN6Player7setCashEi+0xc0>
  4b51b8:	e7942003 	ldr	r2, [r4, r3]
  4b51bc:	e5963000 	ldr	r3, [r6]
  4b51c0:	e3130001 	tst	r3, #1	; 0x1
  4b51c4:	e5821000 	str	r1, [r2]
  4b51c8:	0a000003 	beq	4b51dc <_ZN6Player7setCashEi+0x74>
  4b51cc:	e59f5058 	ldr	r5, [pc, #88]	; 4b522c <_ZN6Player7setCashEi+0xc4>
  4b51d0:	e7940005 	ldr	r0, [r4, r5]
  4b51d4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b51d8:	eafea019 	b	45d244 <_ZN8Tracking13sampleAndSaveEv>
  4b51dc:	e1a00006 	mov	r0, r6
  4b51e0:	ebfaef34 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4b51e4:	e3500000 	cmp	r0, #0	; 0x0
  4b51e8:	0afffff7 	beq	4b51cc <_ZN6Player7setCashEi+0x64>
  4b51ec:	e59f5038 	ldr	r5, [pc, #56]	; 4b522c <_ZN6Player7setCashEi+0xc4>
  4b51f0:	e7947005 	ldr	r7, [r4, r5]
  4b51f4:	e1a00007 	mov	r0, r7
  4b51f8:	ebfe9fe3 	bl	45d18c <_ZN8TrackingC1Ev>
  4b51fc:	e1a00006 	mov	r0, r6
  4b5200:	ebfaefda 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4b5204:	e59f3024 	ldr	r3, [pc, #36]	; 4b5230 <_ZN6Player7setCashEi+0xc8>
  4b5208:	e1a00007 	mov	r0, r7
  4b520c:	e7941003 	ldr	r1, [r4, r3]
  4b5210:	e59f301c 	ldr	r3, [pc, #28]	; 4b5234 <_ZN6Player7setCashEi+0xcc>
  4b5214:	e7942003 	ldr	r2, [r4, r3]
  4b5218:	ebfaee00 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4b521c:	eaffffeb 	b	4b51d0 <_ZN6Player7setCashEi+0x68>
  4b5220:	009d0324 	.word	0x009d0324
  4b5224:	00003bb8 	.word	0x00003bb8
  4b5228:	000036dc 	.word	0x000036dc
  4b522c:	000034a8 	.word	0x000034a8
  4b5230:	00002870 	.word	0x00002870
  4b5234:	00001838 	.word	0x00001838
