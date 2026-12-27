/* _ZN10CustomShopD1Ev
 * CustomShop::~CustomShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9847
 * Address: 0x006313ac  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9847
 * Status: analysis listing
 */

006313ac <_ZN10CustomShopD1Ev>:
  6313ac:	e59f3064 	ldr	r3, [pc, #100]	; 631418 <_ZN10CustomShopD1Ev+0x6c>
  6313b0:	e59f2064 	ldr	r2, [pc, #100]	; 63141c <_ZN10CustomShopD1Ev+0x70>
  6313b4:	e92d4010 	push	{r4, lr}
  6313b8:	e08f3003 	add	r3, pc, r3
  6313bc:	e1a04000 	mov	r4, r0
  6313c0:	e5900024 	ldr	r0, [r0, #36]
  6313c4:	e7932002 	ldr	r2, [r3, r2]
  6313c8:	e3500000 	cmp	r0, #0	; 0x0
  6313cc:	e2822008 	add	r2, r2, #8	; 0x8
  6313d0:	e5842000 	str	r2, [r4]
  6313d4:	0a000001 	beq	6313e0 <_ZN10CustomShopD1Ev+0x34>
  6313d8:	e3a01000 	mov	r1, #0	; 0x0
  6313dc:	ebf56be7 	bl	38c380 <_Z10CustomFreePvi>
  6313e0:	e5940018 	ldr	r0, [r4, #24]
  6313e4:	e3500000 	cmp	r0, #0	; 0x0
  6313e8:	0a000001 	beq	6313f4 <_ZN10CustomShopD1Ev+0x48>
  6313ec:	e3a01000 	mov	r1, #0	; 0x0
  6313f0:	ebf56be2 	bl	38c380 <_Z10CustomFreePvi>
  6313f4:	e594000c 	ldr	r0, [r4, #12]
  6313f8:	e3500000 	cmp	r0, #0	; 0x0
  6313fc:	0a000001 	beq	631408 <_ZN10CustomShopD1Ev+0x5c>
  631400:	e3a01000 	mov	r1, #0	; 0x0
  631404:	ebf56bdd 	bl	38c380 <_Z10CustomFreePvi>
  631408:	e1a00004 	mov	r0, r4
  63140c:	ebfffbb4 	bl	6302e4 <_ZN10CommonShopD2Ev>
  631410:	e1a00004 	mov	r0, r4
  631414:	e8bd8010 	pop	{r4, pc}
  631418:	008540ec 	.word	0x008540ec
  63141c:	0000349c 	.word	0x0000349c
