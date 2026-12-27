/* _ZN7DayTime4initEv
 * DayTime::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20433
 * Address: 0x005d1f94  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 20433
 * Status: analysis listing
 */

005d1f94 <_ZN7DayTime4initEv>:
  5d1f94:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d1f98:	e59f4078 	ldr	r4, [pc, #120]	; 5d2018 <_ZN7DayTime4initEv+0x84>
  5d1f9c:	e59f3078 	ldr	r3, [pc, #120]	; 5d201c <_ZN7DayTime4initEv+0x88>
  5d1fa0:	e08f4004 	add	r4, pc, r4
  5d1fa4:	e7946003 	ldr	r6, [r4, r3]
  5d1fa8:	e5963000 	ldr	r3, [r6]
  5d1fac:	e3130001 	tst	r3, #1	; 0x1
  5d1fb0:	0a000004 	beq	5d1fc8 <_ZN7DayTime4initEv+0x34>
  5d1fb4:	e59f5064 	ldr	r5, [pc, #100]	; 5d2020 <_ZN7DayTime4initEv+0x8c>
  5d1fb8:	e3e02000 	mvn	r2, #0	; 0x0
  5d1fbc:	e7943005 	ldr	r3, [r4, r5]
  5d1fc0:	e583203c 	str	r2, [r3, #60]
  5d1fc4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d1fc8:	e1a00006 	mov	r0, r6
  5d1fcc:	ebf67bb9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d1fd0:	e3500000 	cmp	r0, #0	; 0x0
  5d1fd4:	0afffff6 	beq	5d1fb4 <_ZN7DayTime4initEv+0x20>
  5d1fd8:	e59f5040 	ldr	r5, [pc, #64]	; 5d2020 <_ZN7DayTime4initEv+0x8c>
  5d1fdc:	e7947005 	ldr	r7, [r4, r5]
  5d1fe0:	e1a00007 	mov	r0, r7
  5d1fe4:	ebfffb1a 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d1fe8:	e1a00006 	mov	r0, r6
  5d1fec:	ebf67c5f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d1ff0:	e59f302c 	ldr	r3, [pc, #44]	; 5d2024 <_ZN7DayTime4initEv+0x90>
  5d1ff4:	e1a00007 	mov	r0, r7
  5d1ff8:	e7941003 	ldr	r1, [r4, r3]
  5d1ffc:	e59f3024 	ldr	r3, [pc, #36]	; 5d2028 <_ZN7DayTime4initEv+0x94>
  5d2000:	e7942003 	ldr	r2, [r4, r3]
  5d2004:	ebf67a85 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d2008:	e7943005 	ldr	r3, [r4, r5]
  5d200c:	e3e02000 	mvn	r2, #0	; 0x0
  5d2010:	e583203c 	str	r2, [r3, #60]
  5d2014:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d2018:	008b3504 	.word	0x008b3504
  5d201c:	00002a20 	.word	0x00002a20
  5d2020:	000037d8 	.word	0x000037d8
  5d2024:	00003878 	.word	0x00003878
  5d2028:	00001838 	.word	0x00001838
