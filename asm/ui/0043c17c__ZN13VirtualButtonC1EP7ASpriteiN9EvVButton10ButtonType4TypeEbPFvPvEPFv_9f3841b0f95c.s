/* _ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE
 * VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool, void (*)(void*), void (*)(void const*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28640
 * Address: 0x0043c17c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28640
 * Status: analysis listing
 */

0043c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>:
  43c17c:	e92d4070 	push	{r4, r5, r6, lr}
  43c180:	e1a04000 	mov	r4, r0
  43c184:	e1a06003 	mov	r6, r3
  43c188:	e5dd3010 	ldrb	r3, [sp, #16]
  43c18c:	ebffd81e 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43c190:	e5846068 	str	r6, [r4, #104]
  43c194:	e59d2014 	ldr	r2, [sp, #20]
  43c198:	e1a00004 	mov	r0, r4
  43c19c:	e59f503c 	ldr	r5, [pc, #60]	; 43c1e0 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE+0x64>
  43c1a0:	e59f303c 	ldr	r3, [pc, #60]	; 43c1e4 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE+0x68>
  43c1a4:	e08f5005 	add	r5, pc, r5
  43c1a8:	e5842074 	str	r2, [r4, #116]
  43c1ac:	e3e02000 	mvn	r2, #0	; 0x0
  43c1b0:	e584206c 	str	r2, [r4, #108]
  43c1b4:	e3a02000 	mov	r2, #0	; 0x0
  43c1b8:	e5842070 	str	r2, [r4, #112]
  43c1bc:	e59d2018 	ldr	r2, [sp, #24]
  43c1c0:	e7953003 	ldr	r3, [r5, r3]
  43c1c4:	e5842078 	str	r2, [r4, #120]
  43c1c8:	e2831080 	add	r1, r3, #128	; 0x80
  43c1cc:	e2832008 	add	r2, r3, #8	; 0x8
  43c1d0:	e584100c 	str	r1, [r4, #12]
  43c1d4:	e2833060 	add	r3, r3, #96	; 0x60
  43c1d8:	e884000c 	stm	r4, {r2, r3}
  43c1dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  43c1e0:	00a49300 	.word	0x00a49300
  43c1e4:	000045b4 	.word	0x000045b4
