/* _Z17CalcPriceDiscountddidd
 * CalcPriceDiscount(double, double, int, double, double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13426
 * Address: 0x00599708  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CalcPriceDiscount
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13426
 * Status: analysis listing
 */

00599708 <_Z17CalcPriceDiscountddidd>:
  599708:	ec432b16 	vmov	d6, r2, r3
  59970c:	ec410b17 	vmov	d7, r0, r1
  599710:	eeb47bc6 	fcmped	d7, d6
  599714:	e59d3000 	ldr	r3, [sp]
  599718:	ed9d5b02 	vldr	d5, [sp, #8]
  59971c:	ed9d4b04 	vldr	d4, [sp, #16]
  599720:	eef1fa10 	fmstat
  599724:	ca000011 	bgt	599770 <_Z17CalcPriceDiscountddidd+0x68>
  599728:	e3530000 	cmp	r3, #0	; 0x0
  59972c:	0a00000d 	beq	599768 <_Z17CalcPriceDiscountddidd+0x60>
  599730:	ee847b05 	fdivd	d7, d4, d5
  599734:	eeb57b40 	fcmpzd	d7
  599738:	eef1fa10 	fmstat
  59973c:	0a000009 	beq	599768 <_Z17CalcPriceDiscountddidd+0x60>
  599740:	ee043a90 	fmsr	s9, r3
  599744:	eeb85be4 	fsitod	d5, s9
  599748:	ee856b06 	fdivd	d6, d5, d6
  59974c:	ee866b07 	fdivd	d6, d6, d7
  599750:	eeb77b00 	fconstd	d7, #112
  599754:	ee366b47 	fsubd	d6, d6, d7
  599758:	ed9f7b0a 	vldr	d7, [pc, #40]	; 599788 <_Z17CalcPriceDiscountddidd+0x80>
  59975c:	ee267b07 	fmuld	d7, d6, d7
  599760:	ec510b17 	vmov	r0, r1, d7
  599764:	eafffedd 	b	5992e0 <_Z24NormalizeDiscountPercentd>
  599768:	ed9f7b08 	vldr	d7, [pc, #32]	; 599790 <_Z17CalcPriceDiscountddidd+0x88>
  59976c:	eafffffb 	b	599760 <_Z17CalcPriceDiscountddidd+0x58>
  599770:	ee376b46 	fsubd	d6, d7, d6
  599774:	ed9f5b03 	vldr	d5, [pc, #12]	; 599788 <_Z17CalcPriceDiscountddidd+0x80>
  599778:	ee266b05 	fmuld	d6, d6, d5
  59977c:	ee867b07 	fdivd	d7, d6, d7
  599780:	eafffff6 	b	599760 <_Z17CalcPriceDiscountddidd+0x58>
  599784:	e320f000 	nop	{0}
  599788:	00000000 	.word	0x00000000
  59978c:	40590000 	.word	0x40590000
  599790:	00000000 	.word	0x00000000
  599794:	00000000 	.word	0x00000000
