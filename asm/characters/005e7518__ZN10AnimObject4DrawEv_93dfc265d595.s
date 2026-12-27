/* _ZN10AnimObject4DrawEv
 * AnimObject::Draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15115
 * Address: 0x005e7518  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15115
 * Status: analysis listing
 */

005e7518 <_ZN10AnimObject4DrawEv>:
  5e7518:	e92d4010 	push	{r4, lr}
  5e751c:	e1a04000 	mov	r4, r0
  5e7520:	e5900028 	ldr	r0, [r0, #40]
  5e7524:	e24dd008 	sub	sp, sp, #8	; 0x8
  5e7528:	e3500000 	cmp	r0, #0	; 0x0
  5e752c:	0a000013 	beq	5e7580 <_ZN10AnimObject4DrawEv+0x68>
  5e7530:	e5941010 	ldr	r1, [r4, #16]
  5e7534:	e3510000 	cmp	r1, #0	; 0x0
  5e7538:	ba000010 	blt	5e7580 <_ZN10AnimObject4DrawEv+0x68>
  5e753c:	edd47a05 	flds	s15, [r4, #20]
  5e7540:	eefd7ae7 	ftosizs	s15, s15
  5e7544:	ee172a90 	fmrs	r2, s15
  5e7548:	eb000fe1 	bl	5eb4d4 <_ZN7ASprite9GetAFrameEii>
  5e754c:	ed947a01 	flds	s14, [r4, #4]
  5e7550:	eebd7ac7 	ftosizs	s14, s14
  5e7554:	edd47a02 	flds	s15, [r4, #8]
  5e7558:	e5943028 	ldr	r3, [r4, #40]
  5e755c:	e5941010 	ldr	r1, [r4, #16]
  5e7560:	eefd7ae7 	ftosizs	s15, s15
  5e7564:	edcd7a00 	fsts	s15, [sp]
  5e7568:	e1a02000 	mov	r2, r0
  5e756c:	e1a00003 	mov	r0, r3
  5e7570:	e3a03000 	mov	r3, #0	; 0x0
  5e7574:	e58d3004 	str	r3, [sp, #4]
  5e7578:	ee173a10 	fmrs	r3, s14
  5e757c:	eb001105 	bl	5eb998 <_ZNK7ASprite11PaintAFrameEiiiii>
  5e7580:	e28dd008 	add	sp, sp, #8	; 0x8
  5e7584:	e8bd8010 	pop	{r4, pc}
