/* _ZN12AIController5resetEv
 * AIController::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14338
 * Address: 0x0044e6bc  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14338
 * Status: analysis listing
 */

0044e6bc <_ZN12AIController5resetEv>:
  44e6bc:	e92d4070 	push	{r4, r5, r6, lr}
  44e6c0:	e59030c0 	ldr	r3, [r0, #192]
  44e6c4:	e1a04000 	mov	r4, r0
  44e6c8:	e3530000 	cmp	r3, #0	; 0x0
  44e6cc:	0a00000d 	beq	44e708 <_ZN12AIController5resetEv+0x4c>
  44e6d0:	e5902180 	ldr	r2, [r0, #384]
  44e6d4:	e3a0505c 	mov	r5, #92	; 0x5c
  44e6d8:	ea000002 	b	44e6e8 <_ZN12AIController5resetEv+0x2c>
  44e6dc:	ebfffe60 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e6e0:	e59430c0 	ldr	r3, [r4, #192]
  44e6e4:	e5942180 	ldr	r2, [r4, #384]
  44e6e8:	e2433001 	sub	r3, r3, #1	; 0x1
  44e6ec:	e0202395 	mla	r0, r5, r3, r2
  44e6f0:	e5901058 	ldr	r1, [r0, #88]
  44e6f4:	e3510000 	cmp	r1, #0	; 0x0
  44e6f8:	1afffff7 	bne	44e6dc <_ZN12AIController5resetEv+0x20>
  44e6fc:	e3530000 	cmp	r3, #0	; 0x0
  44e700:	e58430c0 	str	r3, [r4, #192]
  44e704:	1afffff7 	bne	44e6e8 <_ZN12AIController5resetEv+0x2c>
  44e708:	e594017c 	ldr	r0, [r4, #380]
  44e70c:	e3a0505c 	mov	r5, #92	; 0x5c
  44e710:	ea000001 	b	44e71c <_ZN12AIController5resetEv+0x60>
  44e714:	ebfffe52 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e718:	e594017c 	ldr	r0, [r4, #380]
  44e71c:	e5943184 	ldr	r3, [r4, #388]
  44e720:	e0203095 	mla	r0, r5, r0, r3
  44e724:	e5903058 	ldr	r3, [r0, #88]
  44e728:	e3530000 	cmp	r3, #0	; 0x0
  44e72c:	cafffff8 	bgt	44e714 <_ZN12AIController5resetEv+0x58>
  44e730:	e3a03000 	mov	r3, #0	; 0x0
  44e734:	e584317c 	str	r3, [r4, #380]
  44e738:	e8bd8070 	pop	{r4, r5, r6, pc}
