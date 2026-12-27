/* _ZN14CJetpackingHudC2EP11CHudManager
 * CJetpackingHud::CJetpackingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15828
 * Address: 0x00425344  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CJetpackingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15828
 * Status: analysis listing
 */

00425344 <_ZN14CJetpackingHudC2EP11CHudManager>:
  425344:	e59f2038 	ldr	r2, [pc, #56]	; 425384 <_ZN14CJetpackingHudC2EP11CHudManager+0x40>
  425348:	e59fc038 	ldr	ip, [pc, #56]	; 425388 <_ZN14CJetpackingHudC2EP11CHudManager+0x44>
  42534c:	e08f2002 	add	r2, pc, r2
  425350:	e5801010 	str	r1, [r0, #16]
  425354:	e92d0030 	push	{r4, r5}
  425358:	e792c00c 	ldr	ip, [r2, ip]
  42535c:	e3a04000 	mov	r4, #0	; 0x0
  425360:	e5c04004 	strb	r4, [r0, #4]
  425364:	e3034df1 	movw	r4, #15857	; 0x3df1
  425368:	e3005102 	movw	r5, #258	; 0x102
  42536c:	e3434140 	movt	r4, #12608	; 0x3140
  425370:	e28cc008 	add	ip, ip, #8	; 0x8
  425374:	e1c040f8 	strd	r4, [r0, #8]
  425378:	e580c000 	str	ip, [r0]
  42537c:	e8bd0030 	pop	{r4, r5}
  425380:	e12fff1e 	bx	lr
  425384:	00a60158 	.word	0x00a60158
  425388:	00002058 	.word	0x00002058
