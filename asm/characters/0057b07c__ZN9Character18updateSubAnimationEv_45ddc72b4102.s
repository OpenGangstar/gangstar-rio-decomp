/* _ZN9Character18updateSubAnimationEv
 * Character::updateSubAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1292
 * Address: 0x0057b07c  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1292
 * Status: analysis listing
 */

0057b07c <_ZN9Character18updateSubAnimationEv>:
  57b07c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57b080:	e1a04000 	mov	r4, r0
  57b084:	e24dd00c 	sub	sp, sp, #12	; 0xc
  57b088:	e5900488 	ldr	r0, [r0, #1160]
  57b08c:	eb01ab01 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  57b090:	e3500000 	cmp	r0, #0	; 0x0
  57b094:	0a000001 	beq	57b0a0 <_ZN9Character18updateSubAnimationEv+0x24>
  57b098:	e28dd00c 	add	sp, sp, #12	; 0xc
  57b09c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57b0a0:	e59f3108 	ldr	r3, [pc, #264]	; 57b1b0 <_ZN9Character18updateSubAnimationEv+0x134>
  57b0a4:	e79f5003 	ldr	r5, [pc, r3]
  57b0a8:	e5953000 	ldr	r3, [r5]
  57b0ac:	e3530000 	cmp	r3, #0	; 0x0
  57b0b0:	0a000032 	beq	57b180 <_ZN9Character18updateSubAnimationEv+0x104>
  57b0b4:	e59434ac 	ldr	r3, [r4, #1196]
  57b0b8:	e3530000 	cmp	r3, #0	; 0x0
  57b0bc:	ba000002 	blt	57b0cc <_ZN9Character18updateSubAnimationEv+0x50>
  57b0c0:	e5d434a4 	ldrb	r3, [r4, #1188]
  57b0c4:	e3530000 	cmp	r3, #0	; 0x0
  57b0c8:	0a000014 	beq	57b120 <_ZN9Character18updateSubAnimationEv+0xa4>
  57b0cc:	e5941494 	ldr	r1, [r4, #1172]
  57b0d0:	e3510092 	cmp	r1, #146	; 0x92
  57b0d4:	0a000027 	beq	57b178 <_ZN9Character18updateSubAnimationEv+0xfc>
  57b0d8:	e3510007 	cmp	r1, #7	; 0x7
  57b0dc:	0a000025 	beq	57b178 <_ZN9Character18updateSubAnimationEv+0xfc>
  57b0e0:	e35100d4 	cmp	r1, #212	; 0xd4
  57b0e4:	03a010db 	moveq	r1, #219	; 0xdb
  57b0e8:	0a000002 	beq	57b0f8 <_ZN9Character18updateSubAnimationEv+0x7c>
  57b0ec:	e3510009 	cmp	r1, #9	; 0x9
  57b0f0:	03a0100a 	moveq	r1, #10	; 0xa
  57b0f4:	13a01059 	movne	r1, #89	; 0x59
  57b0f8:	e59fc0b4 	ldr	ip, [pc, #180]	; 57b1b4 <_ZN9Character18updateSubAnimationEv+0x138>
  57b0fc:	e1a00004 	mov	r0, r4
  57b100:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57b104:	e3a0307d 	mov	r3, #125	; 0x7d
  57b108:	e79fc00c 	ldr	ip, [pc, ip]
  57b10c:	e58dc000 	str	ip, [sp]
  57b110:	e3a0c000 	mov	ip, #0	; 0x0
  57b114:	e58dc004 	str	ip, [sp, #4]
  57b118:	ebfff058 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57b11c:	eaffffdd 	b	57b098 <_ZN9Character18updateSubAnimationEv+0x1c>
  57b120:	e5d434a6 	ldrb	r3, [r4, #1190]
  57b124:	e3530000 	cmp	r3, #0	; 0x0
  57b128:	1a00000b 	bne	57b15c <_ZN9Character18updateSubAnimationEv+0xe0>
  57b12c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b130:	e3a01000 	mov	r1, #0	; 0x0
  57b134:	e3a00001 	mov	r0, #1	; 0x1
  57b138:	e18460d3 	ldrd	r6, [r4, r3]
  57b13c:	e0062000 	and	r2, r6, r0
  57b140:	e0073001 	and	r3, r7, r1
  57b144:	e1921003 	orrs	r1, r2, r3
  57b148:	0affffd2 	beq	57b098 <_ZN9Character18updateSubAnimationEv+0x1c>
  57b14c:	ebf856b3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  57b150:	ebff6ded 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  57b154:	e3500000 	cmp	r0, #0	; 0x0
  57b158:	0affffce 	beq	57b098 <_ZN9Character18updateSubAnimationEv+0x1c>
  57b15c:	e59434bc 	ldr	r3, [r4, #1212]
  57b160:	e3530096 	cmp	r3, #150	; 0x96
  57b164:	13530001 	cmpne	r3, #1	; 0x1
  57b168:	0affffca 	beq	57b098 <_ZN9Character18updateSubAnimationEv+0x1c>
  57b16c:	e3530090 	cmp	r3, #144	; 0x90
  57b170:	1affffd5 	bne	57b0cc <_ZN9Character18updateSubAnimationEv+0x50>
  57b174:	eaffffc7 	b	57b098 <_ZN9Character18updateSubAnimationEv+0x1c>
  57b178:	e3a01095 	mov	r1, #149	; 0x95
  57b17c:	eaffffdd 	b	57b0f8 <_ZN9Character18updateSubAnimationEv+0x7c>
  57b180:	e59f1030 	ldr	r1, [pc, #48]	; 57b1b8 <_ZN9Character18updateSubAnimationEv+0x13c>
  57b184:	e3a020c0 	mov	r2, #192	; 0xc0
  57b188:	e3a03001 	mov	r3, #1	; 0x1
  57b18c:	e3a0004c 	mov	r0, #76	; 0x4c
  57b190:	e08f1001 	add	r1, pc, r1
  57b194:	ebf84444 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57b198:	e1a06000 	mov	r6, r0
  57b19c:	eb01a9c5 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57b1a0:	e1a00006 	mov	r0, r6
  57b1a4:	e5856000 	str	r6, [r5]
  57b1a8:	eb01aa13 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57b1ac:	eaffffc0 	b	57b0b4 <_ZN9Character18updateSubAnimationEv+0x38>
  57b1b0:	0090ea38 	.word	0x0090ea38
  57b1b4:	0090c6dc 	.word	0x0090c6dc
  57b1b8:	007bb868 	.word	0x007bb868
