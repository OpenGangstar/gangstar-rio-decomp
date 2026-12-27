/* _ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * AnimatedButton::AnimatedButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17988
 * Address: 0x00427ed4  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 17988
 * Status: analysis listing
 */

00427ed4 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  427ed4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  427ed8:	e1a06001 	mov	r6, r1
  427edc:	e24dd010 	sub	sp, sp, #16	; 0x10
  427ee0:	e1a04000 	mov	r4, r0
  427ee4:	e1a07002 	mov	r7, r2
  427ee8:	e1a01002 	mov	r1, r2
  427eec:	e1a00006 	mov	r0, r6
  427ef0:	e3a02000 	mov	r2, #0	; 0x0
  427ef4:	e5dd8028 	ldrb	r8, [sp, #40]
  427ef8:	e1a05003 	mov	r5, r3
  427efc:	eb070d58 	bl	5eb464 <_ZNK7ASprite18GetFrameFromAFrameEii>
  427f00:	e1a03005 	mov	r3, r5
  427f04:	e1a01006 	mov	r1, r6
  427f08:	e59f507c 	ldr	r5, [pc, #124]	; 427f8c <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xb8>
  427f0c:	e3a0c000 	mov	ip, #0	; 0x0
  427f10:	e58d8000 	str	r8, [sp]
  427f14:	e58dc008 	str	ip, [sp, #8]
  427f18:	e08f5005 	add	r5, pc, r5
  427f1c:	e58dc004 	str	ip, [sp, #4]
  427f20:	e1a02000 	mov	r2, r0
  427f24:	e1a00004 	mov	r0, r4
  427f28:	eb005078 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  427f2c:	e59fc05c 	ldr	ip, [pc, #92]	; 427f90 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xbc>
  427f30:	e59f105c 	ldr	r1, [pc, #92]	; 427f94 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xc0>
  427f34:	e3a02012 	mov	r2, #18	; 0x12
  427f38:	e3a03001 	mov	r3, #1	; 0x1
  427f3c:	e3a0002c 	mov	r0, #44	; 0x2c
  427f40:	e795c00c 	ldr	ip, [r5, ip]
  427f44:	e08f1001 	add	r1, pc, r1
  427f48:	e28ce080 	add	lr, ip, #128	; 0x80
  427f4c:	e584e00c 	str	lr, [r4, #12]
  427f50:	e28ce008 	add	lr, ip, #8	; 0x8
  427f54:	e28cc060 	add	ip, ip, #96	; 0x60
  427f58:	e584e000 	str	lr, [r4]
  427f5c:	e584c004 	str	ip, [r4, #4]
  427f60:	ebfd90d1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  427f64:	e1a05000 	mov	r5, r0
  427f68:	eb06fcda 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  427f6c:	e584507c 	str	r5, [r4, #124]
  427f70:	e1a01007 	mov	r1, r7
  427f74:	e5856028 	str	r6, [r5, #40]
  427f78:	e594007c 	ldr	r0, [r4, #124]
  427f7c:	eb06fd18 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  427f80:	e1a00004 	mov	r0, r4
  427f84:	e28dd010 	add	sp, sp, #16	; 0x10
  427f88:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  427f8c:	00a5d58c 	.word	0x00a5d58c
  427f90:	00003898 	.word	0x00003898
  427f94:	0090e628 	.word	0x0090e628
