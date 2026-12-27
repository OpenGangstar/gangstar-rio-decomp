/* _ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE
 * CHijackWithFadeFactoy::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19779
 * Address: 0x0046cde8  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CHijackWithFadeFactoy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19779
 * Status: analysis listing
 */

0046cde8 <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>:
  46cde8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  46cdec:	e24dd050 	sub	sp, sp, #80	; 0x50
  46cdf0:	e1a07001 	mov	r7, r1
  46cdf4:	e59f111c 	ldr	r1, [pc, #284]	; 46cf18 <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x130>
  46cdf8:	e59d4074 	ldr	r4, [sp, #116]
  46cdfc:	e1a0a002 	mov	sl, r2
  46ce00:	e59f2114 	ldr	r2, [pc, #276]	; 46cf1c <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x134>
  46ce04:	e1a05000 	mov	r5, r0
  46ce08:	e08f1001 	add	r1, pc, r1
  46ce0c:	e1a00004 	mov	r0, r4
  46ce10:	e3a06000 	mov	r6, #0	; 0x0
  46ce14:	e79f2002 	ldr	r2, [pc, r2]
  46ce18:	e58d603c 	str	r6, [sp, #60]
  46ce1c:	e1a08003 	mov	r8, r3
  46ce20:	e58d6044 	str	r6, [sp, #68]
  46ce24:	e58d6048 	str	r6, [sp, #72]
  46ce28:	e58d604c 	str	r6, [sp, #76]
  46ce2c:	e58d2040 	str	r2, [sp, #64]
  46ce30:	ebfc1131 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46ce34:	e59dc070 	ldr	ip, [sp, #112]
  46ce38:	e59d9078 	ldr	r9, [sp, #120]
  46ce3c:	e1500006 	cmp	r0, r6
  46ce40:	028d603c 	addeq	r6, sp, #60	; 0x3c
  46ce44:	0a000026 	beq	46cee4 <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xfc>
  46ce48:	e59f10d0 	ldr	r1, [pc, #208]	; 46cf20 <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x138>
  46ce4c:	e28d4028 	add	r4, sp, #40	; 0x28
  46ce50:	e1a02006 	mov	r2, r6
  46ce54:	e1a00004 	mov	r0, r4
  46ce58:	e08f1001 	add	r1, pc, r1
  46ce5c:	eb0d1078 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  46ce60:	e59d0028 	ldr	r0, [sp, #40]
  46ce64:	e3500000 	cmp	r0, #0	; 0x0
  46ce68:	e58d0014 	str	r0, [sp, #20]
  46ce6c:	0a000002 	beq	46ce7c <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x94>
  46ce70:	e2800004 	add	r0, r0, #4	; 0x4
  46ce74:	e3a01001 	mov	r1, #1	; 0x1
  46ce78:	ebfc6770 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ce7c:	e59d2014 	ldr	r2, [sp, #20]
  46ce80:	e28d0014 	add	r0, sp, #20	; 0x14
  46ce84:	e59d103c 	ldr	r1, [sp, #60]
  46ce88:	e3a03000 	mov	r3, #0	; 0x0
  46ce8c:	e58d3024 	str	r3, [sp, #36]
  46ce90:	e28d603c 	add	r6, sp, #60	; 0x3c
  46ce94:	e58d203c 	str	r2, [sp, #60]
  46ce98:	e59d2040 	ldr	r2, [sp, #64]
  46ce9c:	e58d1014 	str	r1, [sp, #20]
  46cea0:	e58d301c 	str	r3, [sp, #28]
  46cea4:	e58d2018 	str	r2, [sp, #24]
  46cea8:	e59d202c 	ldr	r2, [sp, #44]
  46ceac:	e58d3020 	str	r3, [sp, #32]
  46ceb0:	e58d2040 	str	r2, [sp, #64]
  46ceb4:	eb0d11a8 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  46ceb8:	e1a00004 	mov	r0, r4
  46cebc:	e59f4060 	ldr	r4, [pc, #96]	; 46cf24 <_ZN21CHijackWithFadeFactoy22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x13c>
  46cec0:	eb0d11a5 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  46cec4:	e59d903c 	ldr	r9, [sp, #60]
  46cec8:	e08f4004 	add	r4, pc, r4
  46cecc:	e1a00006 	mov	r0, r6
  46ced0:	e3590000 	cmp	r9, #0	; 0x0
  46ced4:	e1a01004 	mov	r1, r4
  46ced8:	1599900c 	ldrne	r9, [r9, #12]
  46cedc:	eb0d1513 	bl	7b2330 <_ZNK6glitch7collada16CColladaDatabase9getEffectEPKc>
  46cee0:	e1a0c000 	mov	ip, r0
  46cee4:	e58dc000 	str	ip, [sp]
  46cee8:	e1a01007 	mov	r1, r7
  46ceec:	e59dc07c 	ldr	ip, [sp, #124]
  46cef0:	e1a0200a 	mov	r2, sl
  46cef4:	e1a03008 	mov	r3, r8
  46cef8:	e1a00005 	mov	r0, r5
  46cefc:	e98d1210 	stmib	sp, {r4, r9, ip}
  46cf00:	ebffff73 	bl	46ccd4 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>
  46cf04:	e1a00006 	mov	r0, r6
  46cf08:	eb0d1193 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  46cf0c:	e1a00005 	mov	r0, r5
  46cf10:	e28dd050 	add	sp, sp, #80	; 0x50
  46cf14:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  46cf18:	008cb0a0 	.word	0x008cb0a0
  46cf1c:	00a1ccf4 	.word	0x00a1ccf4
  46cf20:	008cb05c 	.word	0x008cb05c
  46cf24:	008cb010 	.word	0x008cb010
