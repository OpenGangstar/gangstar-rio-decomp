/* _ZN9Character19onAnimationInteruptEPS_
 * Character::onAnimationInterupt(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31860
 * Address: 0x005639f0  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31860
 * Status: analysis listing
 */

005639f0 <_ZN9Character19onAnimationInteruptEPS_>:
  5639f0:	e92d4070 	push	{r4, r5, r6, lr}
  5639f4:	e5903494 	ldr	r3, [r0, #1172]
  5639f8:	e59f4084 	ldr	r4, [pc, #132]	; 563a84 <_ZN9Character19onAnimationInteruptEPS_+0x94>
  5639fc:	e1a05000 	mov	r5, r0
  563a00:	e3530001 	cmp	r3, #1	; 0x1
  563a04:	e08f4004 	add	r4, pc, r4
  563a08:	b8bd8070 	poplt	{r4, r5, r6, pc}
  563a0c:	e3530006 	cmp	r3, #6	; 0x6
  563a10:	ca000010 	bgt	563a58 <_ZN9Character19onAnimationInteruptEPS_+0x68>
  563a14:	e59f306c 	ldr	r3, [pc, #108]	; 563a88 <_ZN9Character19onAnimationInteruptEPS_+0x98>
  563a18:	e7943003 	ldr	r3, [r4, r3]
  563a1c:	e5d33000 	ldrb	r3, [r3]
  563a20:	e3530000 	cmp	r3, #0	; 0x0
  563a24:	08bd8070 	popeq	{r4, r5, r6, pc}
  563a28:	eb001cb5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  563a2c:	e3500000 	cmp	r0, #0	; 0x0
  563a30:	08bd8070 	popeq	{r4, r5, r6, pc}
  563a34:	e1a00005 	mov	r0, r5
  563a38:	eb006709 	bl	57d664 <_ZN9Character10isFallDownEv>
  563a3c:	e3500000 	cmp	r0, #0	; 0x0
  563a40:	08bd8070 	popeq	{r4, r5, r6, pc}
  563a44:	e59f3040 	ldr	r3, [pc, #64]	; 563a8c <_ZN9Character19onAnimationInteruptEPS_+0x9c>
  563a48:	e7943003 	ldr	r3, [r4, r3]
  563a4c:	e5930000 	ldr	r0, [r3]
  563a50:	e8bd4070 	pop	{r4, r5, r6, lr}
  563a54:	eafd554d 	b	4b8f90 <_ZN6Player12grenadeAbortEv>
  563a58:	e35300a3 	cmp	r3, #163	; 0xa3
  563a5c:	18bd8070 	popne	{r4, r5, r6, pc}
  563a60:	e59f3020 	ldr	r3, [pc, #32]	; 563a88 <_ZN9Character19onAnimationInteruptEPS_+0x98>
  563a64:	e7943003 	ldr	r3, [r4, r3]
  563a68:	e5d33000 	ldrb	r3, [r3]
  563a6c:	e3530000 	cmp	r3, #0	; 0x0
  563a70:	08bd8070 	popeq	{r4, r5, r6, pc}
  563a74:	eb001ca2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  563a78:	e3500000 	cmp	r0, #0	; 0x0
  563a7c:	08bd8070 	popeq	{r4, r5, r6, pc}
  563a80:	eaffffef 	b	563a44 <_ZN9Character19onAnimationInteruptEPS_+0x54>
  563a84:	00921aa0 	.word	0x00921aa0
  563a88:	00003768 	.word	0x00003768
  563a8c:	00003748 	.word	0x00003748
