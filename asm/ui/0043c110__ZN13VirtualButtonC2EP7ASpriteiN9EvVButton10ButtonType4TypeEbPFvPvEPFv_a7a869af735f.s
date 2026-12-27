/* _ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE
 * VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool, void (*)(void*), void (*)(void const*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12066
 * Address: 0x0043c110  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12066
 * Status: analysis listing
 */

0043c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>:
  43c110:	e92d4070 	push	{r4, r5, r6, lr}
  43c114:	e1a04000 	mov	r4, r0
  43c118:	e1a06003 	mov	r6, r3
  43c11c:	e5dd3010 	ldrb	r3, [sp, #16]
  43c120:	ebffd839 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43c124:	e5846068 	str	r6, [r4, #104]
  43c128:	e59d2014 	ldr	r2, [sp, #20]
  43c12c:	e1a00004 	mov	r0, r4
  43c130:	e59f503c 	ldr	r5, [pc, #60]	; 43c174 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE+0x64>
  43c134:	e59f303c 	ldr	r3, [pc, #60]	; 43c178 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE+0x68>
  43c138:	e08f5005 	add	r5, pc, r5
  43c13c:	e5842074 	str	r2, [r4, #116]
  43c140:	e3e02000 	mvn	r2, #0	; 0x0
  43c144:	e584206c 	str	r2, [r4, #108]
  43c148:	e3a02000 	mov	r2, #0	; 0x0
  43c14c:	e5842070 	str	r2, [r4, #112]
  43c150:	e59d2018 	ldr	r2, [sp, #24]
  43c154:	e7953003 	ldr	r3, [r5, r3]
  43c158:	e5842078 	str	r2, [r4, #120]
  43c15c:	e2831080 	add	r1, r3, #128	; 0x80
  43c160:	e2832008 	add	r2, r3, #8	; 0x8
  43c164:	e584100c 	str	r1, [r4, #12]
  43c168:	e2833060 	add	r3, r3, #96	; 0x60
  43c16c:	e884000c 	stm	r4, {r2, r3}
  43c170:	e8bd8070 	pop	{r4, r5, r6, pc}
  43c174:	00a4936c 	.word	0x00a4936c
  43c178:	000045b4 	.word	0x000045b4
