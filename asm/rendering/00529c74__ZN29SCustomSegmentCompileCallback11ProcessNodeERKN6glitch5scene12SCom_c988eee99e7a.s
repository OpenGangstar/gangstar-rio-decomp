/* _ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i
 * SCustomSegmentCompileCallback::ProcessNode(glitch::scene::SCompileInfo const&, glitch::scene::ISceneNode*, SSegmentExt&, SSegmentExt&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27702
 * Address: 0x00529c74  Size: 0x4a8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27702
 * Status: analysis listing
 */

00529c74 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i>:
  529c74:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  529c78:	e1a04002 	mov	r4, r2
  529c7c:	e24dd018 	sub	sp, sp, #24	; 0x18
  529c80:	e1a00002 	mov	r0, r2
  529c84:	e1a08003 	mov	r8, r3
  529c88:	e5923000 	ldr	r3, [r2]
  529c8c:	e1a05001 	mov	r5, r1
  529c90:	e59d603c 	ldr	r6, [sp, #60]
  529c94:	e1a0e00f 	mov	lr, pc
  529c98:	e593f0c4 	ldr	pc, [r3, #196]
  529c9c:	e59470fc 	ldr	r7, [r4, #252]
  529ca0:	e3570000 	cmp	r7, #0	; 0x0
  529ca4:	0a000075 	beq	529e80 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x20c>
  529ca8:	e3760001 	cmn	r6, #1	; 0x1
  529cac:	10866086 	addne	r6, r6, r6, lsl #1
  529cb0:	028d1018 	addeq	r1, sp, #24	; 0x18
  529cb4:	05953008 	ldreq	r3, [r5, #8]
  529cb8:	128d1018 	addne	r1, sp, #24	; 0x18
  529cbc:	15953008 	ldrne	r3, [r5, #8]
  529cc0:	10877106 	addne	r7, r7, r6, lsl #2
  529cc4:	02870008 	addeq	r0, r7, #8	; 0x8
  529cc8:	12870014 	addne	r0, r7, #20	; 0x14
  529ccc:	0521300c 	streq	r3, [r1, #-12]!
  529cd0:	15213010 	strne	r3, [r1, #-16]!
  529cd4:	eb0078e6 	bl	548074 <_ZNSt6vectorIiSaIiEE9push_backERKi>
  529cd8:	e5943000 	ldr	r3, [r4]
  529cdc:	e1a00004 	mov	r0, r4
  529ce0:	e1a0e00f 	mov	lr, pc
  529ce4:	e593f068 	ldr	pc, [r3, #104]
  529ce8:	e1d531bc 	ldrh	r3, [r5, #28]
  529cec:	e59f13d8 	ldr	r1, [pc, #984]	; 52a0cc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x458>
  529cf0:	e3833001 	orr	r3, r3, #1	; 0x1
  529cf4:	e1c531bc 	strh	r3, [r5, #28]
  529cf8:	e08f1001 	add	r1, pc, r1
  529cfc:	e1a06000 	mov	r6, r0
  529d00:	ebf91d7d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529d04:	e3500000 	cmp	r0, #0	; 0x0
  529d08:	0a000024 	beq	529da0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x12c>
  529d0c:	e28d7004 	add	r7, sp, #4	; 0x4
  529d10:	e1a01006 	mov	r1, r6
  529d14:	e28d2014 	add	r2, sp, #20	; 0x14
  529d18:	e1a00007 	mov	r0, r7
  529d1c:	ebfb2cc9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  529d20:	e1a00007 	mov	r0, r7
  529d24:	eb009387 	bl	54eb48 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x7ac>
  529d28:	e5953008 	ldr	r3, [r5, #8]
  529d2c:	e28d1010 	add	r1, sp, #16	; 0x10
  529d30:	e5803000 	str	r3, [r0]
  529d34:	e59d0004 	ldr	r0, [sp, #4]
  529d38:	e240000c 	sub	r0, r0, #12	; 0xc
  529d3c:	ebfb6cc7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  529d40:	e59f7388 	ldr	r7, [pc, #904]	; 52a0d0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x45c>
  529d44:	e1a00006 	mov	r0, r6
  529d48:	e08f7007 	add	r7, pc, r7
  529d4c:	e1a01007 	mov	r1, r7
  529d50:	ebfffe22 	bl	5295e0 <_Z7stristrPKcS0_>
  529d54:	e3500000 	cmp	r0, #0	; 0x0
  529d58:	0a000029 	beq	529e04 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x190>
  529d5c:	e59f1370 	ldr	r1, [pc, #880]	; 52a0d4 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x460>
  529d60:	e1a00004 	mov	r0, r4
  529d64:	e08f1001 	add	r1, pc, r1
  529d68:	ebfffe5a 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  529d6c:	e59f1364 	ldr	r1, [pc, #868]	; 52a0d8 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x464>
  529d70:	e08f1001 	add	r1, pc, r1
  529d74:	ebfffe57 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  529d78:	e3500000 	cmp	r0, #0	; 0x0
  529d7c:	0a000002 	beq	529d8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x118>
  529d80:	e598201c 	ldr	r2, [r8, #28]
  529d84:	e3520000 	cmp	r2, #0	; 0x0
  529d88:	0a000048 	beq	529eb0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x23c>
  529d8c:	e1d800f0 	ldrsh	r0, [r8]
  529d90:	e2900001 	adds	r0, r0, #1	; 0x1
  529d94:	13a00001 	movne	r0, #1	; 0x1
  529d98:	e28dd018 	add	sp, sp, #24	; 0x18
  529d9c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  529da0:	e59f1334 	ldr	r1, [pc, #820]	; 52a0dc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x468>
  529da4:	e1a00006 	mov	r0, r6
  529da8:	e08f1001 	add	r1, pc, r1
  529dac:	ebf91d52 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529db0:	e3500000 	cmp	r0, #0	; 0x0
  529db4:	1affffd4 	bne	529d0c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x98>
  529db8:	e59f1320 	ldr	r1, [pc, #800]	; 52a0e0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x46c>
  529dbc:	e1a00006 	mov	r0, r6
  529dc0:	e08f1001 	add	r1, pc, r1
  529dc4:	ebf91d4c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529dc8:	e3500000 	cmp	r0, #0	; 0x0
  529dcc:	1affffce 	bne	529d0c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x98>
  529dd0:	e59f130c 	ldr	r1, [pc, #780]	; 52a0e4 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x470>
  529dd4:	e1a00006 	mov	r0, r6
  529dd8:	e08f1001 	add	r1, pc, r1
  529ddc:	ebf91d46 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529de0:	e3500000 	cmp	r0, #0	; 0x0
  529de4:	1affffc8 	bne	529d0c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x98>
  529de8:	e59f12f8 	ldr	r1, [pc, #760]	; 52a0e8 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x474>
  529dec:	e1a00006 	mov	r0, r6
  529df0:	e08f1001 	add	r1, pc, r1
  529df4:	ebf91d40 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529df8:	e3500000 	cmp	r0, #0	; 0x0
  529dfc:	1affffc2 	bne	529d0c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x98>
  529e00:	eaffffce 	b	529d40 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0xcc>
  529e04:	e59f12e0 	ldr	r1, [pc, #736]	; 52a0ec <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x478>
  529e08:	e1a00006 	mov	r0, r6
  529e0c:	e08f1001 	add	r1, pc, r1
  529e10:	ebfffdf2 	bl	5295e0 <_Z7stristrPKcS0_>
  529e14:	e3500000 	cmp	r0, #0	; 0x0
  529e18:	0a000030 	beq	529ee0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x26c>
  529e1c:	e3a03003 	mov	r3, #3	; 0x3
  529e20:	e1a00004 	mov	r0, r4
  529e24:	e1c830b0 	strh	r3, [r8]
  529e28:	e5943000 	ldr	r3, [r4]
  529e2c:	e1a0e00f 	mov	lr, pc
  529e30:	e593f0c4 	ldr	pc, [r3, #196]
  529e34:	e3063164 	movw	r3, #24932	; 0x6164
  529e38:	e3463c65 	movt	r3, #27749	; 0x6c65
  529e3c:	e1500003 	cmp	r0, r3
  529e40:	0a000051 	beq	529f8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x318>
  529e44:	e59f12a4 	ldr	r1, [pc, #676]	; 52a0f0 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x47c>
  529e48:	e1a00004 	mov	r0, r4
  529e4c:	e08f1001 	add	r1, pc, r1
  529e50:	ebfffe3c 	bl	529748 <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc>
  529e54:	e3500000 	cmp	r0, #0	; 0x0
  529e58:	0affffcb 	beq	529d8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x118>
  529e5c:	e598201c 	ldr	r2, [r8, #28]
  529e60:	e3520000 	cmp	r2, #0	; 0x0
  529e64:	0a000050 	beq	529fac <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x338>
  529e68:	e1a00005 	mov	r0, r5
  529e6c:	ebffff1a 	bl	529adc <_Z4HideRKN6glitch5scene12SCompileInfoE>
  529e70:	e1d800f0 	ldrsh	r0, [r8]
  529e74:	e2900001 	adds	r0, r0, #1	; 0x1
  529e78:	13a00001 	movne	r0, #1	; 0x1
  529e7c:	eaffffc5 	b	529d98 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x124>
  529e80:	e3a0008c 	mov	r0, #140	; 0x8c
  529e84:	ebf989f4 	bl	38c65c <_Znwj>
  529e88:	e3a01000 	mov	r1, #0	; 0x0
  529e8c:	e3a0208c 	mov	r2, #140	; 0x8c
  529e90:	e1a07000 	mov	r7, r0
  529e94:	ebf91b35 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  529e98:	e1a00007 	mov	r0, r7
  529e9c:	ebffff5c 	bl	529c14 <_ZN13BatchUserDataC1Ev>
  529ea0:	e1a00004 	mov	r0, r4
  529ea4:	e1a01007 	mov	r1, r7
  529ea8:	ebffd8c7 	bl	5201cc <_ZN6glitch5scene10ISceneNode11setUserDataEPNS_9IUserDataE>
  529eac:	eaffff7d 	b	529ca8 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x34>
  529eb0:	e1a01000 	mov	r1, r0
  529eb4:	e1a00008 	mov	r0, r8
  529eb8:	eb0007ba 	bl	52bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>
  529ebc:	e598301c 	ldr	r3, [r8, #28]
  529ec0:	e5932040 	ldr	r2, [r3, #64]
  529ec4:	e593303c 	ldr	r3, [r3, #60]
  529ec8:	e1530002 	cmp	r3, r2
  529ecc:	13a03002 	movne	r3, #2	; 0x2
  529ed0:	13a00001 	movne	r0, #1	; 0x1
  529ed4:	11c830b0 	strhne	r3, [r8]
  529ed8:	1affffae 	bne	529d98 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x124>
  529edc:	eaffffaa 	b	529d8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x118>
  529ee0:	e59f120c 	ldr	r1, [pc, #524]	; 52a0f4 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x480>
  529ee4:	e1a00006 	mov	r0, r6
  529ee8:	e08f1001 	add	r1, pc, r1
  529eec:	ebf91d02 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529ef0:	e3500000 	cmp	r0, #0	; 0x0
  529ef4:	0a000030 	beq	529fbc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x348>
  529ef8:	e59f91f8 	ldr	r9, [pc, #504]	; 52a0f8 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x484>
  529efc:	e1a0a004 	mov	sl, r4
  529f00:	e08f9009 	add	r9, pc, r9
  529f04:	e59a3000 	ldr	r3, [sl]
  529f08:	e1a0000a 	mov	r0, sl
  529f0c:	e1a0e00f 	mov	lr, pc
  529f10:	e593f068 	ldr	pc, [r3, #104]
  529f14:	e1a01007 	mov	r1, r7
  529f18:	ebfffdb0 	bl	5295e0 <_Z7stristrPKcS0_>
  529f1c:	e3500000 	cmp	r0, #0	; 0x0
  529f20:	0a000010 	beq	529f68 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2f4>
  529f24:	e3a03001 	mov	r3, #1	; 0x1
  529f28:	e59aa0d8 	ldr	sl, [sl, #216]
  529f2c:	e35a0000 	cmp	sl, #0	; 0x0
  529f30:	0a00004c 	beq	52a068 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x3f4>
  529f34:	e3530000 	cmp	r3, #0	; 0x0
  529f38:	0afffff1 	beq	529f04 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x290>
  529f3c:	e1a00005 	mov	r0, r5
  529f40:	ebfffee5 	bl	529adc <_Z4HideRKN6glitch5scene12SCompileInfoE>
  529f44:	e1a00004 	mov	r0, r4
  529f48:	e5943000 	ldr	r3, [r4]
  529f4c:	e3a01000 	mov	r1, #0	; 0x0
  529f50:	e1a0e00f 	mov	lr, pc
  529f54:	e593f054 	ldr	pc, [r3, #84]
  529f58:	e1d800f0 	ldrsh	r0, [r8]
  529f5c:	e2900001 	adds	r0, r0, #1	; 0x1
  529f60:	13a00001 	movne	r0, #1	; 0x1
  529f64:	eaffff8b 	b	529d98 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x124>
  529f68:	e59a3000 	ldr	r3, [sl]
  529f6c:	e1a0000a 	mov	r0, sl
  529f70:	e1a0e00f 	mov	lr, pc
  529f74:	e593f068 	ldr	pc, [r3, #104]
  529f78:	e1a01009 	mov	r1, r9
  529f7c:	ebfffd97 	bl	5295e0 <_Z7stristrPKcS0_>
  529f80:	e2503000 	subs	r3, r0, #0	; 0x0
  529f84:	1affffe6 	bne	529f24 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2b0>
  529f88:	eaffffe6 	b	529f28 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2b4>
  529f8c:	e59f1168 	ldr	r1, [pc, #360]	; 52a0fc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x488>
  529f90:	e1a00004 	mov	r0, r4
  529f94:	e08f1001 	add	r1, pc, r1
  529f98:	ebfffdce 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  529f9c:	e59f115c 	ldr	r1, [pc, #348]	; 52a100 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x48c>
  529fa0:	e08f1001 	add	r1, pc, r1
  529fa4:	ebfffdcb 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  529fa8:	eaffffa9 	b	529e54 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x1e0>
  529fac:	e1a01000 	mov	r1, r0
  529fb0:	e1a00008 	mov	r0, r8
  529fb4:	eb00077b 	bl	52bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>
  529fb8:	eaffffaa 	b	529e68 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x1f4>
  529fbc:	e1a00006 	mov	r0, r6
  529fc0:	ebfffdb3 	bl	529694 <_Z11isBillboardPKc>
  529fc4:	e3500000 	cmp	r0, #0	; 0x0
  529fc8:	0a000005 	beq	529fe4 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x370>
  529fcc:	e59d3038 	ldr	r3, [sp, #56]
  529fd0:	e1580003 	cmp	r8, r3
  529fd4:	03a03001 	moveq	r3, #1	; 0x1
  529fd8:	03a00001 	moveq	r0, #1	; 0x1
  529fdc:	01c830b0 	strheq	r3, [r8]
  529fe0:	0affff6c 	beq	529d98 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x124>
  529fe4:	e59f1118 	ldr	r1, [pc, #280]	; 52a104 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x490>
  529fe8:	e1a00006 	mov	r0, r6
  529fec:	e08f1001 	add	r1, pc, r1
  529ff0:	ebf91cc1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  529ff4:	e3500000 	cmp	r0, #0	; 0x0
  529ff8:	0a000007 	beq	52a01c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x3a8>
  529ffc:	e59f1104 	ldr	r1, [pc, #260]	; 52a108 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x494>
  52a000:	e1a00006 	mov	r0, r6
  52a004:	e08f1001 	add	r1, pc, r1
  52a008:	ebf91cbb 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  52a00c:	e3500000 	cmp	r0, #0	; 0x0
  52a010:	13a00000 	movne	r0, #0	; 0x0
  52a014:	1affff5f 	bne	529d98 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x124>
  52a018:	eaffff5b 	b	529d8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x118>
  52a01c:	e59f10e8 	ldr	r1, [pc, #232]	; 52a10c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x498>
  52a020:	e1a00006 	mov	r0, r6
  52a024:	e08f1001 	add	r1, pc, r1
  52a028:	ebf91cb3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  52a02c:	e3500000 	cmp	r0, #0	; 0x0
  52a030:	1afffff1 	bne	529ffc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x388>
  52a034:	e59f10d4 	ldr	r1, [pc, #212]	; 52a110 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x49c>
  52a038:	e1a00006 	mov	r0, r6
  52a03c:	e08f1001 	add	r1, pc, r1
  52a040:	ebf91cad 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  52a044:	e3500000 	cmp	r0, #0	; 0x0
  52a048:	1affffeb 	bne	529ffc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x388>
  52a04c:	e59f10c0 	ldr	r1, [pc, #192]	; 52a114 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x4a0>
  52a050:	e1a00006 	mov	r0, r6
  52a054:	e08f1001 	add	r1, pc, r1
  52a058:	ebf91ca7 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  52a05c:	e3500000 	cmp	r0, #0	; 0x0
  52a060:	1affffe5 	bne	529ffc <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x388>
  52a064:	eaffff48 	b	529d8c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x118>
  52a068:	e3530000 	cmp	r3, #0	; 0x0
  52a06c:	1affffb2 	bne	529f3c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2c8>
  52a070:	e59f10a0 	ldr	r1, [pc, #160]	; 52a118 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x4a4>
  52a074:	e1a00006 	mov	r0, r6
  52a078:	e1c830b0 	strh	r3, [r8]
  52a07c:	e08f1001 	add	r1, pc, r1
  52a080:	ebf91c9d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  52a084:	e3500000 	cmp	r0, #0	; 0x0
  52a088:	0a000007 	beq	52a0ac <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x438>
  52a08c:	e598301c 	ldr	r3, [r8, #28]
  52a090:	e3530000 	cmp	r3, #0	; 0x0
  52a094:	1affffa8 	bne	529f3c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2c8>
  52a098:	e1a00008 	mov	r0, r8
  52a09c:	e1a01004 	mov	r1, r4
  52a0a0:	e3a02001 	mov	r2, #1	; 0x1
  52a0a4:	eb00073f 	bl	52bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>
  52a0a8:	eaffffa3 	b	529f3c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2c8>
  52a0ac:	e598301c 	ldr	r3, [r8, #28]
  52a0b0:	e3530000 	cmp	r3, #0	; 0x0
  52a0b4:	1affffa0 	bne	529f3c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2c8>
  52a0b8:	e1a0200a 	mov	r2, sl
  52a0bc:	e1a00008 	mov	r0, r8
  52a0c0:	e1a01004 	mov	r1, r4
  52a0c4:	eb000737 	bl	52bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>
  52a0c8:	eaffff9b 	b	529f3c <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i+0x2c8>
  52a0cc:	0081c174 	.word	0x0081c174
  52a0d0:	00867558 	.word	0x00867558
  52a0d4:	0081c138 	.word	0x0081c138
  52a0d8:	00819c80 	.word	0x00819c80
  52a0dc:	0081c0d0 	.word	0x0081c0d0
  52a0e0:	0081c0c4 	.word	0x0081c0c4
  52a0e4:	0081c0b4 	.word	0x0081c0b4
  52a0e8:	0081c0a4 	.word	0x0081c0a4
  52a0ec:	0081c09c 	.word	0x0081c09c
  52a0f0:	0081c050 	.word	0x0081c050
  52a0f4:	0081bfb4 	.word	0x0081bfb4
  52a0f8:	0081bfa8 	.word	0x0081bfa8
  52a0fc:	0081bf08 	.word	0x0081bf08
  52a100:	00819a50 	.word	0x00819a50
  52a104:	0081bea0 	.word	0x0081bea0
  52a108:	008199ec 	.word	0x008199ec
  52a10c:	0081be48 	.word	0x0081be48
  52a110:	0081be3c 	.word	0x0081be3c
  52a114:	0081be30 	.word	0x0081be30
  52a118:	0081be34 	.word	0x0081be34
