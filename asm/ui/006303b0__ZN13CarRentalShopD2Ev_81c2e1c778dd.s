/* _ZN13CarRentalShopD2Ev
 * CarRentalShop::~CarRentalShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4254
 * Address: 0x006303b0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4254
 * Status: analysis listing
 */

006303b0 <_ZN13CarRentalShopD2Ev>:
  6303b0:	e59f2064 	ldr	r2, [pc, #100]	; 63041c <_ZN13CarRentalShopD2Ev+0x6c>
  6303b4:	e59f1064 	ldr	r1, [pc, #100]	; 630420 <_ZN13CarRentalShopD2Ev+0x70>
  6303b8:	e92d4010 	push	{r4, lr}
  6303bc:	e08f2002 	add	r2, pc, r2
  6303c0:	e590301c 	ldr	r3, [r0, #28]
  6303c4:	e1a04000 	mov	r4, r0
  6303c8:	e7921001 	ldr	r1, [r2, r1]
  6303cc:	e3530000 	cmp	r3, #0	; 0x0
  6303d0:	e2811008 	add	r1, r1, #8	; 0x8
  6303d4:	e5801000 	str	r1, [r0]
  6303d8:	0a000004 	beq	6303f0 <_ZN13CarRentalShopD2Ev+0x40>
  6303dc:	e1a00003 	mov	r0, r3
  6303e0:	e3a01000 	mov	r1, #0	; 0x0
  6303e4:	e5933000 	ldr	r3, [r3]
  6303e8:	e1a0e00f 	mov	lr, pc
  6303ec:	e593f034 	ldr	pc, [r3, #52]
  6303f0:	e594000c 	ldr	r0, [r4, #12]
  6303f4:	e3a01000 	mov	r1, #0	; 0x0
  6303f8:	e584101c 	str	r1, [r4, #28]
  6303fc:	e1500001 	cmp	r0, r1
  630400:	e5841018 	str	r1, [r4, #24]
  630404:	0a000000 	beq	63040c <_ZN13CarRentalShopD2Ev+0x5c>
  630408:	ebf56fdc 	bl	38c380 <_Z10CustomFreePvi>
  63040c:	e1a00004 	mov	r0, r4
  630410:	ebffffb3 	bl	6302e4 <_ZN10CommonShopD2Ev>
  630414:	e1a00004 	mov	r0, r4
  630418:	e8bd8010 	pop	{r4, pc}
  63041c:	008550e8 	.word	0x008550e8
  630420:	00002168 	.word	0x00002168
