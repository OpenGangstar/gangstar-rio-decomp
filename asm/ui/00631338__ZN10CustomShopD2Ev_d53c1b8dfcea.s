/* _ZN10CustomShopD2Ev
 * CustomShop::~CustomShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34234
 * Address: 0x00631338  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34234
 * Status: analysis listing
 */

00631338 <_ZN10CustomShopD2Ev>:
  631338:	e59f3064 	ldr	r3, [pc, #100]	; 6313a4 <_ZN10CustomShopD2Ev+0x6c>
  63133c:	e59f2064 	ldr	r2, [pc, #100]	; 6313a8 <_ZN10CustomShopD2Ev+0x70>
  631340:	e92d4010 	push	{r4, lr}
  631344:	e08f3003 	add	r3, pc, r3
  631348:	e1a04000 	mov	r4, r0
  63134c:	e5900024 	ldr	r0, [r0, #36]
  631350:	e7932002 	ldr	r2, [r3, r2]
  631354:	e3500000 	cmp	r0, #0	; 0x0
  631358:	e2822008 	add	r2, r2, #8	; 0x8
  63135c:	e5842000 	str	r2, [r4]
  631360:	0a000001 	beq	63136c <_ZN10CustomShopD2Ev+0x34>
  631364:	e3a01000 	mov	r1, #0	; 0x0
  631368:	ebf56c04 	bl	38c380 <_Z10CustomFreePvi>
  63136c:	e5940018 	ldr	r0, [r4, #24]
  631370:	e3500000 	cmp	r0, #0	; 0x0
  631374:	0a000001 	beq	631380 <_ZN10CustomShopD2Ev+0x48>
  631378:	e3a01000 	mov	r1, #0	; 0x0
  63137c:	ebf56bff 	bl	38c380 <_Z10CustomFreePvi>
  631380:	e594000c 	ldr	r0, [r4, #12]
  631384:	e3500000 	cmp	r0, #0	; 0x0
  631388:	0a000001 	beq	631394 <_ZN10CustomShopD2Ev+0x5c>
  63138c:	e3a01000 	mov	r1, #0	; 0x0
  631390:	ebf56bfa 	bl	38c380 <_Z10CustomFreePvi>
  631394:	e1a00004 	mov	r0, r4
  631398:	ebfffbd1 	bl	6302e4 <_ZN10CommonShopD2Ev>
  63139c:	e1a00004 	mov	r0, r4
  6313a0:	e8bd8010 	pop	{r4, pc}
  6313a4:	00854160 	.word	0x00854160
  6313a8:	0000349c 	.word	0x0000349c
