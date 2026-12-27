/* _ZN6Player4StopEv
 * Player::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2986
 * Address: 0x004b1ba4  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 2986
 * Status: analysis listing
 */

004b1ba4 <_ZN6Player4StopEv>:
  4b1ba4:	e92d4070 	push	{r4, r5, r6, lr}
  4b1ba8:	e3a05000 	mov	r5, #0	; 0x0
  4b1bac:	e1a04000 	mov	r4, r0
  4b1bb0:	e1a01005 	mov	r1, r5
  4b1bb4:	e5c05ba4 	strb	r5, [r0, #2980]
  4b1bb8:	e5805638 	str	r5, [r0, #1592]
  4b1bbc:	eb033b76 	bl	58099c <_ZN9Character11setClimbingEb>
  4b1bc0:	e5c45623 	strb	r5, [r4, #1571]
  4b1bc4:	e5943000 	ldr	r3, [r4]
  4b1bc8:	e1a00004 	mov	r0, r4
  4b1bcc:	e1a0e00f 	mov	lr, pc
  4b1bd0:	e593f144 	ldr	pc, [r3, #324]
  4b1bd4:	e1500005 	cmp	r0, r5
  4b1bd8:	0a000017 	beq	4b1c3c <_ZN6Player4StopEv+0x98>
  4b1bdc:	e5943884 	ldr	r3, [r4, #2180]
  4b1be0:	e3530000 	cmp	r3, #0	; 0x0
  4b1be4:	0a000003 	beq	4b1bf8 <_ZN6Player4StopEv+0x54>
  4b1be8:	e1a00003 	mov	r0, r3
  4b1bec:	e5933000 	ldr	r3, [r3]
  4b1bf0:	e1a0e00f 	mov	lr, pc
  4b1bf4:	e593f0c4 	ldr	pc, [r3, #196]
  4b1bf8:	e5943880 	ldr	r3, [r4, #2176]
  4b1bfc:	e5932000 	ldr	r2, [r3]
  4b1c00:	e3520000 	cmp	r2, #0	; 0x0
  4b1c04:	0a000006 	beq	4b1c24 <_ZN6Player4StopEv+0x80>
  4b1c08:	eddf7a0e 	flds	s15, [pc, #56]
  4b1c0c:	edc37a15 	fsts	s15, [r3, #84]
  4b1c10:	edc37a16 	fsts	s15, [r3, #88]
  4b1c14:	e5943880 	ldr	r3, [r4, #2176]
  4b1c18:	e5932000 	ldr	r2, [r3]
  4b1c1c:	e3520000 	cmp	r2, #0	; 0x0
  4b1c20:	1dc37a17 	fstsne	s15, [r3, #92]
  4b1c24:	e3a03000 	mov	r3, #0	; 0x0
  4b1c28:	e1a00004 	mov	r0, r4
  4b1c2c:	e5843b98 	str	r3, [r4, #2968]
  4b1c30:	e3a01001 	mov	r1, #1	; 0x1
  4b1c34:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b1c38:	ea031d6b 	b	5791ec <_ZN9Character11lowerWeaponEb>
  4b1c3c:	e1a00004 	mov	r0, r4
  4b1c40:	eb02e9db 	bl	56c3b4 <_ZN9Character4StopEv>
  4b1c44:	eaffffe4 	b	4b1bdc <_ZN6Player4StopEv+0x38>
  4b1c48:	00000000 	.word	0x00000000
