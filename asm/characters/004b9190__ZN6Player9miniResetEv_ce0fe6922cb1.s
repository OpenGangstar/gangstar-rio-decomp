/* _ZN6Player9miniResetEv
 * Player::miniReset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5897
 * Address: 0x004b9190  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5897
 * Status: analysis listing
 */

004b9190 <_ZN6Player9miniResetEv>:
  4b9190:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b9194:	e3a03000 	mov	r3, #0	; 0x0
  4b9198:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b919c:	e1a04000 	mov	r4, r0
  4b91a0:	e5c0377e 	strb	r3, [r0, #1918]
  4b91a4:	e5c0377d 	strb	r3, [r0, #1917]
  4b91a8:	e5c0377c 	strb	r3, [r0, #1916]
  4b91ac:	e5903000 	ldr	r3, [r0]
  4b91b0:	e1a0e00f 	mov	lr, pc
  4b91b4:	e593f17c 	ldr	pc, [r3, #380]
  4b91b8:	ebfe553f 	bl	44e6bc <_ZN12AIController5resetEv>
  4b91bc:	e5943884 	ldr	r3, [r4, #2180]
  4b91c0:	e3530000 	cmp	r3, #0	; 0x0
  4b91c4:	0a000007 	beq	4b91e8 <_ZN6Player9miniResetEv+0x58>
  4b91c8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b91cc:	e3a00c01 	mov	r0, #256	; 0x100
  4b91d0:	e3a01000 	mov	r1, #0	; 0x0
  4b91d4:	e18460d3 	ldrd	r6, [r4, r3]
  4b91d8:	e0062000 	and	r2, r6, r0
  4b91dc:	e0073001 	and	r3, r7, r1
  4b91e0:	e3520c01 	cmp	r2, #256	; 0x100
  4b91e4:	0a000022 	beq	4b9274 <_ZN6Player9miniResetEv+0xe4>
  4b91e8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b91ec:	e3a0104f 	mov	r1, #79	; 0x4f
  4b91f0:	e3a0307d 	mov	r3, #125	; 0x7d
  4b91f4:	e1a00004 	mov	r0, r4
  4b91f8:	e3a0c001 	mov	ip, #1	; 0x1
  4b91fc:	e3a05000 	mov	r5, #0	; 0x0
  4b9200:	e58dc004 	str	ip, [sp, #4]
  4b9204:	e30c6ccd 	movw	r6, #52429	; 0xcccd
  4b9208:	e58d5000 	str	r5, [sp]
  4b920c:	eb02f81b 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b9210:	e1a00004 	mov	r0, r4
  4b9214:	e3436fec 	movt	r6, #16364	; 0x3fec
  4b9218:	eb02d6ec 	bl	56edd0 <_ZN9Character9resetMassEv>
  4b921c:	e1a00004 	mov	r0, r4
  4b9220:	eb02da3b 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  4b9224:	e5943000 	ldr	r3, [r4]
  4b9228:	e1a00004 	mov	r0, r4
  4b922c:	e1a0e00f 	mov	lr, pc
  4b9230:	e593f08c 	ldr	pc, [r3, #140]
  4b9234:	e1a01006 	mov	r1, r6
  4b9238:	e5903078 	ldr	r3, [r0, #120]
  4b923c:	e5930024 	ldr	r0, [r3, #36]
  4b9240:	eb12bae5 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  4b9244:	e5943000 	ldr	r3, [r4]
  4b9248:	e1a00004 	mov	r0, r4
  4b924c:	e1a0e00f 	mov	lr, pc
  4b9250:	e593f08c 	ldr	pc, [r3, #140]
  4b9254:	e58060ac 	str	r6, [r0, #172]
  4b9258:	e584588c 	str	r5, [r4, #2188]
  4b925c:	e5845888 	str	r5, [r4, #2184]
  4b9260:	e3a03001 	mov	r3, #1	; 0x1
  4b9264:	e5c43622 	strb	r3, [r4, #1570]
  4b9268:	e5c43621 	strb	r3, [r4, #1569]
  4b926c:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b9270:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b9274:	e3530000 	cmp	r3, #0	; 0x0
  4b9278:	1affffda 	bne	4b91e8 <_ZN6Player9miniResetEv+0x58>
  4b927c:	eafffff7 	b	4b9260 <_ZN6Player9miniResetEv+0xd0>
