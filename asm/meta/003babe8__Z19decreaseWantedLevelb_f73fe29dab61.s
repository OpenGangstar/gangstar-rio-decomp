/* _Z19decreaseWantedLevelb
 * decreaseWantedLevel(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6809
 * Address: 0x003babe8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:decreaseWantedLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6809
 * Status: analysis listing
 */

003babe8 <_Z19decreaseWantedLevelb>:
  3babe8:	e59f305c 	ldr	r3, [pc, #92]	; 3bac4c <_Z19decreaseWantedLevelb+0x64>
  3babec:	e92d4070 	push	{r4, r5, r6, lr}
  3babf0:	e79f4003 	ldr	r4, [pc, r3]
  3babf4:	e5945000 	ldr	r5, [r4]
  3babf8:	e3550000 	cmp	r5, #0	; 0x0
  3babfc:	0a000005 	beq	3bac18 <_Z19decreaseWantedLevelb+0x30>
  3bac00:	e5951004 	ldr	r1, [r5, #4]
  3bac04:	e2511001 	subs	r1, r1, #1	; 0x1
  3bac08:	48bd8070 	popmi	{r4, r5, r6, pc}
  3bac0c:	e1a00005 	mov	r0, r5
  3bac10:	e8bd4070 	pop	{r4, r5, r6, lr}
  3bac14:	ea025a4a 	b	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  3bac18:	e59f1030 	ldr	r1, [pc, #48]	; 3bac50 <_Z19decreaseWantedLevelb+0x68>
  3bac1c:	e3a02085 	mov	r2, #133	; 0x85
  3bac20:	e3a03001 	mov	r3, #1	; 0x1
  3bac24:	e3a00080 	mov	r0, #128	; 0x80
  3bac28:	e08f1001 	add	r1, pc, r1
  3bac2c:	ebff459e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bac30:	e1a05000 	mov	r5, r0
  3bac34:	eb025895 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  3bac38:	e5845000 	str	r5, [r4]
  3bac3c:	e5951004 	ldr	r1, [r5, #4]
  3bac40:	e2511001 	subs	r1, r1, #1	; 0x1
  3bac44:	5afffff0 	bpl	3bac0c <_Z19decreaseWantedLevelb+0x24>
  3bac48:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bac4c:	00acd508 	.word	0x00acd508
  3bac50:	0096f33c 	.word	0x0096f33c
