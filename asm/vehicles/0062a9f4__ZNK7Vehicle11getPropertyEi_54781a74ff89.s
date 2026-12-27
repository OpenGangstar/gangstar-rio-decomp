/* _ZNK7Vehicle11getPropertyEi
 * Vehicle::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 447
 * Address: 0x0062a9f4  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 447
 * Status: analysis listing
 */

0062a9f4 <_ZNK7Vehicle11getPropertyEi>:
  62a9f4:	e35100a3 	cmp	r1, #163	; 0xa3
  62a9f8:	e92d4010 	push	{r4, lr}
  62a9fc:	e1a04000 	mov	r4, r0
  62aa00:	05d007d9 	ldrbeq	r0, [r0, #2009]
  62aa04:	08bd8010 	popeq	{r4, pc}
  62aa08:	da000009 	ble	62aa34 <_ZNK7Vehicle11getPropertyEi+0x40>
  62aa0c:	e35100a7 	cmp	r1, #167	; 0xa7
  62aa10:	0a00004d 	beq	62ab4c <_ZNK7Vehicle11getPropertyEi+0x158>
  62aa14:	ca00000f 	bgt	62aa58 <_ZNK7Vehicle11getPropertyEi+0x64>
  62aa18:	e35100a5 	cmp	r1, #165	; 0xa5
  62aa1c:	0a000042 	beq	62ab2c <_ZNK7Vehicle11getPropertyEi+0x138>
  62aa20:	e35100a6 	cmp	r1, #166	; 0xa6
  62aa24:	0a000035 	beq	62ab00 <_ZNK7Vehicle11getPropertyEi+0x10c>
  62aa28:	e1a00004 	mov	r0, r4
  62aa2c:	e8bd4010 	pop	{r4, lr}
  62aa30:	eaf6808e 	b	3cac70 <_ZNK11LevelObject11getPropertyEi>
  62aa34:	e351003f 	cmp	r1, #63	; 0x3f
  62aa38:	0a000029 	beq	62aae4 <_ZNK7Vehicle11getPropertyEi+0xf0>
  62aa3c:	da00001d 	ble	62aab8 <_ZNK7Vehicle11getPropertyEi+0xc4>
  62aa40:	e3510079 	cmp	r1, #121	; 0x79
  62aa44:	0a000029 	beq	62aaf0 <_ZNK7Vehicle11getPropertyEi+0xfc>
  62aa48:	e35100a2 	cmp	r1, #162	; 0xa2
  62aa4c:	1afffff5 	bne	62aa28 <_ZNK7Vehicle11getPropertyEi+0x34>
  62aa50:	e5d407d8 	ldrb	r0, [r4, #2008]
  62aa54:	e8bd8010 	pop	{r4, pc}
  62aa58:	e35100a9 	cmp	r1, #169	; 0xa9
  62aa5c:	0a00004a 	beq	62ab8c <_ZNK7Vehicle11getPropertyEi+0x198>
  62aa60:	ba00001d 	blt	62aadc <_ZNK7Vehicle11getPropertyEi+0xe8>
  62aa64:	e35100aa 	cmp	r1, #170	; 0xaa
  62aa68:	1affffee 	bne	62aa28 <_ZNK7Vehicle11getPropertyEi+0x34>
  62aa6c:	e5d43164 	ldrb	r3, [r4, #356]
  62aa70:	e3130001 	tst	r3, #1	; 0x1
  62aa74:	1a000048 	bne	62ab9c <_ZNK7Vehicle11getPropertyEi+0x1a8>
  62aa78:	e5d436d0 	ldrb	r3, [r4, #1744]
  62aa7c:	e3530000 	cmp	r3, #0	; 0x0
  62aa80:	1a00003f 	bne	62ab84 <_ZNK7Vehicle11getPropertyEi+0x190>
  62aa84:	e5d43164 	ldrb	r3, [r4, #356]
  62aa88:	e3130001 	tst	r3, #1	; 0x1
  62aa8c:	0a00003c 	beq	62ab84 <_ZNK7Vehicle11getPropertyEi+0x190>
  62aa90:	e1a00004 	mov	r0, r4
  62aa94:	e5943000 	ldr	r3, [r4]
  62aa98:	e1a0e00f 	mov	lr, pc
  62aa9c:	e593f0a0 	ldr	pc, [r3, #160]
  62aaa0:	ee070a90 	fmsr	s15, r0
  62aaa4:	eef57ac0 	fcmpezs	s15
  62aaa8:	eef1fa10 	fmstat
  62aaac:	d3a00000 	movle	r0, #0	; 0x0
  62aab0:	c3a00001 	movgt	r0, #1	; 0x1
  62aab4:	e8bd8010 	pop	{r4, pc}
  62aab8:	e3510005 	cmp	r1, #5	; 0x5
  62aabc:	05d40358 	ldrbeq	r0, [r4, #856]
  62aac0:	08bd8010 	popeq	{r4, pc}
  62aac4:	e3510006 	cmp	r1, #6	; 0x6
  62aac8:	1affffd6 	bne	62aa28 <_ZNK7Vehicle11getPropertyEi+0x34>
  62aacc:	e59404e4 	ldr	r0, [r4, #1252]
  62aad0:	e2500000 	subs	r0, r0, #0	; 0x0
  62aad4:	13a00001 	movne	r0, #1	; 0x1
  62aad8:	e8bd8010 	pop	{r4, pc}
  62aadc:	e3a00000 	mov	r0, #0	; 0x0
  62aae0:	e8bd8010 	pop	{r4, pc}
  62aae4:	e5940518 	ldr	r0, [r4, #1304]
  62aae8:	e7e00dd0 	ubfx	r0, r0, #27, #1
  62aaec:	e8bd8010 	pop	{r4, pc}
  62aaf0:	e5943000 	ldr	r3, [r4]
  62aaf4:	e1a0e00f 	mov	lr, pc
  62aaf8:	e593f098 	ldr	pc, [r3, #152]
  62aafc:	e8bd8010 	pop	{r4, pc}
  62ab00:	e5943000 	ldr	r3, [r4]
  62ab04:	e1a0e00f 	mov	lr, pc
  62ab08:	e593f0a0 	ldr	pc, [r3, #160]
  62ab0c:	e1a00004 	mov	r0, r4
  62ab10:	e5943000 	ldr	r3, [r4]
  62ab14:	e1a0e00f 	mov	lr, pc
  62ab18:	e593f0a0 	ldr	pc, [r3, #160]
  62ab1c:	ee070a90 	fmsr	s15, r0
  62ab20:	eefd7ae7 	ftosizs	s15, s15
  62ab24:	ee170a90 	fmrs	r0, s15
  62ab28:	e8bd8010 	pop	{r4, pc}
  62ab2c:	e59437d0 	ldr	r3, [r4, #2000]
  62ab30:	e3530000 	cmp	r3, #0	; 0x0
  62ab34:	daffffe8 	ble	62aadc <_ZNK7Vehicle11getPropertyEi+0xe8>
  62ab38:	e59437dc 	ldr	r3, [r4, #2012]
  62ab3c:	e5930000 	ldr	r0, [r3]
  62ab40:	e2500000 	subs	r0, r0, #0	; 0x0
  62ab44:	13a00001 	movne	r0, #1	; 0x1
  62ab48:	e8bd8010 	pop	{r4, pc}
  62ab4c:	e5943128 	ldr	r3, [r4, #296]
  62ab50:	e3530000 	cmp	r3, #0	; 0x0
  62ab54:	0a00000a 	beq	62ab84 <_ZNK7Vehicle11getPropertyEi+0x190>
  62ab58:	e5943000 	ldr	r3, [r4]
  62ab5c:	e1a0e00f 	mov	lr, pc
  62ab60:	e593f098 	ldr	pc, [r3, #152]
  62ab64:	e5943128 	ldr	r3, [r4, #296]
  62ab68:	e3530000 	cmp	r3, #0	; 0x0
  62ab6c:	0a000004 	beq	62ab84 <_ZNK7Vehicle11getPropertyEi+0x190>
  62ab70:	e1a00004 	mov	r0, r4
  62ab74:	e5943000 	ldr	r3, [r4]
  62ab78:	e1a0e00f 	mov	lr, pc
  62ab7c:	e593f098 	ldr	pc, [r3, #152]
  62ab80:	e8bd8010 	pop	{r4, pc}
  62ab84:	e3a00000 	mov	r0, #0	; 0x0
  62ab88:	e8bd8010 	pop	{r4, pc}
  62ab8c:	ebfff9ce 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  62ab90:	e1a00004 	mov	r0, r4
  62ab94:	ebfff9cc 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  62ab98:	e8bd8010 	pop	{r4, pc}
  62ab9c:	e5943000 	ldr	r3, [r4]
  62aba0:	e1a0e00f 	mov	lr, pc
  62aba4:	e593f0a0 	ldr	pc, [r3, #160]
  62aba8:	eaffffb2 	b	62aa78 <_ZNK7Vehicle11getPropertyEi+0x84>
