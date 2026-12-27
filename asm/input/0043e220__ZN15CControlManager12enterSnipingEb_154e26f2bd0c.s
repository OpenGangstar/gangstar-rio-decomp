/* _ZN15CControlManager12enterSnipingEb
 * CControlManager::enterSniping(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17857
 * Address: 0x0043e220  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 17857
 * Status: analysis listing
 */

0043e220 <_ZN15CControlManager12enterSnipingEb>:
  43e220:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43e224:	e59f40a0 	ldr	r4, [pc, #160]	; 43e2cc <_ZN15CControlManager12enterSnipingEb+0xac>
  43e228:	e3a03001 	mov	r3, #1	; 0x1
  43e22c:	e5c03023 	strb	r3, [r0, #35]
  43e230:	e59f3098 	ldr	r3, [pc, #152]	; 43e2d0 <_ZN15CControlManager12enterSnipingEb+0xb0>
  43e234:	e08f4004 	add	r4, pc, r4
  43e238:	e5c01022 	strb	r1, [r0, #34]
  43e23c:	e1a05000 	mov	r5, r0
  43e240:	e7947003 	ldr	r7, [r4, r3]
  43e244:	e5973000 	ldr	r3, [r7]
  43e248:	e3130001 	tst	r3, #1	; 0x1
  43e24c:	0a00000d 	beq	43e288 <_ZN15CControlManager12enterSnipingEb+0x68>
  43e250:	e59f607c 	ldr	r6, [pc, #124]	; 43e2d4 <_ZN15CControlManager12enterSnipingEb+0xb4>
  43e254:	e7940006 	ldr	r0, [r4, r6]
  43e258:	e3a01001 	mov	r1, #1	; 0x1
  43e25c:	ebff9429 	bl	423308 <_ZN11CHudManager18lockWeaponSelectorEb>
  43e260:	e1a00005 	mov	r0, r5
  43e264:	e3a01003 	mov	r1, #3	; 0x3
  43e268:	eb000074 	bl	43e440 <_ZN15CControlManager5enterEi>
  43e26c:	e59f3064 	ldr	r3, [pc, #100]	; 43e2d8 <_ZN15CControlManager12enterSnipingEb+0xb8>
  43e270:	e7943003 	ldr	r3, [r4, r3]
  43e274:	e5d32000 	ldrb	r2, [r3]
  43e278:	e3520000 	cmp	r2, #0	; 0x0
  43e27c:	03a02001 	moveq	r2, #1	; 0x1
  43e280:	05c32000 	strbeq	r2, [r3]
  43e284:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e288:	e1a00007 	mov	r0, r7
  43e28c:	ebfccb09 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43e290:	e3500000 	cmp	r0, #0	; 0x0
  43e294:	0affffed 	beq	43e250 <_ZN15CControlManager12enterSnipingEb+0x30>
  43e298:	e59f6034 	ldr	r6, [pc, #52]	; 43e2d4 <_ZN15CControlManager12enterSnipingEb+0xb4>
  43e29c:	e7948006 	ldr	r8, [r4, r6]
  43e2a0:	e1a00008 	mov	r0, r8
  43e2a4:	ebff8813 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  43e2a8:	e1a00007 	mov	r0, r7
  43e2ac:	ebfccbaf 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43e2b0:	e59f3024 	ldr	r3, [pc, #36]	; 43e2dc <_ZN15CControlManager12enterSnipingEb+0xbc>
  43e2b4:	e1a00008 	mov	r0, r8
  43e2b8:	e7941003 	ldr	r1, [r4, r3]
  43e2bc:	e59f301c 	ldr	r3, [pc, #28]	; 43e2e0 <_ZN15CControlManager12enterSnipingEb+0xc0>
  43e2c0:	e7942003 	ldr	r2, [r4, r3]
  43e2c4:	ebfcc9d5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43e2c8:	eaffffe1 	b	43e254 <_ZN15CControlManager12enterSnipingEb+0x34>
  43e2cc:	00a47270 	.word	0x00a47270
  43e2d0:	00002200 	.word	0x00002200
  43e2d4:	00002558 	.word	0x00002558
  43e2d8:	000028e0 	.word	0x000028e0
  43e2dc:	00002714 	.word	0x00002714
  43e2e0:	00001838 	.word	0x00001838
