/* _ZN6Player14clearGotoCoverEv
 * Player::clearGotoCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33271
 * Address: 0x004b5ce8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 33271
 * Status: analysis listing
 */

004b5ce8 <_ZN6Player14clearGotoCoverEv>:
  4b5ce8:	e92d40d0 	push	{r4, r6, r7, lr}
  4b5cec:	e5903670 	ldr	r3, [r0, #1648]
  4b5cf0:	e1a04000 	mov	r4, r0
  4b5cf4:	e3a01000 	mov	r1, #0	; 0x0
  4b5cf8:	e3c33020 	bic	r3, r3, #32	; 0x20
  4b5cfc:	e5803670 	str	r3, [r0, #1648]
  4b5d00:	eb037821 	bl	593d8c <_ZN9Character14hasDestinationEb>
  4b5d04:	e5943884 	ldr	r3, [r4, #2180]
  4b5d08:	e3530000 	cmp	r3, #0	; 0x0
  4b5d0c:	0a000007 	beq	4b5d30 <_ZN6Player14clearGotoCoverEv+0x48>
  4b5d10:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b5d14:	e3a00c01 	mov	r0, #256	; 0x100
  4b5d18:	e3a01000 	mov	r1, #0	; 0x0
  4b5d1c:	e18460d3 	ldrd	r6, [r4, r3]
  4b5d20:	e0062000 	and	r2, r6, r0
  4b5d24:	e0073001 	and	r3, r7, r1
  4b5d28:	e3520c01 	cmp	r2, #256	; 0x100
  4b5d2c:	0a000006 	beq	4b5d4c <_ZN6Player14clearGotoCoverEv+0x64>
  4b5d30:	e3a01000 	mov	r1, #0	; 0x0
  4b5d34:	e1a00004 	mov	r0, r4
  4b5d38:	e5943000 	ldr	r3, [r4]
  4b5d3c:	e1a02001 	mov	r2, r1
  4b5d40:	e1a0e00f 	mov	lr, pc
  4b5d44:	e593f18c 	ldr	pc, [r3, #396]
  4b5d48:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4b5d4c:	e3530000 	cmp	r3, #0	; 0x0
  4b5d50:	08bd80d0 	popeq	{r4, r6, r7, pc}
  4b5d54:	eafffff5 	b	4b5d30 <_ZN6Player14clearGotoCoverEv+0x48>
