/* _ZN14GSGameloftLogo4ctorEPK12StateMachine
 * GSGameloftLogo::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26607
 * Address: 0x003c1040  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSGameloftLogo; source candidate from embedded path
 * Source file candidate: GSGameloftLogo.cpp
 * Section: .text
 * Alias symbol indices: 26607
 * Status: analysis listing
 */

003c1040 <_ZN14GSGameloftLogo4ctorEPK12StateMachine>:
  3c1040:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c1044:	e5905004 	ldr	r5, [r0, #4]
  3c1048:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c104c:	e1a04000 	mov	r4, r0
  3c1050:	e3550000 	cmp	r5, #0	; 0x0
  3c1054:	0a000005 	beq	3c1070 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x30>
  3c1058:	e59f30d8 	ldr	r3, [pc, #216]	; 3c1138 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0xf8>
  3c105c:	e3a02000 	mov	r2, #0	; 0x0
  3c1060:	e08f3003 	add	r3, pc, r3
  3c1064:	e5c32000 	strb	r2, [r3]
  3c1068:	e28dd008 	add	sp, sp, #8	; 0x8
  3c106c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c1070:	e59f30c4 	ldr	r3, [pc, #196]	; 3c113c <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0xfc>
  3c1074:	e59f10c4 	ldr	r1, [pc, #196]	; 3c1140 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x100>
  3c1078:	e79f6003 	ldr	r6, [pc, r3]
  3c107c:	e08f1001 	add	r1, pc, r1
  3c1080:	e5963000 	ldr	r3, [r6]
  3c1084:	e1a00003 	mov	r0, r3
  3c1088:	e5933000 	ldr	r3, [r3]
  3c108c:	e1a0e00f 	mov	lr, pc
  3c1090:	e593f01c 	ldr	pc, [r3, #28]
  3c1094:	e250c000 	subs	ip, r0, #0	; 0x0
  3c1098:	0affffee 	beq	3c1058 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x18>
  3c109c:	e59f10a0 	ldr	r1, [pc, #160]	; 3c1144 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x104>
  3c10a0:	e3a02025 	mov	r2, #37	; 0x25
  3c10a4:	e3a03001 	mov	r3, #1	; 0x1
  3c10a8:	e3a00038 	mov	r0, #56	; 0x38
  3c10ac:	e08f1001 	add	r1, pc, r1
  3c10b0:	e58dc004 	str	ip, [sp, #4]
  3c10b4:	ebff2c7c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c10b8:	e28d7008 	add	r7, sp, #8	; 0x8
  3c10bc:	e5371004 	ldr	r1, [r7, #-4]!
  3c10c0:	e1a08000 	mov	r8, r0
  3c10c4:	eb08a743 	bl	5eadd8 <_ZN7ASpriteC1EP11IFileStream>
  3c10c8:	e5848004 	str	r8, [r4, #4]
  3c10cc:	e1a01007 	mov	r1, r7
  3c10d0:	e5963000 	ldr	r3, [r6]
  3c10d4:	e1a00003 	mov	r0, r3
  3c10d8:	e5933000 	ldr	r3, [r3]
  3c10dc:	e1a0e00f 	mov	lr, pc
  3c10e0:	e593f014 	ldr	pc, [r3, #20]
  3c10e4:	e1a02005 	mov	r2, r5
  3c10e8:	e5940004 	ldr	r0, [r4, #4]
  3c10ec:	e1a01005 	mov	r1, r5
  3c10f0:	eb08aa27 	bl	5eb994 <_ZN7ASprite9MakeImageEij>
  3c10f4:	e5943004 	ldr	r3, [r4, #4]
  3c10f8:	e59f0048 	ldr	r0, [pc, #72]	; 3c1148 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x108>
  3c10fc:	e5933004 	ldr	r3, [r3, #4]
  3c1100:	e08f0000 	add	r0, pc, r0
  3c1104:	e5931014 	ldr	r1, [r3, #20]
  3c1108:	eb150f7e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3c110c:	e1a01005 	mov	r1, r5
  3c1110:	e5940004 	ldr	r0, [r4, #4]
  3c1114:	eb08a82c 	bl	5eb1cc <_ZNK7ASprite7GetAnimEi>
  3c1118:	e5d01001 	ldrb	r1, [r0, #1]
  3c111c:	e5d03000 	ldrb	r3, [r0]
  3c1120:	e59f0024 	ldr	r0, [pc, #36]	; 3c114c <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x10c>
  3c1124:	e1831401 	orr	r1, r3, r1, lsl #8
  3c1128:	e08f0000 	add	r0, pc, r0
  3c112c:	e6bf1071 	sxth	r1, r1
  3c1130:	eb150f74 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3c1134:	eaffffc7 	b	3c1058 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x18>
  3c1138:	00add19c 	.word	0x00add19c
  3c113c:	00ac51f8 	.word	0x00ac51f8
  3c1140:	0096c598 	.word	0x0096c598
  3c1144:	0096c578 	.word	0x0096c578
  3c1148:	0096c570 	.word	0x0096c570
  3c114c:	0096c560 	.word	0x0096c560
