/* _ZN7MissionD1Ev
 * Mission::~Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17966
 * Address: 0x005cb050  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 17966
 * Status: analysis listing
 */

005cb050 <_ZN7MissionD1Ev>:
  5cb050:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5cb054:	e59fa0f0 	ldr	sl, [pc, #240]	; 5cb14c <_ZN7MissionD1Ev+0xfc>
  5cb058:	e59f30f0 	ldr	r3, [pc, #240]	; 5cb150 <_ZN7MissionD1Ev+0x100>
  5cb05c:	e1a06000 	mov	r6, r0
  5cb060:	e08fa00a 	add	sl, pc, sl
  5cb064:	e79a3003 	ldr	r3, [sl, r3]
  5cb068:	e2833008 	add	r3, r3, #8	; 0x8
  5cb06c:	e5803000 	str	r3, [r0]
  5cb070:	eb000532 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  5cb074:	e5960070 	ldr	r0, [r6, #112]
  5cb078:	e3500000 	cmp	r0, #0	; 0x0
  5cb07c:	0a00001c 	beq	5cb0f4 <_ZN7MissionD1Ev+0xa4>
  5cb080:	e5963078 	ldr	r3, [r6, #120]
  5cb084:	e3530000 	cmp	r3, #0	; 0x0
  5cb088:	da000016 	ble	5cb0e8 <_ZN7MissionD1Ev+0x98>
  5cb08c:	e59f90c0 	ldr	r9, [pc, #192]	; 5cb154 <_ZN7MissionD1Ev+0x104>
  5cb090:	e3a05000 	mov	r5, #0	; 0x0
  5cb094:	e7904105 	ldr	r4, [r0, r5, lsl #2]
  5cb098:	e2855001 	add	r5, r5, #1	; 0x1
  5cb09c:	e3540000 	cmp	r4, #0	; 0x0
  5cb0a0:	0a00000c 	beq	5cb0d8 <_ZN7MissionD1Ev+0x88>
  5cb0a4:	e5948020 	ldr	r8, [r4, #32]
  5cb0a8:	e79a7009 	ldr	r7, [sl, r9]
  5cb0ac:	e248800c 	sub	r8, r8, #12	; 0xc
  5cb0b0:	e1580007 	cmp	r8, r7
  5cb0b4:	1a000012 	bne	5cb104 <_ZN7MissionD1Ev+0xb4>
  5cb0b8:	e594800c 	ldr	r8, [r4, #12]
  5cb0bc:	e248800c 	sub	r8, r8, #12	; 0xc
  5cb0c0:	e1570008 	cmp	r7, r8
  5cb0c4:	1a000017 	bne	5cb128 <_ZN7MissionD1Ev+0xd8>
  5cb0c8:	e1a00004 	mov	r0, r4
  5cb0cc:	ebf70564 	bl	38c664 <_ZdlPv>
  5cb0d0:	e5963078 	ldr	r3, [r6, #120]
  5cb0d4:	e5960070 	ldr	r0, [r6, #112]
  5cb0d8:	e1550003 	cmp	r5, r3
  5cb0dc:	baffffec 	blt	5cb094 <_ZN7MissionD1Ev+0x44>
  5cb0e0:	e3500000 	cmp	r0, #0	; 0x0
  5cb0e4:	0a000000 	beq	5cb0ec <_ZN7MissionD1Ev+0x9c>
  5cb0e8:	ebf7055f 	bl	38c66c <_ZdaPv>
  5cb0ec:	e3a03000 	mov	r3, #0	; 0x0
  5cb0f0:	e5863070 	str	r3, [r6, #112]
  5cb0f4:	e2860044 	add	r0, r6, #68	; 0x44
  5cb0f8:	eb0070a6 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  5cb0fc:	e1a00006 	mov	r0, r6
  5cb100:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5cb104:	e3e01000 	mvn	r1, #0	; 0x0
  5cb108:	e2880008 	add	r0, r8, #8	; 0x8
  5cb10c:	eb1ae373 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5cb110:	e3500000 	cmp	r0, #0	; 0x0
  5cb114:	caffffe7 	bgt	5cb0b8 <_ZN7MissionD1Ev+0x68>
  5cb118:	e1a00008 	mov	r0, r8
  5cb11c:	e3a01000 	mov	r1, #0	; 0x0
  5cb120:	ebf70496 	bl	38c380 <_Z10CustomFreePvi>
  5cb124:	eaffffe3 	b	5cb0b8 <_ZN7MissionD1Ev+0x68>
  5cb128:	e3e01000 	mvn	r1, #0	; 0x0
  5cb12c:	e2880008 	add	r0, r8, #8	; 0x8
  5cb130:	eb1ae36a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5cb134:	e3500000 	cmp	r0, #0	; 0x0
  5cb138:	caffffe2 	bgt	5cb0c8 <_ZN7MissionD1Ev+0x78>
  5cb13c:	e1a00008 	mov	r0, r8
  5cb140:	e3a01000 	mov	r1, #0	; 0x0
  5cb144:	ebf7048d 	bl	38c380 <_Z10CustomFreePvi>
  5cb148:	eaffffde 	b	5cb0c8 <_ZN7MissionD1Ev+0x78>
  5cb14c:	008ba444 	.word	0x008ba444
  5cb150:	00003004 	.word	0x00003004
  5cb154:	000041b8 	.word	0x000041b8
