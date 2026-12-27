/* _ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs
 * Application::setDefaultMaterialTechnique(boost::intrusive_ptr<glitch::scene::ISceneNode>, std::basic_string<char, std::char_traits<char>, std::allocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23950
 * Address: 0x0041f9b8  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 23950
 * Status: analysis listing
 */

0041f9b8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs>:
  41f9b8:	e92d4070 	push	{r4, r5, r6, lr}
  41f9bc:	e1a05001 	mov	r5, r1
  41f9c0:	e5901000 	ldr	r1, [r0]
  41f9c4:	e24dd008 	sub	sp, sp, #8	; 0x8
  41f9c8:	e1a04000 	mov	r4, r0
  41f9cc:	e3510000 	cmp	r1, #0	; 0x0
  41f9d0:	0a000048 	beq	41faf8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x140>
  41f9d4:	e5952000 	ldr	r2, [r5]
  41f9d8:	e28d0004 	add	r0, sp, #4	; 0x4
  41f9dc:	eb09e3f7 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  41f9e0:	e59d4004 	ldr	r4, [sp, #4]
  41f9e4:	e3540000 	cmp	r4, #0	; 0x0
  41f9e8:	0a000022 	beq	41fa78 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xc0>
  41f9ec:	e5943000 	ldr	r3, [r4]
  41f9f0:	e3a01001 	mov	r1, #1	; 0x1
  41f9f4:	e513600c 	ldr	r6, [r3, #-12]
  41f9f8:	e0845006 	add	r5, r4, r6
  41f9fc:	e2850004 	add	r0, r5, #4	; 0x4
  41fa00:	ebfd9c9c 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fa04:	e3500000 	cmp	r0, #0	; 0x0
  41fa08:	0a00001c 	beq	41fa80 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xc8>
  41fa0c:	e3540000 	cmp	r4, #0	; 0x0
  41fa10:	0a000018 	beq	41fa78 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xc0>
  41fa14:	e1a01004 	mov	r1, r4
  41fa18:	e5943000 	ldr	r3, [r4]
  41fa1c:	e1a0000d 	mov	r0, sp
  41fa20:	e3a02000 	mov	r2, #0	; 0x0
  41fa24:	e1a0e00f 	mov	lr, pc
  41fa28:	e593f08c 	ldr	pc, [r3, #140]
  41fa2c:	e59d4000 	ldr	r4, [sp]
  41fa30:	e3540000 	cmp	r4, #0	; 0x0
  41fa34:	0a00000f 	beq	41fa78 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xc0>
  41fa38:	e5943000 	ldr	r3, [r4]
  41fa3c:	e3530002 	cmp	r3, #2	; 0x2
  41fa40:	0a00001f 	beq	41fac4 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x10c>
  41fa44:	e1a00004 	mov	r0, r4
  41fa48:	e3a01001 	mov	r1, #1	; 0x1
  41fa4c:	ebfd9c89 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fa50:	e3500000 	cmp	r0, #0	; 0x0
  41fa54:	0a000012 	beq	41faa4 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xec>
  41fa58:	e5940004 	ldr	r0, [r4, #4]
  41fa5c:	e3500000 	cmp	r0, #0	; 0x0
  41fa60:	0a00001a 	beq	41fad0 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x118>
  41fa64:	e59f10b4 	ldr	r1, [pc, #180]	; 41fb20 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x168>
  41fa68:	e08f1001 	add	r1, pc, r1
  41fa6c:	eb0cb996 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  41fa70:	e35000ff 	cmp	r0, #255	; 0xff
  41fa74:	15c40008 	strbne	r0, [r4, #8]
  41fa78:	e28dd008 	add	sp, sp, #8	; 0x8
  41fa7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  41fa80:	e1a00005 	mov	r0, r5
  41fa84:	e7943006 	ldr	r3, [r4, r6]
  41fa88:	e1a0e00f 	mov	lr, pc
  41fa8c:	e593f008 	ldr	pc, [r3, #8]
  41fa90:	e7943006 	ldr	r3, [r4, r6]
  41fa94:	e1a00005 	mov	r0, r5
  41fa98:	e1a0e00f 	mov	lr, pc
  41fa9c:	e593f004 	ldr	pc, [r3, #4]
  41faa0:	eaffffd9 	b	41fa0c <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x54>
  41faa4:	e1a00004 	mov	r0, r4
  41faa8:	eb0cae45 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  41faac:	e1a00004 	mov	r0, r4
  41fab0:	ebfdb2eb 	bl	38c664 <_ZdlPv>
  41fab4:	e5940004 	ldr	r0, [r4, #4]
  41fab8:	e3500000 	cmp	r0, #0	; 0x0
  41fabc:	1affffe8 	bne	41fa64 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xac>
  41fac0:	ea000002 	b	41fad0 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x118>
  41fac4:	e1a00004 	mov	r0, r4
  41fac8:	eb0cb4c8 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  41facc:	eaffffdc 	b	41fa44 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x8c>
  41fad0:	e59f004c 	ldr	r0, [pc, #76]	; 41fb24 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x16c>
  41fad4:	e3a010a6 	mov	r1, #166	; 0xa6
  41fad8:	e59f2048 	ldr	r2, [pc, #72]	; 41fb28 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x170>
  41fadc:	e59f3048 	ldr	r3, [pc, #72]	; 41fb2c <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x174>
  41fae0:	e08f0000 	add	r0, pc, r0
  41fae4:	e08f2002 	add	r2, pc, r2
  41fae8:	e08f3003 	add	r3, pc, r3
  41faec:	ebfd4623 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  41faf0:	e5940004 	ldr	r0, [r4, #4]
  41faf4:	eaffffda 	b	41fa64 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0xac>
  41faf8:	e59f0030 	ldr	r0, [pc, #48]	; 41fb30 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x178>
  41fafc:	e3a010a6 	mov	r1, #166	; 0xa6
  41fb00:	e59f202c 	ldr	r2, [pc, #44]	; 41fb34 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x17c>
  41fb04:	e59f302c 	ldr	r3, [pc, #44]	; 41fb38 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x180>
  41fb08:	e08f0000 	add	r0, pc, r0
  41fb0c:	e08f2002 	add	r2, pc, r2
  41fb10:	e08f3003 	add	r3, pc, r3
  41fb14:	ebfd4619 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  41fb18:	e5941000 	ldr	r1, [r4]
  41fb1c:	eaffffac 	b	41f9d4 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs+0x1c>
  41fb20:	009a5470 	.word	0x009a5470
  41fb24:	0090a2b4 	.word	0x0090a2b4
  41fb28:	00917558 	.word	0x00917558
  41fb2c:	0090a2e8 	.word	0x0090a2e8
  41fb30:	0090a28c 	.word	0x0090a28c
  41fb34:	00917464 	.word	0x00917464
  41fb38:	0090a2c0 	.word	0x0090a2c0
