/* _ZN14CJetpackingHudC1EP11CHudManager
 * CJetpackingHud::CJetpackingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2896
 * Address: 0x0042538c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CJetpackingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2896
 * Status: analysis listing
 */

0042538c <_ZN14CJetpackingHudC1EP11CHudManager>:
  42538c:	e59f2038 	ldr	r2, [pc, #56]	; 4253cc <_ZN14CJetpackingHudC1EP11CHudManager+0x40>
  425390:	e59fc038 	ldr	ip, [pc, #56]	; 4253d0 <_ZN14CJetpackingHudC1EP11CHudManager+0x44>
  425394:	e08f2002 	add	r2, pc, r2
  425398:	e5801010 	str	r1, [r0, #16]
  42539c:	e92d0030 	push	{r4, r5}
  4253a0:	e792c00c 	ldr	ip, [r2, ip]
  4253a4:	e3a04000 	mov	r4, #0	; 0x0
  4253a8:	e5c04004 	strb	r4, [r0, #4]
  4253ac:	e3034df1 	movw	r4, #15857	; 0x3df1
  4253b0:	e3005102 	movw	r5, #258	; 0x102
  4253b4:	e3434140 	movt	r4, #12608	; 0x3140
  4253b8:	e28cc008 	add	ip, ip, #8	; 0x8
  4253bc:	e1c040f8 	strd	r4, [r0, #8]
  4253c0:	e580c000 	str	ip, [r0]
  4253c4:	e8bd0030 	pop	{r4, r5}
  4253c8:	e12fff1e 	bx	lr
  4253cc:	00a60110 	.word	0x00a60110
  4253d0:	00002058 	.word	0x00002058
