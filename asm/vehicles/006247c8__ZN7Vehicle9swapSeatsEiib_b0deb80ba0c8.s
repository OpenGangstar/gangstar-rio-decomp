/* _ZN7Vehicle9swapSeatsEiib
 * Vehicle::swapSeats(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13260
 * Address: 0x006247c8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13260
 * Status: analysis listing
 */

006247c8 <_ZN7Vehicle9swapSeatsEiib>:
  6247c8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6247cc:	e1a07003 	mov	r7, r3
  6247d0:	e59037d0 	ldr	r3, [r0, #2000]
  6247d4:	e1a04000 	mov	r4, r0
  6247d8:	e1a05001 	mov	r5, r1
  6247dc:	e1a06002 	mov	r6, r2
  6247e0:	e1530001 	cmp	r3, r1
  6247e4:	b8bd87f0 	poplt	{r4, r5, r6, r7, r8, r9, sl, pc}
  6247e8:	e1530002 	cmp	r3, r2
  6247ec:	b8bd87f0 	poplt	{r4, r5, r6, r7, r8, r9, sl, pc}
  6247f0:	ebffed7c 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  6247f4:	e1a01006 	mov	r1, r6
  6247f8:	e1a0a000 	mov	sl, r0
  6247fc:	e1a00004 	mov	r0, r4
  624800:	ebffed78 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  624804:	e3550000 	cmp	r5, #0	; 0x0
  624808:	e1a08000 	mov	r8, r0
  62480c:	ba000005 	blt	624828 <_ZN7Vehicle9swapSeatsEiib+0x60>
  624810:	e59437d0 	ldr	r3, [r4, #2000]
  624814:	e1550003 	cmp	r5, r3
  624818:	b0852105 	addlt	r2, r5, r5, lsl #2
  62481c:	b3a01000 	movlt	r1, #0	; 0x0
  624820:	b59437dc 	ldrlt	r3, [r4, #2012]
  624824:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  624828:	e3560000 	cmp	r6, #0	; 0x0
  62482c:	ba000005 	blt	624848 <_ZN7Vehicle9swapSeatsEiib+0x80>
  624830:	e59437d0 	ldr	r3, [r4, #2000]
  624834:	e1560003 	cmp	r6, r3
  624838:	b0862106 	addlt	r2, r6, r6, lsl #2
  62483c:	b3a01000 	movlt	r1, #0	; 0x0
  624840:	b59437dc 	ldrlt	r3, [r4, #2012]
  624844:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  624848:	e1a00004 	mov	r0, r4
  62484c:	e1a0100a 	mov	r1, sl
  624850:	e1a02005 	mov	r2, r5
  624854:	e1a03006 	mov	r3, r6
  624858:	ebffff7c 	bl	624650 <_ZN7Vehicle9swapSeatsEP9Characterii>
  62485c:	e1a00004 	mov	r0, r4
  624860:	e1a01008 	mov	r1, r8
  624864:	e1a02006 	mov	r2, r6
  624868:	e1a03005 	mov	r3, r5
  62486c:	ebffff77 	bl	624650 <_ZN7Vehicle9swapSeatsEP9Characterii>
  624870:	e3570000 	cmp	r7, #0	; 0x0
  624874:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  624878:	e3580000 	cmp	r8, #0	; 0x0
  62487c:	135a0000 	cmpne	sl, #0	; 0x0
  624880:	158467c8 	strne	r6, [r4, #1992]
  624884:	158457c4 	strne	r5, [r4, #1988]
  624888:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
