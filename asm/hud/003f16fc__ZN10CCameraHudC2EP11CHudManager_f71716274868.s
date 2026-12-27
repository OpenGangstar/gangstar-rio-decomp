/* _ZN10CCameraHudC2EP11CHudManager
 * CCameraHud::CCameraHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17584
 * Address: 0x003f16fc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17584
 * Status: analysis listing
 */

003f16fc <_ZN10CCameraHudC2EP11CHudManager>:
  3f16fc:	e59f2038 	ldr	r2, [pc, #56]	; 3f173c <_ZN10CCameraHudC2EP11CHudManager+0x40>
  3f1700:	e59fc038 	ldr	ip, [pc, #56]	; 3f1740 <_ZN10CCameraHudC2EP11CHudManager+0x44>
  3f1704:	e08f2002 	add	r2, pc, r2
  3f1708:	e5801010 	str	r1, [r0, #16]
  3f170c:	e92d0030 	push	{r4, r5}
  3f1710:	e792c00c 	ldr	ip, [r2, ip]
  3f1714:	e3a04000 	mov	r4, #0	; 0x0
  3f1718:	e5c04004 	strb	r4, [r0, #4]
  3f171c:	e3014500 	movw	r4, #5376	; 0x1500
  3f1720:	e3a05000 	mov	r5, #0	; 0x0
  3f1724:	e34a4040 	movt	r4, #41024	; 0xa040
  3f1728:	e28cc008 	add	ip, ip, #8	; 0x8
  3f172c:	e1c040f8 	strd	r4, [r0, #8]
  3f1730:	e580c000 	str	ip, [r0]
  3f1734:	e8bd0030 	pop	{r4, r5}
  3f1738:	e12fff1e 	bx	lr
  3f173c:	00a93da0 	.word	0x00a93da0
  3f1740:	000049a0 	.word	0x000049a0
