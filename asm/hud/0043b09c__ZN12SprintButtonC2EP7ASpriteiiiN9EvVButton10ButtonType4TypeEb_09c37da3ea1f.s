/* _ZN12SprintButtonC2EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb
 * SprintButton::SprintButton(ASprite*, int, int, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24746
 * Address: 0x0043b09c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24746
 * Status: analysis listing
 */

0043b09c <_ZN12SprintButtonC2EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb>:
  43b09c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43b0a0:	e24dd014 	sub	sp, sp, #20	; 0x14
  43b0a4:	e1a04000 	mov	r4, r0
  43b0a8:	e1a07003 	mov	r7, r3
  43b0ac:	e5ddc030 	ldrb	ip, [sp, #48]
  43b0b0:	e3a05000 	mov	r5, #0	; 0x0
  43b0b4:	e59d302c 	ldr	r3, [sp, #44]
  43b0b8:	e59f60c8 	ldr	r6, [pc, #200]	; 43b188 <_ZN12SprintButtonC2EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb+0xec>
  43b0bc:	e58dc000 	str	ip, [sp]
  43b0c0:	e58d5004 	str	r5, [sp, #4]
  43b0c4:	e08f6006 	add	r6, pc, r6
  43b0c8:	e58d5008 	str	r5, [sp, #8]
  43b0cc:	eb00040f 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  43b0d0:	e59f30b4 	ldr	r3, [pc, #180]	; 43b18c <_ZN12SprintButtonC2EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb+0xf0>
  43b0d4:	e3e02000 	mvn	r2, #0	; 0x0
  43b0d8:	e5845090 	str	r5, [r4, #144]
  43b0dc:	e1a01007 	mov	r1, r7
  43b0e0:	e59d0028 	ldr	r0, [sp, #40]
  43b0e4:	e7963003 	ldr	r3, [r6, r3]
  43b0e8:	e5842098 	str	r2, [r4, #152]
  43b0ec:	e5842094 	str	r2, [r4, #148]
  43b0f0:	e5840080 	str	r0, [r4, #128]
  43b0f4:	e2830080 	add	r0, r3, #128	; 0x80
  43b0f8:	e584707c 	str	r7, [r4, #124]
  43b0fc:	e584000c 	str	r0, [r4, #12]
  43b100:	e2830008 	add	r0, r3, #8	; 0x8
  43b104:	e584508c 	str	r5, [r4, #140]
  43b108:	e2833060 	add	r3, r3, #96	; 0x60
  43b10c:	e8840009 	stm	r4, {r0, r3}
  43b110:	e594002c 	ldr	r0, [r4, #44]
  43b114:	eb06c038 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43b118:	e1a03000 	mov	r3, r0
  43b11c:	e594002c 	ldr	r0, [r4, #44]
  43b120:	e5d31015 	ldrb	r1, [r3, #21]
  43b124:	e5d33014 	ldrb	r3, [r3, #20]
  43b128:	e1831401 	orr	r1, r3, r1, lsl #8
  43b12c:	e6bf1071 	sxth	r1, r1
  43b130:	eb06c038 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43b134:	e1a03000 	mov	r3, r0
  43b138:	e594002c 	ldr	r0, [r4, #44]
  43b13c:	e5d31001 	ldrb	r1, [r3, #1]
  43b140:	e5d33000 	ldrb	r3, [r3]
  43b144:	e1831401 	orr	r1, r3, r1, lsl #8
  43b148:	eb06c037 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43b14c:	e1a03000 	mov	r3, r0
  43b150:	e1a00004 	mov	r0, r4
  43b154:	e5d31007 	ldrb	r1, [r3, #7]
  43b158:	e5d32006 	ldrb	r2, [r3, #6]
  43b15c:	e1822401 	orr	r2, r2, r1, lsl #8
  43b160:	e6bf2072 	sxth	r2, r2
  43b164:	e5842084 	str	r2, [r4, #132]
  43b168:	e5d32009 	ldrb	r2, [r3, #9]
  43b16c:	e5d33008 	ldrb	r3, [r3, #8]
  43b170:	e1833402 	orr	r3, r3, r2, lsl #8
  43b174:	e6bf3073 	sxth	r3, r3
  43b178:	e5843090 	str	r3, [r4, #144]
  43b17c:	e5843088 	str	r3, [r4, #136]
  43b180:	e28dd014 	add	sp, sp, #20	; 0x14
  43b184:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43b188:	00a4a3e0 	.word	0x00a4a3e0
  43b18c:	000010f4 	.word	0x000010f4
