/* _ZN11SwipeButtonC1EP7ASpritei
 * SwipeButton::SwipeButton(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21698
 * Address: 0x0043b82c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21698
 * Status: analysis listing
 */

0043b82c <_ZN11SwipeButtonC1EP7ASpritei>:
  43b82c:	e92d4070 	push	{r4, r5, r6, lr}
  43b830:	e3a03000 	mov	r3, #0	; 0x0
  43b834:	e59f5034 	ldr	r5, [pc, #52]	; 43b870 <_ZN11SwipeButtonC1EP7ASpritei+0x44>
  43b838:	e1a04000 	mov	r4, r0
  43b83c:	ebffda72 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43b840:	e59f302c 	ldr	r3, [pc, #44]	; 43b874 <_ZN11SwipeButtonC1EP7ASpritei+0x48>
  43b844:	e08f5005 	add	r5, pc, r5
  43b848:	e3a02000 	mov	r2, #0	; 0x0
  43b84c:	e1a00004 	mov	r0, r4
  43b850:	e5842068 	str	r2, [r4, #104]
  43b854:	e7953003 	ldr	r3, [r5, r3]
  43b858:	e2832080 	add	r2, r3, #128	; 0x80
  43b85c:	e584200c 	str	r2, [r4, #12]
  43b860:	e2832008 	add	r2, r3, #8	; 0x8
  43b864:	e2833060 	add	r3, r3, #96	; 0x60
  43b868:	e884000c 	stm	r4, {r2, r3}
  43b86c:	e8bd8070 	pop	{r4, r5, r6, pc}
  43b870:	00a49c60 	.word	0x00a49c60
  43b874:	00001e08 	.word	0x00001e08
