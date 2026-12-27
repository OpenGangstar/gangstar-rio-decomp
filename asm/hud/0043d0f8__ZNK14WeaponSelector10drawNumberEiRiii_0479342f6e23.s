/* _ZNK14WeaponSelector10drawNumberEiRiii
 * WeaponSelector::drawNumber(int, int&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31727
 * Address: 0x0043d0f8  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31727
 * Status: analysis listing
 */

0043d0f8 <_ZNK14WeaponSelector10drawNumberEiRiii>:
  43d0f8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43d0fc:	e30acdae 	movw	ip, #44462	; 0xadae
  43d100:	e2814c27 	add	r4, r1, #9984	; 0x2700
  43d104:	e340c001 	movt	ip, #1	; 0x1
  43d108:	e284400f 	add	r4, r4, #15	; 0xf
  43d10c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  43d110:	e154000c 	cmp	r4, ip
  43d114:	e1a05000 	mov	r5, r0
  43d118:	e1a06002 	mov	r6, r2
  43d11c:	e58d300c 	str	r3, [sp, #12]
  43d120:	9a000001 	bls	43d12c <_ZNK14WeaponSelector10drawNumberEiRiii+0x34>
  43d124:	e28dd01c 	add	sp, sp, #28	; 0x1c
  43d128:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  43d12c:	e1a02001 	mov	r2, r1
  43d130:	e59f10bc 	ldr	r1, [pc, #188]	; 43d1f4 <_ZNK14WeaponSelector10drawNumberEiRiii+0xfc>
  43d134:	e28d7010 	add	r7, sp, #16	; 0x10
  43d138:	e1a00007 	mov	r0, r7
  43d13c:	e08f1001 	add	r1, pc, r1
  43d140:	ebfcd031 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  43d144:	e5dd9010 	ldrb	r9, [sp, #16]
  43d148:	e3590000 	cmp	r9, #0	; 0x0
  43d14c:	0afffff4 	beq	43d124 <_ZNK14WeaponSelector10drawNumberEiRiii+0x2c>
  43d150:	e3a04000 	mov	r4, #0	; 0x0
  43d154:	e2843001 	add	r3, r4, #1	; 0x1
  43d158:	e3530004 	cmp	r3, #4	; 0x4
  43d15c:	c3a01000 	movgt	r1, #0	; 0x0
  43d160:	d3a01001 	movle	r1, #1	; 0x1
  43d164:	e7d72003 	ldrb	r2, [r7, r3]
  43d168:	e3520000 	cmp	r2, #0	; 0x0
  43d16c:	03a01000 	moveq	r1, #0	; 0x0
  43d170:	e3510000 	cmp	r1, #0	; 0x0
  43d174:	16ef9072 	uxtbne	r9, r2
  43d178:	11a04003 	movne	r4, r3
  43d17c:	1afffff4 	bne	43d154 <_ZNK14WeaponSelector10drawNumberEiRiii+0x5c>
  43d180:	e0874004 	add	r4, r7, r4
  43d184:	ea000000 	b	43d18c <_ZNK14WeaponSelector10drawNumberEiRiii+0x94>
  43d188:	e5749001 	ldrb	r9, [r4, #-1]!
  43d18c:	e595b02c 	ldr	fp, [r5, #44]
  43d190:	e6af9079 	sxtb	r9, r9
  43d194:	e2899004 	add	r9, r9, #4	; 0x4
  43d198:	e5968000 	ldr	r8, [r6]
  43d19c:	e1a01009 	mov	r1, r9
  43d1a0:	e1a0000b 	mov	r0, fp
  43d1a4:	eb06b8c6 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  43d1a8:	e1a01009 	mov	r1, r9
  43d1ac:	e590a004 	ldr	sl, [r0, #4]
  43d1b0:	e1a0000b 	mov	r0, fp
  43d1b4:	eb06b8c2 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  43d1b8:	e59d300c 	ldr	r3, [sp, #12]
  43d1bc:	e1a01009 	mov	r1, r9
  43d1c0:	e5902000 	ldr	r2, [r0]
  43d1c4:	e3a00000 	mov	r0, #0	; 0x0
  43d1c8:	e58d0000 	str	r0, [sp]
  43d1cc:	e06aa002 	rsb	sl, sl, r2
  43d1d0:	e59d0040 	ldr	r0, [sp, #64]
  43d1d4:	e08a8008 	add	r8, sl, r8
  43d1d8:	e0602008 	rsb	r2, r0, r8
  43d1dc:	e5862000 	str	r2, [r6]
  43d1e0:	e595002c 	ldr	r0, [r5, #44]
  43d1e4:	eb06ba06 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43d1e8:	e1540007 	cmp	r4, r7
  43d1ec:	1affffe5 	bne	43d188 <_ZNK14WeaponSelector10drawNumberEiRiii+0x90>
  43d1f0:	eaffffcb 	b	43d124 <_ZNK14WeaponSelector10drawNumberEiRiii+0x2c>
  43d1f4:	00912cd4 	.word	0x00912cd4
