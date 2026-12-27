/* _ZN11SwipeButtonC2EP7ASpritei
 * SwipeButton::SwipeButton(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29600
 * Address: 0x0043b7e0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29600
 * Status: analysis listing
 */

0043b7e0 <_ZN11SwipeButtonC2EP7ASpritei>:
  43b7e0:	e92d4070 	push	{r4, r5, r6, lr}
  43b7e4:	e3a03000 	mov	r3, #0	; 0x0
  43b7e8:	e59f5034 	ldr	r5, [pc, #52]	; 43b824 <_ZN11SwipeButtonC2EP7ASpritei+0x44>
  43b7ec:	e1a04000 	mov	r4, r0
  43b7f0:	ebffda85 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43b7f4:	e59f302c 	ldr	r3, [pc, #44]	; 43b828 <_ZN11SwipeButtonC2EP7ASpritei+0x48>
  43b7f8:	e08f5005 	add	r5, pc, r5
  43b7fc:	e3a02000 	mov	r2, #0	; 0x0
  43b800:	e1a00004 	mov	r0, r4
  43b804:	e5842068 	str	r2, [r4, #104]
  43b808:	e7953003 	ldr	r3, [r5, r3]
  43b80c:	e2832080 	add	r2, r3, #128	; 0x80
  43b810:	e584200c 	str	r2, [r4, #12]
  43b814:	e2832008 	add	r2, r3, #8	; 0x8
  43b818:	e2833060 	add	r3, r3, #96	; 0x60
  43b81c:	e884000c 	stm	r4, {r2, r3}
  43b820:	e8bd8070 	pop	{r4, r5, r6, pc}
  43b824:	00a49cac 	.word	0x00a49cac
  43b828:	00001e08 	.word	0x00001e08
