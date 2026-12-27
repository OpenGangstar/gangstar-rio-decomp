/* _Z19increaseWantedLevelb
 * increaseWantedLevel(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29026
 * Address: 0x003bab70  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:increaseWantedLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29026
 * Status: analysis listing
 */

003bab70 <_Z19increaseWantedLevelb>:
  3bab70:	e59f3068 	ldr	r3, [pc, #104]	; 3babe0 <_Z19increaseWantedLevelb+0x70>
  3bab74:	e92d4070 	push	{r4, r5, r6, lr}
  3bab78:	e79f4003 	ldr	r4, [pc, r3]
  3bab7c:	e5945000 	ldr	r5, [r4]
  3bab80:	e3550000 	cmp	r5, #0	; 0x0
  3bab84:	0a000007 	beq	3baba8 <_Z19increaseWantedLevelb+0x38>
  3bab88:	e5954004 	ldr	r4, [r5, #4]
  3bab8c:	e2844001 	add	r4, r4, #1	; 0x1
  3bab90:	e3540005 	cmp	r4, #5	; 0x5
  3bab94:	c8bd8070 	popgt	{r4, r5, r6, pc}
  3bab98:	ebff58f1 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3bab9c:	e1a01004 	mov	r1, r4
  3baba0:	e8bd4070 	pop	{r4, r5, r6, lr}
  3baba4:	ea0259cd 	b	4512e0 <_ZN18WantedLevelManager14setWantedLevelEi>
  3baba8:	e59f1034 	ldr	r1, [pc, #52]	; 3babe4 <_Z19increaseWantedLevelb+0x74>
  3babac:	e3a02085 	mov	r2, #133	; 0x85
  3babb0:	e3a03001 	mov	r3, #1	; 0x1
  3babb4:	e3a00080 	mov	r0, #128	; 0x80
  3babb8:	e08f1001 	add	r1, pc, r1
  3babbc:	ebff45ba 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3babc0:	e1a05000 	mov	r5, r0
  3babc4:	eb0258b1 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  3babc8:	e5845000 	str	r5, [r4]
  3babcc:	e5954004 	ldr	r4, [r5, #4]
  3babd0:	e2844001 	add	r4, r4, #1	; 0x1
  3babd4:	e3540005 	cmp	r4, #5	; 0x5
  3babd8:	c8bd8070 	popgt	{r4, r5, r6, pc}
  3babdc:	eaffffed 	b	3bab98 <_Z19increaseWantedLevelb+0x28>
  3babe0:	00acd580 	.word	0x00acd580
  3babe4:	0096f3ac 	.word	0x0096f3ac
