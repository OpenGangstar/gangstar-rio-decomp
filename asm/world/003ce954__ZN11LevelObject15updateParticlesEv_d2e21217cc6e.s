/* _ZN11LevelObject15updateParticlesEv
 * LevelObject::updateParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30060
 * Address: 0x003ce954  Size: 0x398
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 30060
 * Status: analysis listing
 */

003ce954 <_ZN11LevelObject15updateParticlesEv>:
  3ce954:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ce958:	e590305c 	ldr	r3, [r0, #92]
  3ce95c:	e5902060 	ldr	r2, [r0, #96]
  3ce960:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3ce964:	e1a0a000 	mov	sl, r0
  3ce968:	e0632002 	rsb	r2, r3, r2
  3ce96c:	e1b02122 	lsrs	r2, r2, #2
  3ce970:	0a0000c2 	beq	3cec80 <_ZN11LevelObject15updateParticlesEv+0x32c>
  3ce974:	e59f1350 	ldr	r1, [pc, #848]	; 3ceccc <_ZN11LevelObject15updateParticlesEv+0x378>
  3ce978:	e3a02000 	mov	r2, #0	; 0x0
  3ce97c:	e59f034c 	ldr	r0, [pc, #844]	; 3cecd0 <_ZN11LevelObject15updateParticlesEv+0x37c>
  3ce980:	e1a08002 	mov	r8, r2
  3ce984:	e08f1001 	add	r1, pc, r1
  3ce988:	e58d1004 	str	r1, [sp, #4]
  3ce98c:	e59f1340 	ldr	r1, [pc, #832]	; 3cecd4 <_ZN11LevelObject15updateParticlesEv+0x380>
  3ce990:	e08f0000 	add	r0, pc, r0
  3ce994:	e58d0000 	str	r0, [sp]
  3ce998:	e08f1001 	add	r1, pc, r1
  3ce99c:	e58d100c 	str	r1, [sp, #12]
  3ce9a0:	e59f1330 	ldr	r1, [pc, #816]	; 3cecd8 <_ZN11LevelObject15updateParticlesEv+0x384>
  3ce9a4:	e08f1001 	add	r1, pc, r1
  3ce9a8:	e58d1010 	str	r1, [sp, #16]
  3ce9ac:	e59f1328 	ldr	r1, [pc, #808]	; 3cecdc <_ZN11LevelObject15updateParticlesEv+0x388>
  3ce9b0:	e08f1001 	add	r1, pc, r1
  3ce9b4:	e58d1014 	str	r1, [sp, #20]
  3ce9b8:	ea00000f 	b	3ce9fc <_ZN11LevelObject15updateParticlesEv+0xa8>
  3ce9bc:	e5973004 	ldr	r3, [r7, #4]
  3ce9c0:	e3530000 	cmp	r3, #0	; 0x0
  3ce9c4:	0a000005 	beq	3ce9e0 <_ZN11LevelObject15updateParticlesEv+0x8c>
  3ce9c8:	eb005b86 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3ce9cc:	e5971008 	ldr	r1, [r7, #8]
  3ce9d0:	e5972004 	ldr	r2, [r7, #4]
  3ce9d4:	eb005fb6 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  3ce9d8:	e3a03000 	mov	r3, #0	; 0x0
  3ce9dc:	e5873004 	str	r3, [r7, #4]
  3ce9e0:	e59a305c 	ldr	r3, [sl, #92]
  3ce9e4:	e2888001 	add	r8, r8, #1	; 0x1
  3ce9e8:	e59a1060 	ldr	r1, [sl, #96]
  3ce9ec:	e1a02008 	mov	r2, r8
  3ce9f0:	e0631001 	rsb	r1, r3, r1
  3ce9f4:	e1580141 	cmp	r8, r1, asr #2
  3ce9f8:	2a0000a0 	bcs	3cec80 <_ZN11LevelObject15updateParticlesEv+0x32c>
  3ce9fc:	e59d0000 	ldr	r0, [sp]
  3cea00:	e7937102 	ldr	r7, [r3, r2, lsl #2]
  3cea04:	e5901000 	ldr	r1, [r0]
  3cea08:	e5d13000 	ldrb	r3, [r1]
  3cea0c:	e3530000 	cmp	r3, #0	; 0x0
  3cea10:	0affffe9 	beq	3ce9bc <_ZN11LevelObject15updateParticlesEv+0x68>
  3cea14:	e5979000 	ldr	r9, [r7]
  3cea18:	e3590000 	cmp	r9, #0	; 0x0
  3cea1c:	0affffe6 	beq	3ce9bc <_ZN11LevelObject15updateParticlesEv+0x68>
  3cea20:	e59930f8 	ldr	r3, [r9, #248]
  3cea24:	e2033018 	and	r3, r3, #24	; 0x18
  3cea28:	e3530018 	cmp	r3, #24	; 0x18
  3cea2c:	1affffe2 	bne	3ce9bc <_ZN11LevelObject15updateParticlesEv+0x68>
  3cea30:	e5b940dc 	ldr	r4, [r9, #220]!
  3cea34:	e1540009 	cmp	r4, r9
  3cea38:	0affffdf 	beq	3ce9bc <_ZN11LevelObject15updateParticlesEv+0x68>
  3cea3c:	e59f129c 	ldr	r1, [pc, #668]	; 3cece0 <_ZN11LevelObject15updateParticlesEv+0x38c>
  3cea40:	e58d1008 	str	r1, [sp, #8]
  3cea44:	e3540000 	cmp	r4, #0	; 0x0
  3cea48:	01a05004 	moveq	r5, r4
  3cea4c:	12445004 	subne	r5, r4, #4	; 0x4
  3cea50:	e1a00005 	mov	r0, r5
  3cea54:	eb0b27bb 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3cea58:	e3a02000 	mov	r2, #0	; 0x0
  3cea5c:	e1a03000 	mov	r3, r0
  3cea60:	e5933000 	ldr	r3, [r3]
  3cea64:	e2822001 	add	r2, r2, #1	; 0x1
  3cea68:	e1500003 	cmp	r0, r3
  3cea6c:	1afffffb 	bne	3cea60 <_ZN11LevelObject15updateParticlesEv+0x10c>
  3cea70:	e3520001 	cmp	r2, #1	; 0x1
  3cea74:	0a000033 	beq	3ceb48 <_ZN11LevelObject15updateParticlesEv+0x1f4>
  3cea78:	e59530dc 	ldr	r3, [r5, #220]
  3cea7c:	e28d0024 	add	r0, sp, #36	; 0x24
  3cea80:	e3a02000 	mov	r2, #0	; 0x0
  3cea84:	e3530000 	cmp	r3, #0	; 0x0
  3cea88:	12433004 	subne	r3, r3, #4	; 0x4
  3cea8c:	e1a01003 	mov	r1, r3
  3cea90:	e5933000 	ldr	r3, [r3]
  3cea94:	e1a0e00f 	mov	lr, pc
  3cea98:	e593f08c 	ldr	pc, [r3, #140]
  3cea9c:	e59d6024 	ldr	r6, [sp, #36]
  3ceaa0:	e3560000 	cmp	r6, #0	; 0x0
  3ceaa4:	0a00002b 	beq	3ceb58 <_ZN11LevelObject15updateParticlesEv+0x204>
  3ceaa8:	e5960004 	ldr	r0, [r6, #4]
  3ceaac:	e3500000 	cmp	r0, #0	; 0x0
  3ceab0:	0a000074 	beq	3cec88 <_ZN11LevelObject15updateParticlesEv+0x334>
  3ceab4:	e59d1004 	ldr	r1, [sp, #4]
  3ceab8:	e3a02000 	mov	r2, #0	; 0x0
  3ceabc:	eb0dfee4 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3ceac0:	e6ef6070 	uxtb	r6, r0
  3ceac4:	e35600ff 	cmp	r6, #255	; 0xff
  3ceac8:	0a00000f 	beq	3ceb0c <_ZN11LevelObject15updateParticlesEv+0x1b8>
  3ceacc:	e59d0024 	ldr	r0, [sp, #36]
  3cead0:	e3500000 	cmp	r0, #0	; 0x0
  3cead4:	0a000075 	beq	3cecb0 <_ZN11LevelObject15updateParticlesEv+0x35c>
  3cead8:	e1a01006 	mov	r1, r6
  3ceadc:	e28d301c 	add	r3, sp, #28	; 0x1c
  3ceae0:	e3a02000 	mov	r2, #0	; 0x0
  3ceae4:	eb0edd62 	bl	786074 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSB_>
  3ceae8:	eddd7a07 	flds	s15, [sp, #28]
  3ceaec:	eef57ac0 	fcmpezs	s15
  3ceaf0:	e1a00005 	mov	r0, r5
  3ceaf4:	e5953000 	ldr	r3, [r5]
  3ceaf8:	eef1fa10 	fmstat
  3ceafc:	d3a01000 	movle	r1, #0	; 0x0
  3ceb00:	c3a01001 	movgt	r1, #1	; 0x1
  3ceb04:	e1a0e00f 	mov	lr, pc
  3ceb08:	e593f054 	ldr	pc, [r3, #84]
  3ceb0c:	e59d5024 	ldr	r5, [sp, #36]
  3ceb10:	e3550000 	cmp	r5, #0	; 0x0
  3ceb14:	0a00000b 	beq	3ceb48 <_ZN11LevelObject15updateParticlesEv+0x1f4>
  3ceb18:	e5953000 	ldr	r3, [r5]
  3ceb1c:	e3530002 	cmp	r3, #2	; 0x2
  3ceb20:	0a00004d 	beq	3cec5c <_ZN11LevelObject15updateParticlesEv+0x308>
  3ceb24:	e1a00005 	mov	r0, r5
  3ceb28:	e3a01001 	mov	r1, #1	; 0x1
  3ceb2c:	ebfee051 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ceb30:	e3500000 	cmp	r0, #0	; 0x0
  3ceb34:	1a000003 	bne	3ceb48 <_ZN11LevelObject15updateParticlesEv+0x1f4>
  3ceb38:	e1a00005 	mov	r0, r5
  3ceb3c:	eb0df220 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3ceb40:	e1a00005 	mov	r0, r5
  3ceb44:	ebfef6c6 	bl	38c664 <_ZdlPv>
  3ceb48:	e5944000 	ldr	r4, [r4]
  3ceb4c:	e1590004 	cmp	r9, r4
  3ceb50:	1affffbb 	bne	3cea44 <_ZN11LevelObject15updateParticlesEv+0xf0>
  3ceb54:	eaffff98 	b	3ce9bc <_ZN11LevelObject15updateParticlesEv+0x68>
  3ceb58:	e59500dc 	ldr	r0, [r5, #220]
  3ceb5c:	e3500000 	cmp	r0, #0	; 0x0
  3ceb60:	12400004 	subne	r0, r0, #4	; 0x4
  3ceb64:	eb0b2777 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3ceb68:	e3a02000 	mov	r2, #0	; 0x0
  3ceb6c:	e1a03000 	mov	r3, r0
  3ceb70:	e5933000 	ldr	r3, [r3]
  3ceb74:	e2822001 	add	r2, r2, #1	; 0x1
  3ceb78:	e1500003 	cmp	r0, r3
  3ceb7c:	1afffffb 	bne	3ceb70 <_ZN11LevelObject15updateParticlesEv+0x21c>
  3ceb80:	e3520001 	cmp	r2, #1	; 0x1
  3ceb84:	0a000030 	beq	3cec4c <_ZN11LevelObject15updateParticlesEv+0x2f8>
  3ceb88:	e59530dc 	ldr	r3, [r5, #220]
  3ceb8c:	e28d0020 	add	r0, sp, #32	; 0x20
  3ceb90:	e3a02000 	mov	r2, #0	; 0x0
  3ceb94:	e3530000 	cmp	r3, #0	; 0x0
  3ceb98:	12433004 	subne	r3, r3, #4	; 0x4
  3ceb9c:	e59330dc 	ldr	r3, [r3, #220]
  3ceba0:	e3530000 	cmp	r3, #0	; 0x0
  3ceba4:	12433004 	subne	r3, r3, #4	; 0x4
  3ceba8:	e1a01003 	mov	r1, r3
  3cebac:	e5933000 	ldr	r3, [r3]
  3cebb0:	e1a0e00f 	mov	lr, pc
  3cebb4:	e593f08c 	ldr	pc, [r3, #140]
  3cebb8:	e59db020 	ldr	fp, [sp, #32]
  3cebbc:	e35b0000 	cmp	fp, #0	; 0x0
  3cebc0:	0a000002 	beq	3cebd0 <_ZN11LevelObject15updateParticlesEv+0x27c>
  3cebc4:	e1a0000b 	mov	r0, fp
  3cebc8:	e3a01001 	mov	r1, #1	; 0x1
  3cebcc:	ebfee01b 	bl	386c40 <__aeabi_uwrite8+0x610>
  3cebd0:	e59d6024 	ldr	r6, [sp, #36]
  3cebd4:	e58db024 	str	fp, [sp, #36]
  3cebd8:	e3560000 	cmp	r6, #0	; 0x0
  3cebdc:	0a00000b 	beq	3cec10 <_ZN11LevelObject15updateParticlesEv+0x2bc>
  3cebe0:	e5963000 	ldr	r3, [r6]
  3cebe4:	e3530002 	cmp	r3, #2	; 0x2
  3cebe8:	0a000021 	beq	3cec74 <_ZN11LevelObject15updateParticlesEv+0x320>
  3cebec:	e1a00006 	mov	r0, r6
  3cebf0:	e3a01001 	mov	r1, #1	; 0x1
  3cebf4:	ebfee01f 	bl	386c78 <__aeabi_uwrite8+0x648>
  3cebf8:	e3500000 	cmp	r0, #0	; 0x0
  3cebfc:	1a000003 	bne	3cec10 <_ZN11LevelObject15updateParticlesEv+0x2bc>
  3cec00:	e1a00006 	mov	r0, r6
  3cec04:	eb0df1ee 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3cec08:	e1a00006 	mov	r0, r6
  3cec0c:	ebfef694 	bl	38c664 <_ZdlPv>
  3cec10:	e59d6020 	ldr	r6, [sp, #32]
  3cec14:	e3560000 	cmp	r6, #0	; 0x0
  3cec18:	0a00000b 	beq	3cec4c <_ZN11LevelObject15updateParticlesEv+0x2f8>
  3cec1c:	e5963000 	ldr	r3, [r6]
  3cec20:	e3530002 	cmp	r3, #2	; 0x2
  3cec24:	0a00000f 	beq	3cec68 <_ZN11LevelObject15updateParticlesEv+0x314>
  3cec28:	e1a00006 	mov	r0, r6
  3cec2c:	e3a01001 	mov	r1, #1	; 0x1
  3cec30:	ebfee010 	bl	386c78 <__aeabi_uwrite8+0x648>
  3cec34:	e3500000 	cmp	r0, #0	; 0x0
  3cec38:	1a000003 	bne	3cec4c <_ZN11LevelObject15updateParticlesEv+0x2f8>
  3cec3c:	e1a00006 	mov	r0, r6
  3cec40:	eb0df1df 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3cec44:	e1a00006 	mov	r0, r6
  3cec48:	ebfef685 	bl	38c664 <_ZdlPv>
  3cec4c:	e59d6024 	ldr	r6, [sp, #36]
  3cec50:	e3560000 	cmp	r6, #0	; 0x0
  3cec54:	0affffbb 	beq	3ceb48 <_ZN11LevelObject15updateParticlesEv+0x1f4>
  3cec58:	eaffff92 	b	3ceaa8 <_ZN11LevelObject15updateParticlesEv+0x154>
  3cec5c:	e1a00005 	mov	r0, r5
  3cec60:	eb0df862 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3cec64:	eaffffae 	b	3ceb24 <_ZN11LevelObject15updateParticlesEv+0x1d0>
  3cec68:	e1a00006 	mov	r0, r6
  3cec6c:	eb0df85f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3cec70:	eaffffec 	b	3cec28 <_ZN11LevelObject15updateParticlesEv+0x2d4>
  3cec74:	e1a00006 	mov	r0, r6
  3cec78:	eb0df85c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3cec7c:	eaffffda 	b	3cebec <_ZN11LevelObject15updateParticlesEv+0x298>
  3cec80:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3cec84:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cec88:	e59d2008 	ldr	r2, [sp, #8]
  3cec8c:	e3a010a6 	mov	r1, #166	; 0xa6
  3cec90:	e59f304c 	ldr	r3, [pc, #76]	; 3cece4 <_ZN11LevelObject15updateParticlesEv+0x390>
  3cec94:	e08f0002 	add	r0, pc, r2
  3cec98:	e59f2048 	ldr	r2, [pc, #72]	; 3cece8 <_ZN11LevelObject15updateParticlesEv+0x394>
  3cec9c:	e08f3003 	add	r3, pc, r3
  3ceca0:	e08f2002 	add	r2, pc, r2
  3ceca4:	ebfe89b5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ceca8:	e5960004 	ldr	r0, [r6, #4]
  3cecac:	eaffff80 	b	3ceab4 <_ZN11LevelObject15updateParticlesEv+0x160>
  3cecb0:	e59d000c 	ldr	r0, [sp, #12]
  3cecb4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cecb8:	e59d2010 	ldr	r2, [sp, #16]
  3cecbc:	e59d3014 	ldr	r3, [sp, #20]
  3cecc0:	ebfe89ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cecc4:	e59d0024 	ldr	r0, [sp, #36]
  3cecc8:	eaffff82 	b	3cead8 <_ZN11LevelObject15updateParticlesEv+0x184>
  3ceccc:	0095e088 	.word	0x0095e088
  3cecd0:	00ab8f50 	.word	0x00ab8f50
  3cecd4:	0095b3fc 	.word	0x0095b3fc
  3cecd8:	00960b84 	.word	0x00960b84
  3cecdc:	0095b420 	.word	0x0095b420
  3cece0:	0095b100 	.word	0x0095b100
  3cece4:	0095b134 	.word	0x0095b134
  3cece8:	009608dc 	.word	0x009608dc
