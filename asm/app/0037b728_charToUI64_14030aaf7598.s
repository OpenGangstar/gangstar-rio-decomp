/* charToUI64
 * charToUI64
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15432
 * Address: 0x0037b728  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:charToUI64
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15432
 * Status: analysis listing
 */

0037b728 <charToUI64>:
  37b728:	e3510000 	cmp	r1, #0	; 0x0
  37b72c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  37b730:	ed2d8b02 	vstmdb	sp!, {d8}
  37b734:	e3a04000 	mov	r4, #0	; 0x0
  37b738:	e3a05000 	mov	r5, #0	; 0x0
  37b73c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  37b740:	e1a08000 	mov	r8, r0
  37b744:	e1c040f0 	strd	r4, [r0]
  37b748:	da00001e 	ble	37b7c8 <charToUI64+0xa0>
  37b74c:	e1cd40f0 	strd	r4, [sp]
  37b750:	e1a0a002 	mov	sl, r2
  37b754:	e59d6004 	ldr	r6, [sp, #4]
  37b758:	e2414001 	sub	r4, r1, #1	; 0x1
  37b75c:	e59d5000 	ldr	r5, [sp]
  37b760:	ee064a90 	fmsr	s13, r4
  37b764:	eeb86be6 	fsitod	d6, s13
  37b768:	e3001000 	movw	r1, #0	; 0x0
  37b76c:	e3a00000 	mov	r0, #0	; 0x0
  37b770:	e3441024 	movt	r1, #16420	; 0x4024
  37b774:	e4da7001 	ldrb	r7, [sl], #1
  37b778:	e2444001 	sub	r4, r4, #1	; 0x1
  37b77c:	e6af7077 	sxtb	r7, r7
  37b780:	e2477030 	sub	r7, r7, #48	; 0x30
  37b784:	ec532b16 	vmov	r2, r3, d6
  37b788:	ebffd654 	bl	3710e0 <pow@plt>
  37b78c:	ec410b18 	vmov	d8, r0, r1
  37b790:	e1a00005 	mov	r0, r5
  37b794:	e1a01006 	mov	r1, r6
  37b798:	eb0019d4 	bl	381ef0 <__aeabi_ul2d>
  37b79c:	ee077a10 	fmsr	s14, r7
  37b7a0:	eeb87bc7 	fsitod	d7, s14
  37b7a4:	ec410b16 	vmov	d6, r0, r1
  37b7a8:	ee076b08 	fmacd	d6, d7, d8
  37b7ac:	ec510b16 	vmov	r0, r1, d6
  37b7b0:	eb0025ca 	bl	384ee0 <__aeabi_d2ulz>
  37b7b4:	e3740001 	cmn	r4, #1	; 0x1
  37b7b8:	e1a05000 	mov	r5, r0
  37b7bc:	e1a06001 	mov	r6, r1
  37b7c0:	e8880003 	stm	r8, {r0, r1}
  37b7c4:	1affffe5 	bne	37b760 <charToUI64+0x38>
  37b7c8:	e28dd00c 	add	sp, sp, #12	; 0xc
  37b7cc:	ecbd8b02 	vldmia	sp!, {d8}
  37b7d0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
