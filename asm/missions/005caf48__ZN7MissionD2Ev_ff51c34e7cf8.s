/* _ZN7MissionD2Ev
 * Mission::~Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10426
 * Address: 0x005caf48  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 10426
 * Status: analysis listing
 */

005caf48 <_ZN7MissionD2Ev>:
  5caf48:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5caf4c:	e59fa0f0 	ldr	sl, [pc, #240]	; 5cb044 <_ZN7MissionD2Ev+0xfc>
  5caf50:	e59f30f0 	ldr	r3, [pc, #240]	; 5cb048 <_ZN7MissionD2Ev+0x100>
  5caf54:	e1a06000 	mov	r6, r0
  5caf58:	e08fa00a 	add	sl, pc, sl
  5caf5c:	e79a3003 	ldr	r3, [sl, r3]
  5caf60:	e2833008 	add	r3, r3, #8	; 0x8
  5caf64:	e5803000 	str	r3, [r0]
  5caf68:	eb000574 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  5caf6c:	e5960070 	ldr	r0, [r6, #112]
  5caf70:	e3500000 	cmp	r0, #0	; 0x0
  5caf74:	0a00001c 	beq	5cafec <_ZN7MissionD2Ev+0xa4>
  5caf78:	e5963078 	ldr	r3, [r6, #120]
  5caf7c:	e3530000 	cmp	r3, #0	; 0x0
  5caf80:	da000016 	ble	5cafe0 <_ZN7MissionD2Ev+0x98>
  5caf84:	e59f90c0 	ldr	r9, [pc, #192]	; 5cb04c <_ZN7MissionD2Ev+0x104>
  5caf88:	e3a05000 	mov	r5, #0	; 0x0
  5caf8c:	e7904105 	ldr	r4, [r0, r5, lsl #2]
  5caf90:	e2855001 	add	r5, r5, #1	; 0x1
  5caf94:	e3540000 	cmp	r4, #0	; 0x0
  5caf98:	0a00000c 	beq	5cafd0 <_ZN7MissionD2Ev+0x88>
  5caf9c:	e5948020 	ldr	r8, [r4, #32]
  5cafa0:	e79a7009 	ldr	r7, [sl, r9]
  5cafa4:	e248800c 	sub	r8, r8, #12	; 0xc
  5cafa8:	e1580007 	cmp	r8, r7
  5cafac:	1a000012 	bne	5caffc <_ZN7MissionD2Ev+0xb4>
  5cafb0:	e594800c 	ldr	r8, [r4, #12]
  5cafb4:	e248800c 	sub	r8, r8, #12	; 0xc
  5cafb8:	e1570008 	cmp	r7, r8
  5cafbc:	1a000017 	bne	5cb020 <_ZN7MissionD2Ev+0xd8>
  5cafc0:	e1a00004 	mov	r0, r4
  5cafc4:	ebf705a6 	bl	38c664 <_ZdlPv>
  5cafc8:	e5963078 	ldr	r3, [r6, #120]
  5cafcc:	e5960070 	ldr	r0, [r6, #112]
  5cafd0:	e1550003 	cmp	r5, r3
  5cafd4:	baffffec 	blt	5caf8c <_ZN7MissionD2Ev+0x44>
  5cafd8:	e3500000 	cmp	r0, #0	; 0x0
  5cafdc:	0a000000 	beq	5cafe4 <_ZN7MissionD2Ev+0x9c>
  5cafe0:	ebf705a1 	bl	38c66c <_ZdaPv>
  5cafe4:	e3a03000 	mov	r3, #0	; 0x0
  5cafe8:	e5863070 	str	r3, [r6, #112]
  5cafec:	e2860044 	add	r0, r6, #68	; 0x44
  5caff0:	eb0070e8 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  5caff4:	e1a00006 	mov	r0, r6
  5caff8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5caffc:	e3e01000 	mvn	r1, #0	; 0x0
  5cb000:	e2880008 	add	r0, r8, #8	; 0x8
  5cb004:	eb1ae3b5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5cb008:	e3500000 	cmp	r0, #0	; 0x0
  5cb00c:	caffffe7 	bgt	5cafb0 <_ZN7MissionD2Ev+0x68>
  5cb010:	e1a00008 	mov	r0, r8
  5cb014:	e3a01000 	mov	r1, #0	; 0x0
  5cb018:	ebf704d8 	bl	38c380 <_Z10CustomFreePvi>
  5cb01c:	eaffffe3 	b	5cafb0 <_ZN7MissionD2Ev+0x68>
  5cb020:	e3e01000 	mvn	r1, #0	; 0x0
  5cb024:	e2880008 	add	r0, r8, #8	; 0x8
  5cb028:	eb1ae3ac 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5cb02c:	e3500000 	cmp	r0, #0	; 0x0
  5cb030:	caffffe2 	bgt	5cafc0 <_ZN7MissionD2Ev+0x78>
  5cb034:	e1a00008 	mov	r0, r8
  5cb038:	e3a01000 	mov	r1, #0	; 0x0
  5cb03c:	ebf704cf 	bl	38c380 <_Z10CustomFreePvi>
  5cb040:	eaffffde 	b	5cafc0 <_ZN7MissionD2Ev+0x78>
  5cb044:	008ba54c 	.word	0x008ba54c
  5cb048:	00003004 	.word	0x00003004
  5cb04c:	000041b8 	.word	0x000041b8
