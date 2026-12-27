/* _ZN4Moto13_processAccelEi
 * Moto::_processAccel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30904
 * Address: 0x004f614c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 30904
 * Status: analysis listing
 */

004f614c <_ZN4Moto13_processAccelEi>:
  4f614c:	e92d4010 	push	{r4, lr}
  4f6150:	e1a04000 	mov	r4, r0
  4f6154:	e24dd008 	sub	sp, sp, #8	; 0x8
  4f6158:	eb04b393 	bl	622fac <_ZN7Vehicle13_processAccelEi>
  4f615c:	e5d43834 	ldrb	r3, [r4, #2100]
  4f6160:	e3530000 	cmp	r3, #0	; 0x0
  4f6164:	1a00000e 	bne	4f61a4 <_ZN4Moto13_processAccelEi+0x58>
  4f6168:	e59437d0 	ldr	r3, [r4, #2000]
  4f616c:	e3530000 	cmp	r3, #0	; 0x0
  4f6170:	da00000b 	ble	4f61a4 <_ZN4Moto13_processAccelEi+0x58>
  4f6174:	e59437dc 	ldr	r3, [r4, #2012]
  4f6178:	e5930000 	ldr	r0, [r3]
  4f617c:	e3500000 	cmp	r0, #0	; 0x0
  4f6180:	0a000007 	beq	4f61a4 <_ZN4Moto13_processAccelEi+0x58>
  4f6184:	e5d43350 	ldrb	r3, [r4, #848]
  4f6188:	e3530000 	cmp	r3, #0	; 0x0
  4f618c:	1a000004 	bne	4f61a4 <_ZN4Moto13_processAccelEi+0x58>
  4f6190:	e590c960 	ldr	ip, [r0, #2400]
  4f6194:	e35c0000 	cmp	ip, #0	; 0x0
  4f6198:	0a000003 	beq	4f61ac <_ZN4Moto13_processAccelEi+0x60>
  4f619c:	e3a03001 	mov	r3, #1	; 0x1
  4f61a0:	e5c43834 	strb	r3, [r4, #2100]
  4f61a4:	e28dd008 	add	sp, sp, #8	; 0x8
  4f61a8:	e8bd8010 	pop	{r4, pc}
  4f61ac:	e58dc004 	str	ip, [sp, #4]
  4f61b0:	e3a010c2 	mov	r1, #194	; 0xc2
  4f61b4:	e59fc014 	ldr	ip, [pc, #20]	; 4f61d0 <_ZN4Moto13_processAccelEi+0x84>
  4f61b8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4f61bc:	e3a0307d 	mov	r3, #125	; 0x7d
  4f61c0:	e79fc00c 	ldr	ip, [pc, ip]
  4f61c4:	e58dc000 	str	ip, [sp]
  4f61c8:	eb02042c 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4f61cc:	eafffff2 	b	4f619c <_ZN4Moto13_processAccelEi+0x50>
  4f61d0:	00991624 	.word	0x00991624
