/* _ZN10CCameraHudC1EP11CHudManager
 * CCameraHud::CCameraHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12348
 * Address: 0x003f1744  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12348
 * Status: analysis listing
 */

003f1744 <_ZN10CCameraHudC1EP11CHudManager>:
  3f1744:	e59f2038 	ldr	r2, [pc, #56]	; 3f1784 <_ZN10CCameraHudC1EP11CHudManager+0x40>
  3f1748:	e59fc038 	ldr	ip, [pc, #56]	; 3f1788 <_ZN10CCameraHudC1EP11CHudManager+0x44>
  3f174c:	e08f2002 	add	r2, pc, r2
  3f1750:	e5801010 	str	r1, [r0, #16]
  3f1754:	e92d0030 	push	{r4, r5}
  3f1758:	e792c00c 	ldr	ip, [r2, ip]
  3f175c:	e3a04000 	mov	r4, #0	; 0x0
  3f1760:	e5c04004 	strb	r4, [r0, #4]
  3f1764:	e3014500 	movw	r4, #5376	; 0x1500
  3f1768:	e3a05000 	mov	r5, #0	; 0x0
  3f176c:	e34a4040 	movt	r4, #41024	; 0xa040
  3f1770:	e28cc008 	add	ip, ip, #8	; 0x8
  3f1774:	e1c040f8 	strd	r4, [r0, #8]
  3f1778:	e580c000 	str	ip, [r0]
  3f177c:	e8bd0030 	pop	{r4, r5}
  3f1780:	e12fff1e 	bx	lr
  3f1784:	00a93d58 	.word	0x00a93d58
  3f1788:	000049a0 	.word	0x000049a0
