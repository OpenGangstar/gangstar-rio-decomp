/* _ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_
 * WriteStream& operator<< <CollisionBodyDef>(WriteStream&, CollisionBodyDef const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3805
 * Address: 0x0052ac00  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3805
 * Status: analysis listing
 */

0052ac00 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_>:
  52ac00:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  52ac04:	e1a04001 	mov	r4, r1
  52ac08:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52ac0c:	e281100c 	add	r1, r1, #12	; 0xc
  52ac10:	e1a05000 	mov	r5, r0
  52ac14:	eb0075cc 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52ac18:	e2841004 	add	r1, r4, #4	; 0x4
  52ac1c:	eb0075ca 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52ac20:	e2841008 	add	r1, r4, #8	; 0x8
  52ac24:	eb0075c8 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52ac28:	e594302c 	ldr	r3, [r4, #44]
  52ac2c:	e28d1008 	add	r1, sp, #8	; 0x8
  52ac30:	e1a00005 	mov	r0, r5
  52ac34:	e2533000 	subs	r3, r3, #0	; 0x0
  52ac38:	13a03001 	movne	r3, #1	; 0x1
  52ac3c:	e5613001 	strb	r3, [r1, #-1]!
  52ac40:	ebfffef9 	bl	52a82c <_ZlsIbER11WriteStreamS1_RKT_>
  52ac44:	e5dd3007 	ldrb	r3, [sp, #7]
  52ac48:	e3530000 	cmp	r3, #0	; 0x0
  52ac4c:	1a000022 	bne	52acdc <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0xdc>
  52ac50:	e5946040 	ldr	r6, [r4, #64]
  52ac54:	e594203c 	ldr	r2, [r4, #60]
  52ac58:	e5d53004 	ldrb	r3, [r5, #4]
  52ac5c:	e0626006 	rsb	r6, r2, r6
  52ac60:	e3530000 	cmp	r3, #0	; 0x0
  52ac64:	e1a06146 	asr	r6, r6, #2
  52ac68:	e58d6000 	str	r6, [sp]
  52ac6c:	0a000006 	beq	52ac8c <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0x8c>
  52ac70:	e1a03c26 	lsr	r3, r6, #24
  52ac74:	e20618ff 	and	r1, r6, #16711680	; 0xff0000
  52ac78:	e1833c06 	orr	r3, r3, r6, lsl #24
  52ac7c:	e2062cff 	and	r2, r6, #65280	; 0xff00
  52ac80:	e1833421 	orr	r3, r3, r1, lsr #8
  52ac84:	e1833402 	orr	r3, r3, r2, lsl #8
  52ac88:	e58d3000 	str	r3, [sp]
  52ac8c:	e5953000 	ldr	r3, [r5]
  52ac90:	e1a00005 	mov	r0, r5
  52ac94:	e1a0100d 	mov	r1, sp
  52ac98:	e3a02004 	mov	r2, #4	; 0x4
  52ac9c:	e1a0e00f 	mov	lr, pc
  52aca0:	e593f000 	ldr	pc, [r3]
  52aca4:	e3560000 	cmp	r6, #0	; 0x0
  52aca8:	0a000008 	beq	52acd0 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0xd0>
  52acac:	da000007 	ble	52acd0 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0xd0>
  52acb0:	e3a07000 	mov	r7, #0	; 0x0
  52acb4:	e594303c 	ldr	r3, [r4, #60]
  52acb8:	e1a00005 	mov	r0, r5
  52acbc:	e7931107 	ldr	r1, [r3, r7, lsl #2]
  52acc0:	e2877001 	add	r7, r7, #1	; 0x1
  52acc4:	ebffff1f 	bl	52a948 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_>
  52acc8:	e1570006 	cmp	r7, r6
  52accc:	1afffff8 	bne	52acb4 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0xb4>
  52acd0:	e1a00005 	mov	r0, r5
  52acd4:	e28dd00c 	add	sp, sp, #12	; 0xc
  52acd8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  52acdc:	e1a00005 	mov	r0, r5
  52ace0:	e594102c 	ldr	r1, [r4, #44]
  52ace4:	ebfffedf 	bl	52a868 <_ZlsI13Box2DUserInfoER11WriteStreamS2_RKT_>
  52ace8:	eaffffd8 	b	52ac50 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_+0x50>
