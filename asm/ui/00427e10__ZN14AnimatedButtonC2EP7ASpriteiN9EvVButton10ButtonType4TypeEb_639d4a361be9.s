/* _ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * AnimatedButton::AnimatedButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4469
 * Address: 0x00427e10  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 4469
 * Status: analysis listing
 */

00427e10 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  427e10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  427e14:	e1a06001 	mov	r6, r1
  427e18:	e24dd010 	sub	sp, sp, #16	; 0x10
  427e1c:	e1a04000 	mov	r4, r0
  427e20:	e1a07002 	mov	r7, r2
  427e24:	e1a01002 	mov	r1, r2
  427e28:	e1a00006 	mov	r0, r6
  427e2c:	e3a02000 	mov	r2, #0	; 0x0
  427e30:	e5dd8028 	ldrb	r8, [sp, #40]
  427e34:	e1a05003 	mov	r5, r3
  427e38:	eb070d89 	bl	5eb464 <_ZNK7ASprite18GetFrameFromAFrameEii>
  427e3c:	e1a03005 	mov	r3, r5
  427e40:	e1a01006 	mov	r1, r6
  427e44:	e59f507c 	ldr	r5, [pc, #124]	; 427ec8 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xb8>
  427e48:	e3a0c000 	mov	ip, #0	; 0x0
  427e4c:	e58d8000 	str	r8, [sp]
  427e50:	e58dc008 	str	ip, [sp, #8]
  427e54:	e08f5005 	add	r5, pc, r5
  427e58:	e58dc004 	str	ip, [sp, #4]
  427e5c:	e1a02000 	mov	r2, r0
  427e60:	e1a00004 	mov	r0, r4
  427e64:	eb0050a9 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  427e68:	e59fc05c 	ldr	ip, [pc, #92]	; 427ecc <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xbc>
  427e6c:	e59f105c 	ldr	r1, [pc, #92]	; 427ed0 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xc0>
  427e70:	e3a02012 	mov	r2, #18	; 0x12
  427e74:	e3a03001 	mov	r3, #1	; 0x1
  427e78:	e3a0002c 	mov	r0, #44	; 0x2c
  427e7c:	e795c00c 	ldr	ip, [r5, ip]
  427e80:	e08f1001 	add	r1, pc, r1
  427e84:	e28ce080 	add	lr, ip, #128	; 0x80
  427e88:	e584e00c 	str	lr, [r4, #12]
  427e8c:	e28ce008 	add	lr, ip, #8	; 0x8
  427e90:	e28cc060 	add	ip, ip, #96	; 0x60
  427e94:	e584e000 	str	lr, [r4]
  427e98:	e584c004 	str	ip, [r4, #4]
  427e9c:	ebfd9102 	bl	38c2ac <_Z11CustomAllocjPKcii>
  427ea0:	e1a05000 	mov	r5, r0
  427ea4:	eb06fd0b 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  427ea8:	e584507c 	str	r5, [r4, #124]
  427eac:	e1a01007 	mov	r1, r7
  427eb0:	e5856028 	str	r6, [r5, #40]
  427eb4:	e594007c 	ldr	r0, [r4, #124]
  427eb8:	eb06fd49 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  427ebc:	e1a00004 	mov	r0, r4
  427ec0:	e28dd010 	add	sp, sp, #16	; 0x10
  427ec4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  427ec8:	00a5d650 	.word	0x00a5d650
  427ecc:	00003898 	.word	0x00003898
  427ed0:	0090e6ec 	.word	0x0090e6ec
