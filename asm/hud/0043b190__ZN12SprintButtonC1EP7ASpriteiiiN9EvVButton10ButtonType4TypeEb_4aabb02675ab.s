/* _ZN12SprintButtonC1EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb
 * SprintButton::SprintButton(ASprite*, int, int, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25937
 * Address: 0x0043b190  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25937
 * Status: analysis listing
 */

0043b190 <_ZN12SprintButtonC1EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb>:
  43b190:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43b194:	e24dd014 	sub	sp, sp, #20	; 0x14
  43b198:	e1a04000 	mov	r4, r0
  43b19c:	e1a07003 	mov	r7, r3
  43b1a0:	e5ddc030 	ldrb	ip, [sp, #48]
  43b1a4:	e3a05000 	mov	r5, #0	; 0x0
  43b1a8:	e59d302c 	ldr	r3, [sp, #44]
  43b1ac:	e59f60c8 	ldr	r6, [pc, #200]	; 43b27c <_ZN12SprintButtonC1EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb+0xec>
  43b1b0:	e58dc000 	str	ip, [sp]
  43b1b4:	e58d5004 	str	r5, [sp, #4]
  43b1b8:	e08f6006 	add	r6, pc, r6
  43b1bc:	e58d5008 	str	r5, [sp, #8]
  43b1c0:	eb0003d2 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  43b1c4:	e59f30b4 	ldr	r3, [pc, #180]	; 43b280 <_ZN12SprintButtonC1EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb+0xf0>
  43b1c8:	e3e02000 	mvn	r2, #0	; 0x0
  43b1cc:	e5845090 	str	r5, [r4, #144]
  43b1d0:	e1a01007 	mov	r1, r7
  43b1d4:	e59d0028 	ldr	r0, [sp, #40]
  43b1d8:	e7963003 	ldr	r3, [r6, r3]
  43b1dc:	e5842098 	str	r2, [r4, #152]
  43b1e0:	e5842094 	str	r2, [r4, #148]
  43b1e4:	e5840080 	str	r0, [r4, #128]
  43b1e8:	e2830080 	add	r0, r3, #128	; 0x80
  43b1ec:	e584707c 	str	r7, [r4, #124]
  43b1f0:	e584000c 	str	r0, [r4, #12]
  43b1f4:	e2830008 	add	r0, r3, #8	; 0x8
  43b1f8:	e584508c 	str	r5, [r4, #140]
  43b1fc:	e2833060 	add	r3, r3, #96	; 0x60
  43b200:	e8840009 	stm	r4, {r0, r3}
  43b204:	e594002c 	ldr	r0, [r4, #44]
  43b208:	eb06bffb 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43b20c:	e1a03000 	mov	r3, r0
  43b210:	e594002c 	ldr	r0, [r4, #44]
  43b214:	e5d31015 	ldrb	r1, [r3, #21]
  43b218:	e5d33014 	ldrb	r3, [r3, #20]
  43b21c:	e1831401 	orr	r1, r3, r1, lsl #8
  43b220:	e6bf1071 	sxth	r1, r1
  43b224:	eb06bffb 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43b228:	e1a03000 	mov	r3, r0
  43b22c:	e594002c 	ldr	r0, [r4, #44]
  43b230:	e5d31001 	ldrb	r1, [r3, #1]
  43b234:	e5d33000 	ldrb	r3, [r3]
  43b238:	e1831401 	orr	r1, r3, r1, lsl #8
  43b23c:	eb06bffa 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43b240:	e1a03000 	mov	r3, r0
  43b244:	e1a00004 	mov	r0, r4
  43b248:	e5d31007 	ldrb	r1, [r3, #7]
  43b24c:	e5d32006 	ldrb	r2, [r3, #6]
  43b250:	e1822401 	orr	r2, r2, r1, lsl #8
  43b254:	e6bf2072 	sxth	r2, r2
  43b258:	e5842084 	str	r2, [r4, #132]
  43b25c:	e5d32009 	ldrb	r2, [r3, #9]
  43b260:	e5d33008 	ldrb	r3, [r3, #8]
  43b264:	e1833402 	orr	r3, r3, r2, lsl #8
  43b268:	e6bf3073 	sxth	r3, r3
  43b26c:	e5843090 	str	r3, [r4, #144]
  43b270:	e5843088 	str	r3, [r4, #136]
  43b274:	e28dd014 	add	sp, sp, #20	; 0x14
  43b278:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43b27c:	00a4a2ec 	.word	0x00a4a2ec
  43b280:	000010f4 	.word	0x000010f4
