/* _ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE
 * LevelObject::SunOcclusion::init(glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11005
 * Address: 0x003cba7c  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 11005
 * Status: analysis listing
 */

003cba7c <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE>:
  3cba7c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cba80:	e2515000 	subs	r5, r1, #0	; 0x0
  3cba84:	e3a04000 	mov	r4, #0	; 0x0
  3cba88:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3cba8c:	e1a08000 	mov	r8, r0
  3cba90:	e5c04018 	strb	r4, [r0, #24]
  3cba94:	0a00004d 	beq	3cbbd0 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x154>
  3cba98:	e59f3184 	ldr	r3, [pc, #388]	; 3cbc24 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1a8>
  3cba9c:	e280900c 	add	r9, r0, #12	; 0xc
  3cbaa0:	e59fb180 	ldr	fp, [pc, #384]	; 3cbc28 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1ac>
  3cbaa4:	e08f3003 	add	r3, pc, r3
  3cbaa8:	e58d3004 	str	r3, [sp, #4]
  3cbaac:	e59f3178 	ldr	r3, [pc, #376]	; 3cbc2c <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1b0>
  3cbab0:	e08fb00b 	add	fp, pc, fp
  3cbab4:	e59fa174 	ldr	sl, [pc, #372]	; 3cbc30 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1b4>
  3cbab8:	e08f3003 	add	r3, pc, r3
  3cbabc:	e58d3008 	str	r3, [sp, #8]
  3cbac0:	e59f316c 	ldr	r3, [pc, #364]	; 3cbc34 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1b8>
  3cbac4:	e08fa00a 	add	sl, pc, sl
  3cbac8:	e58d300c 	str	r3, [sp, #12]
  3cbacc:	e5953124 	ldr	r3, [r5, #292]
  3cbad0:	e3530000 	cmp	r3, #0	; 0x0
  3cbad4:	0a000032 	beq	3cbba4 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x128>
  3cbad8:	e5933010 	ldr	r3, [r3, #16]
  3cbadc:	e5933020 	ldr	r3, [r3, #32]
  3cbae0:	e5933064 	ldr	r3, [r3, #100]
  3cbae4:	e1540003 	cmp	r4, r3
  3cbae8:	aa000038 	bge	3cbbd0 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x154>
  3cbaec:	e28d7014 	add	r7, sp, #20	; 0x14
  3cbaf0:	e5953000 	ldr	r3, [r5]
  3cbaf4:	e1a00007 	mov	r0, r7
  3cbaf8:	e1a01005 	mov	r1, r5
  3cbafc:	e1a02004 	mov	r2, r4
  3cbb00:	e1a0e00f 	mov	lr, pc
  3cbb04:	e593f08c 	ldr	pc, [r3, #140]
  3cbb08:	e59d6014 	ldr	r6, [sp, #20]
  3cbb0c:	e3560000 	cmp	r6, #0	; 0x0
  3cbb10:	0a00001f 	beq	3cbb94 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x118>
  3cbb14:	e5960004 	ldr	r0, [r6, #4]
  3cbb18:	e3500000 	cmp	r0, #0	; 0x0
  3cbb1c:	0a000036 	beq	3cbbfc <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x180>
  3cbb20:	e1a0100a 	mov	r1, sl
  3cbb24:	e3a02000 	mov	r2, #0	; 0x0
  3cbb28:	eb0e0ac9 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3cbb2c:	e30f3fff 	movw	r3, #65535	; 0xffff
  3cbb30:	e1500003 	cmp	r0, r3
  3cbb34:	e1a06000 	mov	r6, r0
  3cbb38:	059d6014 	ldreq	r6, [sp, #20]
  3cbb3c:	0a00000a 	beq	3cbb6c <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0xf0>
  3cbb40:	e1a01007 	mov	r1, r7
  3cbb44:	e1a00008 	mov	r0, r8
  3cbb48:	eb00ade5 	bl	3f72e4 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE13GameAllocatorIS5_EE9push_backERKS5_>
  3cbb4c:	e28d1018 	add	r1, sp, #24	; 0x18
  3cbb50:	e1a00009 	mov	r0, r9
  3cbb54:	e5216008 	str	r6, [r1, #-8]!
  3cbb58:	eb00a827 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3cbb5c:	e5d83018 	ldrb	r3, [r8, #24]
  3cbb60:	e59d6014 	ldr	r6, [sp, #20]
  3cbb64:	e2833001 	add	r3, r3, #1	; 0x1
  3cbb68:	e5c83018 	strb	r3, [r8, #24]
  3cbb6c:	e3560000 	cmp	r6, #0	; 0x0
  3cbb70:	0a000007 	beq	3cbb94 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x118>
  3cbb74:	e5963000 	ldr	r3, [r6]
  3cbb78:	e3530002 	cmp	r3, #2	; 0x2
  3cbb7c:	0a00001b 	beq	3cbbf0 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x174>
  3cbb80:	e1a00006 	mov	r0, r6
  3cbb84:	e3a01001 	mov	r1, #1	; 0x1
  3cbb88:	ebfeec3a 	bl	386c78 <__aeabi_uwrite8+0x648>
  3cbb8c:	e3500000 	cmp	r0, #0	; 0x0
  3cbb90:	0a000010 	beq	3cbbd8 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x15c>
  3cbb94:	e2844001 	add	r4, r4, #1	; 0x1
  3cbb98:	e5953124 	ldr	r3, [r5, #292]
  3cbb9c:	e3530000 	cmp	r3, #0	; 0x0
  3cbba0:	1affffcc 	bne	3cbad8 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x5c>
  3cbba4:	e59d3008 	ldr	r3, [sp, #8]
  3cbba8:	e1a0000b 	mov	r0, fp
  3cbbac:	e3a010a6 	mov	r1, #166	; 0xa6
  3cbbb0:	e59d2004 	ldr	r2, [sp, #4]
  3cbbb4:	ebfe95f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cbbb8:	e5953124 	ldr	r3, [r5, #292]
  3cbbbc:	e5933010 	ldr	r3, [r3, #16]
  3cbbc0:	e5933020 	ldr	r3, [r3, #32]
  3cbbc4:	e5933064 	ldr	r3, [r3, #100]
  3cbbc8:	e1540003 	cmp	r4, r3
  3cbbcc:	baffffc6 	blt	3cbaec <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x70>
  3cbbd0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3cbbd4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cbbd8:	e1a00006 	mov	r0, r6
  3cbbdc:	e2844001 	add	r4, r4, #1	; 0x1
  3cbbe0:	eb0dfdf7 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3cbbe4:	e1a00006 	mov	r0, r6
  3cbbe8:	ebff029d 	bl	38c664 <_ZdlPv>
  3cbbec:	eaffffe9 	b	3cbb98 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x11c>
  3cbbf0:	e1a00006 	mov	r0, r6
  3cbbf4:	eb0e047d 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3cbbf8:	eaffffe0 	b	3cbb80 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x104>
  3cbbfc:	e59d300c 	ldr	r3, [sp, #12]
  3cbc00:	e3a010a6 	mov	r1, #166	; 0xa6
  3cbc04:	e59f202c 	ldr	r2, [pc, #44]	; 3cbc38 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1bc>
  3cbc08:	e08f0003 	add	r0, pc, r3
  3cbc0c:	e59f3028 	ldr	r3, [pc, #40]	; 3cbc3c <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0x1c0>
  3cbc10:	e08f2002 	add	r2, pc, r2
  3cbc14:	e08f3003 	add	r3, pc, r3
  3cbc18:	ebfe95d8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cbc1c:	e5960004 	ldr	r0, [r6, #4]
  3cbc20:	eaffffbe 	b	3cbb20 <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE+0xa4>
  3cbc24:	0096a604 	.word	0x0096a604
  3cbc28:	0095e2e4 	.word	0x0095e2e4
  3cbc2c:	0095e318 	.word	0x0095e318
  3cbc30:	00961e18 	.word	0x00961e18
  3cbc34:	0095e18c 	.word	0x0095e18c
  3cbc38:	0096396c 	.word	0x0096396c
  3cbc3c:	0095e1bc 	.word	0x0095e1bc
