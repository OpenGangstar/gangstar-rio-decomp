/* _ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE
 * CGameFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26920
 * Address: 0x0046c5fc  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source candidate from embedded path
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Alias symbol indices: 26920
 * Status: analysis listing
 */

0046c5fc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>:
  46c5fc:	e59fc1b8 	ldr	ip, [pc, #440]	; 46c7bc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x1c0>
  46c600:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46c604:	e08fc00c 	add	ip, pc, ip
  46c608:	e24dd024 	sub	sp, sp, #36	; 0x24
  46c60c:	e1a05000 	mov	r5, r0
  46c610:	e1a07001 	mov	r7, r1
  46c614:	e1a06002 	mov	r6, r2
  46c618:	e1a08003 	mov	r8, r3
  46c61c:	e59d4048 	ldr	r4, [sp, #72]
  46c620:	e89c000f 	ldm	ip, {r0, r1, r2, r3}
  46c624:	e28de010 	add	lr, sp, #16	; 0x10
  46c628:	e594c00c 	ldr	ip, [r4, #12]
  46c62c:	e88e000f 	stm	lr, {r0, r1, r2, r3}
  46c630:	e59f0188 	ldr	r0, [pc, #392]	; 46c7c0 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x1c4>
  46c634:	e5941004 	ldr	r1, [r4, #4]
  46c638:	e08f0000 	add	r0, pc, r0
  46c63c:	e59ca008 	ldr	sl, [ip, #8]
  46c640:	eb126230 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  46c644:	e59f3178 	ldr	r3, [pc, #376]	; 46c7c4 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x1c8>
  46c648:	e59db010 	ldr	fp, [sp, #16]
  46c64c:	e79f3003 	ldr	r3, [pc, r3]
  46c650:	e1a0100b 	mov	r1, fp
  46c654:	e5d39000 	ldrb	r9, [r3]
  46c658:	e3590000 	cmp	r9, #0	; 0x0
  46c65c:	159a9098 	ldrne	r9, [sl, #152]
  46c660:	e594a004 	ldr	sl, [r4, #4]
  46c664:	17e099d9 	ubfxne	r9, r9, #19, #1
  46c668:	e1a0000a 	mov	r0, sl
  46c66c:	ebfc1322 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c670:	e3500000 	cmp	r0, #0	; 0x0
  46c674:	0a000029 	beq	46c720 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x124>
  46c678:	e3a09001 	mov	r9, #1	; 0x1
  46c67c:	e59f1144 	ldr	r1, [pc, #324]	; 46c7c8 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x1cc>
  46c680:	e1a0000a 	mov	r0, sl
  46c684:	e08f1001 	add	r1, pc, r1
  46c688:	ebfc131b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c68c:	e3500000 	cmp	r0, #0	; 0x0
  46c690:	0a00001f 	beq	46c714 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x118>
  46c694:	e5940010 	ldr	r0, [r4, #16]
  46c698:	e3500000 	cmp	r0, #0	; 0x0
  46c69c:	da00000e 	ble	46c6dc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xe0>
  46c6a0:	e594c014 	ldr	ip, [r4, #20]
  46c6a4:	e59c3008 	ldr	r3, [ip, #8]
  46c6a8:	e3530002 	cmp	r3, #2	; 0x2
  46c6ac:	13a02018 	movne	r2, #24	; 0x18
  46c6b0:	13a03000 	movne	r3, #0	; 0x0
  46c6b4:	1a000003 	bne	46c6c8 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xcc>
  46c6b8:	ea000007 	b	46c6dc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xe0>
  46c6bc:	e5911008 	ldr	r1, [r1, #8]
  46c6c0:	e3510002 	cmp	r1, #2	; 0x2
  46c6c4:	0a000004 	beq	46c6dc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xe0>
  46c6c8:	e2833001 	add	r3, r3, #1	; 0x1
  46c6cc:	e08c1002 	add	r1, ip, r2
  46c6d0:	e1530000 	cmp	r3, r0
  46c6d4:	e2822018 	add	r2, r2, #24	; 0x18
  46c6d8:	1afffff7 	bne	46c6bc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xc0>
  46c6dc:	e59dc050 	ldr	ip, [sp, #80]
  46c6e0:	e1a00005 	mov	r0, r5
  46c6e4:	e59da04c 	ldr	sl, [sp, #76]
  46c6e8:	e1a01007 	mov	r1, r7
  46c6ec:	e1a02006 	mov	r2, r6
  46c6f0:	e1a03008 	mov	r3, r8
  46c6f4:	e58dc008 	str	ip, [sp, #8]
  46c6f8:	e59dc054 	ldr	ip, [sp, #84]
  46c6fc:	e88d0410 	stm	sp, {r4, sl}
  46c700:	e58dc00c 	str	ip, [sp, #12]
  46c704:	eb0e88ff 	bl	80eb08 <_ZN6glitch7collada15CColladaFactory22createMaterialRendererERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_7SEffectEPKcSB_PNS0_14CRootSceneNodeE>
  46c708:	e1a00005 	mov	r0, r5
  46c70c:	e28dd024 	add	sp, sp, #36	; 0x24
  46c710:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46c714:	e3590000 	cmp	r9, #0	; 0x0
  46c718:	1affffef 	bne	46c6dc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xe0>
  46c71c:	eaffffdc 	b	46c694 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x98>
  46c720:	e1a0100b 	mov	r1, fp
  46c724:	e59d004c 	ldr	r0, [sp, #76]
  46c728:	ebfc12f3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c72c:	e3500000 	cmp	r0, #0	; 0x0
  46c730:	1affffd0 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c734:	e59db014 	ldr	fp, [sp, #20]
  46c738:	e1a0000a 	mov	r0, sl
  46c73c:	e1a0100b 	mov	r1, fp
  46c740:	ebfc12ed 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c744:	e3500000 	cmp	r0, #0	; 0x0
  46c748:	1affffca 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c74c:	e1a0100b 	mov	r1, fp
  46c750:	e59d004c 	ldr	r0, [sp, #76]
  46c754:	ebfc12e8 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c758:	e3500000 	cmp	r0, #0	; 0x0
  46c75c:	1affffc5 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c760:	e59db018 	ldr	fp, [sp, #24]
  46c764:	e1a0000a 	mov	r0, sl
  46c768:	e1a0100b 	mov	r1, fp
  46c76c:	ebfc12e2 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c770:	e3500000 	cmp	r0, #0	; 0x0
  46c774:	1affffbf 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c778:	e1a0100b 	mov	r1, fp
  46c77c:	e59d004c 	ldr	r0, [sp, #76]
  46c780:	ebfc12dd 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c784:	e3500000 	cmp	r0, #0	; 0x0
  46c788:	1affffba 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c78c:	e59db01c 	ldr	fp, [sp, #28]
  46c790:	e1a0000a 	mov	r0, sl
  46c794:	e1a0100b 	mov	r1, fp
  46c798:	ebfc12d7 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c79c:	e3500000 	cmp	r0, #0	; 0x0
  46c7a0:	1affffb4 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c7a4:	e1a0100b 	mov	r1, fp
  46c7a8:	e59d004c 	ldr	r0, [sp, #76]
  46c7ac:	ebfc12d2 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c7b0:	e3500000 	cmp	r0, #0	; 0x0
  46c7b4:	1affffaf 	bne	46c678 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x7c>
  46c7b8:	eaffffaf 	b	46c67c <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x80>
  46c7bc:	009bd198 	.word	0x009bd198
  46c7c0:	008cb804 	.word	0x008cb804
  46c7c4:	00a19d7c 	.word	0x00a19d7c
  46c7c8:	008cb7cc 	.word	0x008cb7cc
