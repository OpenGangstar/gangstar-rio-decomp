/* _ZN6Player12pollForCoverEv
 * Player::pollForCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28707
 * Address: 0x004b5bd8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28707
 * Status: analysis listing
 */

004b5bd8 <_ZN6Player12pollForCoverEv>:
  4b5bd8:	e92d4070 	push	{r4, r5, r6, lr}
  4b5bdc:	e59f406c 	ldr	r4, [pc, #108]	; 4b5c50 <_ZN6Player12pollForCoverEv+0x78>
  4b5be0:	e59f506c 	ldr	r5, [pc, #108]	; 4b5c54 <_ZN6Player12pollForCoverEv+0x7c>
  4b5be4:	e1a06000 	mov	r6, r0
  4b5be8:	e08f4004 	add	r4, pc, r4
  4b5bec:	eb02dc01 	bl	56cbf8 <_ZN9Character12pollForCoverEv>
  4b5bf0:	e7943005 	ldr	r3, [r4, r5]
  4b5bf4:	e5d33000 	ldrb	r3, [r3]
  4b5bf8:	e3530000 	cmp	r3, #0	; 0x0
  4b5bfc:	18bd8070 	popne	{r4, r5, r6, pc}
  4b5c00:	ebfeaca5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b5c04:	e5903000 	ldr	r3, [r0]
  4b5c08:	e3130001 	tst	r3, #1	; 0x1
  4b5c0c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b5c10:	e59635ac 	ldr	r3, [r6, #1452]
  4b5c14:	e3530000 	cmp	r3, #0	; 0x0
  4b5c18:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b5c1c:	e5933020 	ldr	r3, [r3, #32]
  4b5c20:	e59330a4 	ldr	r3, [r3, #164]
  4b5c24:	e5933000 	ldr	r3, [r3]
  4b5c28:	e3530000 	cmp	r3, #0	; 0x0
  4b5c2c:	0a000003 	beq	4b5c40 <_ZN6Player12pollForCoverEv+0x68>
  4b5c30:	e593304c 	ldr	r3, [r3, #76]
  4b5c34:	e5d33020 	ldrb	r3, [r3, #32]
  4b5c38:	e3530000 	cmp	r3, #0	; 0x0
  4b5c3c:	18bd8070 	popne	{r4, r5, r6, pc}
  4b5c40:	e7943005 	ldr	r3, [r4, r5]
  4b5c44:	e3a02001 	mov	r2, #1	; 0x1
  4b5c48:	e5c32000 	strb	r2, [r3]
  4b5c4c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b5c50:	009cf8bc 	.word	0x009cf8bc
  4b5c54:	00002d44 	.word	0x00002d44
