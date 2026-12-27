/* _ZN13ScriptManager8setStateENS_5StateE
 * ScriptManager::setState(ScriptManager::State)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20096
 * Address: 0x00556a1c  Size: 0x458
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 20096
 * Status: analysis listing
 */

00556a1c <_ZN13ScriptManager8setStateENS_5StateE>:
  556a1c:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  556a20:	e590300c 	ldr	r3, [r0, #12]
  556a24:	e59f4420 	ldr	r4, [pc, #1056]	; 556e4c <_ZN13ScriptManager8setStateENS_5StateE+0x430>
  556a28:	e1a06000 	mov	r6, r0
  556a2c:	e1530001 	cmp	r3, r1
  556a30:	e1a05001 	mov	r5, r1
  556a34:	e08f4004 	add	r4, pc, r4
  556a38:	08bd8df0 	popeq	{r4, r5, r6, r7, r8, sl, fp, pc}
  556a3c:	e59f840c 	ldr	r8, [pc, #1036]	; 556e50 <_ZN13ScriptManager8setStateENS_5StateE+0x434>
  556a40:	e7943008 	ldr	r3, [r4, r8]
  556a44:	e5937000 	ldr	r7, [r3]
  556a48:	e3510004 	cmp	r1, #4	; 0x4
  556a4c:	908ff101 	addls	pc, pc, r1, lsl #2
  556a50:	ea000040 	b	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556a54:	ea000003 	b	556a68 <_ZN13ScriptManager8setStateENS_5StateE+0x4c>
  556a58:	ea00004e 	b	556b98 <_ZN13ScriptManager8setStateENS_5StateE+0x17c>
  556a5c:	ea00003d 	b	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556a60:	ea00003e 	b	556b60 <_ZN13ScriptManager8setStateENS_5StateE+0x144>
  556a64:	ea00004b 	b	556b98 <_ZN13ScriptManager8setStateENS_5StateE+0x17c>
  556a68:	e3a03000 	mov	r3, #0	; 0x0
  556a6c:	e5c035a8 	strb	r3, [r0, #1448]
  556a70:	ebf8e7e5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556a74:	e5903008 	ldr	r3, [r0, #8]
  556a78:	e1a07000 	mov	r7, r0
  556a7c:	e3530000 	cmp	r3, #0	; 0x0
  556a80:	0a000003 	beq	556a94 <_ZN13ScriptManager8setStateENS_5StateE+0x78>
  556a84:	e1a00003 	mov	r0, r3
  556a88:	e5933000 	ldr	r3, [r3]
  556a8c:	e1a0e00f 	mov	lr, pc
  556a90:	e593f004 	ldr	pc, [r3, #4]
  556a94:	e3a03000 	mov	r3, #0	; 0x0
  556a98:	e5873008 	str	r3, [r7, #8]
  556a9c:	ebf8d015 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  556aa0:	ebfb2fc7 	bl	4229c4 <_ZN11CHudManager4showEv>
  556aa4:	ebf8d013 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  556aa8:	ebfb3730 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  556aac:	ebfc28fa 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556ab0:	e5903000 	ldr	r3, [r0]
  556ab4:	e3130001 	tst	r3, #1	; 0x1
  556ab8:	0a000026 	beq	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556abc:	ebfc28f6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556ac0:	e5900004 	ldr	r0, [r0, #4]
  556ac4:	eb01d8f7 	bl	5ccea8 <_ZNK7Mission12failureCountEv>
  556ac8:	e3500000 	cmp	r0, #0	; 0x0
  556acc:	da000021 	ble	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556ad0:	e59f337c 	ldr	r3, [pc, #892]	; 556e54 <_ZN13ScriptManager8setStateENS_5StateE+0x438>
  556ad4:	e7943003 	ldr	r3, [r4, r3]
  556ad8:	e5d37000 	ldrb	r7, [r3]
  556adc:	e3570000 	cmp	r7, #0	; 0x0
  556ae0:	1a00001c 	bne	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556ae4:	e59f236c 	ldr	r2, [pc, #876]	; 556e58 <_ZN13ScriptManager8setStateENS_5StateE+0x43c>
  556ae8:	e7941002 	ldr	r1, [r4, r2]
  556aec:	e59f2368 	ldr	r2, [pc, #872]	; 556e5c <_ZN13ScriptManager8setStateENS_5StateE+0x440>
  556af0:	e5911000 	ldr	r1, [r1]
  556af4:	e7942002 	ldr	r2, [r4, r2]
  556af8:	e5922000 	ldr	r2, [r2]
  556afc:	e1510002 	cmp	r1, r2
  556b00:	1a000014 	bne	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556b04:	e3a02001 	mov	r2, #1	; 0x1
  556b08:	e5c32000 	strb	r2, [r3]
  556b0c:	ebf8e7be 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556b10:	e5903004 	ldr	r3, [r0, #4]
  556b14:	e3530000 	cmp	r3, #0	; 0x0
  556b18:	0a00000e 	beq	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556b1c:	ebf8e7ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556b20:	e5900004 	ldr	r0, [r0, #4]
  556b24:	eb01a001 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  556b28:	e7943008 	ldr	r3, [r4, r8]
  556b2c:	e5930000 	ldr	r0, [r3]
  556b30:	ebf8eb7e 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  556b34:	e3500000 	cmp	r0, #0	; 0x0
  556b38:	1a0000b2 	bne	556e08 <_ZN13ScriptManager8setStateENS_5StateE+0x3ec>
  556b3c:	e59f731c 	ldr	r7, [pc, #796]	; 556e60 <_ZN13ScriptManager8setStateENS_5StateE+0x444>
  556b40:	e7943007 	ldr	r3, [r4, r7]
  556b44:	e5d38000 	ldrb	r8, [r3]
  556b48:	e3580000 	cmp	r8, #0	; 0x0
  556b4c:	0a0000a1 	beq	556dd8 <_ZN13ScriptManager8setStateENS_5StateE+0x3bc>
  556b50:	e3a02000 	mov	r2, #0	; 0x0
  556b54:	e5c32000 	strb	r2, [r3]
  556b58:	e586500c 	str	r5, [r6, #12]
  556b5c:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  556b60:	e5d03021 	ldrb	r3, [r0, #33]
  556b64:	e3530000 	cmp	r3, #0	; 0x0
  556b68:	1a00008c 	bne	556da0 <_ZN13ScriptManager8setStateENS_5StateE+0x384>
  556b6c:	ebf8e8fc 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556b70:	ebfbeafb 	bl	451764 <_ZN18WantedLevelManager6unlockEv>
  556b74:	ebf8e8fa 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556b78:	ebfbeac1 	bl	451684 <_ZN18WantedLevelManager18restoreWantedLevelEv>
  556b7c:	e59f32d4 	ldr	r3, [pc, #724]	; 556e58 <_ZN13ScriptManager8setStateENS_5StateE+0x43c>
  556b80:	e3a02000 	mov	r2, #0	; 0x0
  556b84:	e7943003 	ldr	r3, [r4, r3]
  556b88:	e5933000 	ldr	r3, [r3]
  556b8c:	e5c32b9d 	strb	r2, [r3, #2973]
  556b90:	e586500c 	str	r5, [r6, #12]
  556b94:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  556b98:	e59f32c4 	ldr	r3, [pc, #708]	; 556e64 <_ZN13ScriptManager8setStateENS_5StateE+0x448>
  556b9c:	e7943003 	ldr	r3, [r4, r3]
  556ba0:	e5932000 	ldr	r2, [r3]
  556ba4:	e3520001 	cmp	r2, #1	; 0x1
  556ba8:	03a02002 	moveq	r2, #2	; 0x2
  556bac:	13a02000 	movne	r2, #0	; 0x0
  556bb0:	e5832000 	str	r2, [r3]
  556bb4:	e3a03000 	mov	r3, #0	; 0x0
  556bb8:	e5c03018 	strb	r3, [r0, #24]
  556bbc:	ebf8cfcd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  556bc0:	ebfb3084 	bl	422dd8 <_ZN11CHudManager4hideEv>
  556bc4:	ebf8e790 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556bc8:	e1a08000 	mov	r8, r0
  556bcc:	e5900004 	ldr	r0, [r0, #4]
  556bd0:	eb01a0d2 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  556bd4:	e5983008 	ldr	r3, [r8, #8]
  556bd8:	e3530000 	cmp	r3, #0	; 0x0
  556bdc:	0a000073 	beq	556db0 <_ZN13ScriptManager8setStateENS_5StateE+0x394>
  556be0:	e59f2280 	ldr	r2, [pc, #640]	; 556e68 <_ZN13ScriptManager8setStateENS_5StateE+0x44c>
  556be4:	e3a03001 	mov	r3, #1	; 0x1
  556be8:	e59f8268 	ldr	r8, [pc, #616]	; 556e58 <_ZN13ScriptManager8setStateENS_5StateE+0x43c>
  556bec:	e1a01003 	mov	r1, r3
  556bf0:	e1a00007 	mov	r0, r7
  556bf4:	e7942002 	ldr	r2, [r4, r2]
  556bf8:	e5c23000 	strb	r3, [r2]
  556bfc:	ebf908d5 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  556c00:	e7947008 	ldr	r7, [r4, r8]
  556c04:	e5970000 	ldr	r0, [r7]
  556c08:	ebfd63be 	bl	4afb08 <_ZN6Player12delockTargetEv>
  556c0c:	e5970000 	ldr	r0, [r7]
  556c10:	eb0060be 	bl	56ef10 <_ZN9Character8goToIdleEv>
  556c14:	e5973000 	ldr	r3, [r7]
  556c18:	e3a02000 	mov	r2, #0	; 0x0
  556c1c:	e3a0103d 	mov	r1, #61	; 0x3d
  556c20:	e1a00003 	mov	r0, r3
  556c24:	e5933000 	ldr	r3, [r3]
  556c28:	e1a0e00f 	mov	lr, pc
  556c2c:	e593f028 	ldr	pc, [r3, #40]
  556c30:	e5973000 	ldr	r3, [r7]
  556c34:	e1a00003 	mov	r0, r3
  556c38:	e5933000 	ldr	r3, [r3]
  556c3c:	e1a0e00f 	mov	lr, pc
  556c40:	e593f158 	ldr	pc, [r3, #344]
  556c44:	ebf8cfab 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  556c48:	ebfb36cc 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  556c4c:	ebfeaa54 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  556c50:	e3a01000 	mov	r1, #0	; 0x0
  556c54:	ebfead97 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  556c58:	ebf8e8c1 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556c5c:	ebfbea35 	bl	451538 <_ZN18WantedLevelManager16storeWantedLevelEv>
  556c60:	ebf8e8bf 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556c64:	ebfbea55 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  556c68:	ebf8e8bd 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556c6c:	e3a01000 	mov	r1, #0	; 0x0
  556c70:	ebfbeab6 	bl	451750 <_ZN18WantedLevelManager4lockEi>
  556c74:	e3a00004 	mov	r0, #4	; 0x4
  556c78:	ebf974d8 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556c7c:	e3a00005 	mov	r0, #5	; 0x5
  556c80:	ebf974d6 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556c84:	e3a00006 	mov	r0, #6	; 0x6
  556c88:	ebf974d4 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556c8c:	e3a00007 	mov	r0, #7	; 0x7
  556c90:	ebf974d2 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556c94:	e3a0000a 	mov	r0, #10	; 0xa
  556c98:	ebf974d0 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556c9c:	e3a0000d 	mov	r0, #13	; 0xd
  556ca0:	ebf974ce 	bl	3b3fe0 <_ZN9GS3DStuff12forceDespawnEi>
  556ca4:	e59f31c0 	ldr	r3, [pc, #448]	; 556e6c <_ZN13ScriptManager8setStateENS_5StateE+0x450>
  556ca8:	e3a01000 	mov	r1, #0	; 0x0
  556cac:	e7940003 	ldr	r0, [r4, r3]
  556cb0:	eb021c0a 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  556cb4:	e2507000 	subs	r7, r0, #0	; 0x0
  556cb8:	0a000011 	beq	556d04 <_ZN13ScriptManager8setStateENS_5StateE+0x2e8>
  556cbc:	e3a0a002 	mov	sl, #2	; 0x2
  556cc0:	e3a0b000 	mov	fp, #0	; 0x0
  556cc4:	ea000002 	b	556cd4 <_ZN13ScriptManager8setStateENS_5StateE+0x2b8>
  556cc8:	e5977014 	ldr	r7, [r7, #20]
  556ccc:	e3570000 	cmp	r7, #0	; 0x0
  556cd0:	0a00000b 	beq	556d04 <_ZN13ScriptManager8setStateENS_5StateE+0x2e8>
  556cd4:	e597304c 	ldr	r3, [r7, #76]
  556cd8:	e1c301d8 	ldrd	r0, [r3, #24]
  556cdc:	e000200a 	and	r2, r0, sl
  556ce0:	e001300b 	and	r3, r1, fp
  556ce4:	e1921003 	orrs	r1, r2, r3
  556ce8:	0afffff6 	beq	556cc8 <_ZN13ScriptManager8setStateENS_5StateE+0x2ac>
  556cec:	e1a00007 	mov	r0, r7
  556cf0:	e3a01000 	mov	r1, #0	; 0x0
  556cf4:	eb007b09 	bl	575920 <_ZN9Character16stopAllParticlesEb>
  556cf8:	e5977014 	ldr	r7, [r7, #20]
  556cfc:	e3570000 	cmp	r7, #0	; 0x0
  556d00:	1afffff3 	bne	556cd4 <_ZN13ScriptManager8setStateENS_5StateE+0x2b8>
  556d04:	e7943008 	ldr	r3, [r4, r8]
  556d08:	e3a01000 	mov	r1, #0	; 0x0
  556d0c:	e5930000 	ldr	r0, [r3]
  556d10:	eb007b02 	bl	575920 <_ZN9Character16stopAllParticlesEb>
  556d14:	e1a00006 	mov	r0, r6
  556d18:	e3a01000 	mov	r1, #0	; 0x0
  556d1c:	eb00069e 	bl	55879c <_ZNK13ScriptManager21enableCinematicCombatEb>
  556d20:	ebf8e739 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556d24:	e5903004 	ldr	r3, [r0, #4]
  556d28:	e3530000 	cmp	r3, #0	; 0x0
  556d2c:	0a000005 	beq	556d48 <_ZN13ScriptManager8setStateENS_5StateE+0x32c>
  556d30:	ebf8e735 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556d34:	e5900004 	ldr	r0, [r0, #4]
  556d38:	eb019f7c 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  556d3c:	ebf8e732 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556d40:	e5900004 	ldr	r0, [r0, #4]
  556d44:	eb01a075 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  556d48:	e7943008 	ldr	r3, [r4, r8]
  556d4c:	e5933000 	ldr	r3, [r3]
  556d50:	e5934b8c 	ldr	r4, [r3, #2956]
  556d54:	e3540000 	cmp	r4, #0	; 0x0
  556d58:	0affff7e 	beq	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556d5c:	e5943000 	ldr	r3, [r4]
  556d60:	e1a00004 	mov	r0, r4
  556d64:	e1a0e00f 	mov	lr, pc
  556d68:	e593f068 	ldr	pc, [r3, #104]
  556d6c:	e3500000 	cmp	r0, #0	; 0x0
  556d70:	0affff78 	beq	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556d74:	e59437d0 	ldr	r3, [r4, #2000]
  556d78:	e3530000 	cmp	r3, #0	; 0x0
  556d7c:	daffff75 	ble	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556d80:	e59437dc 	ldr	r3, [r4, #2012]
  556d84:	e5933000 	ldr	r3, [r3]
  556d88:	e3530000 	cmp	r3, #0	; 0x0
  556d8c:	0affff71 	beq	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556d90:	ebfc2841 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556d94:	e5900004 	ldr	r0, [r0, #4]
  556d98:	eb01d83e 	bl	5cce98 <_ZNK7Mission8getStateEv>
  556d9c:	eaffff6d 	b	556b58 <_ZN13ScriptManager8setStateENS_5StateE+0x13c>
  556da0:	ebfffec2 	bl	5568b0 <_ZN13ScriptManager22resumeBlockingCommandsEv>
  556da4:	e3a03000 	mov	r3, #0	; 0x0
  556da8:	e5c63021 	strb	r3, [r6, #33]
  556dac:	eaffff6e 	b	556b6c <_ZN13ScriptManager8setStateENS_5StateE+0x150>
  556db0:	e59f10b8 	ldr	r1, [pc, #184]	; 556e70 <_ZN13ScriptManager8setStateENS_5StateE+0x454>
  556db4:	e3a02ffb 	mov	r2, #1004	; 0x3ec
  556db8:	e3a03001 	mov	r3, #1	; 0x1
  556dbc:	e3a0000c 	mov	r0, #12	; 0xc
  556dc0:	e08f1001 	add	r1, pc, r1
  556dc4:	ebf8d538 	bl	38c2ac <_Z11CustomAllocjPKcii>
  556dc8:	e1a0a000 	mov	sl, r0
  556dcc:	eb01a130 	bl	5bf294 <_ZN15CinematicLayoutC1Ev>
  556dd0:	e588a008 	str	sl, [r8, #8]
  556dd4:	eaffff81 	b	556be0 <_ZN13ScriptManager8setStateENS_5StateE+0x1c4>
  556dd8:	ebf87957 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  556ddc:	ebf87986 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  556de0:	e250a000 	subs	sl, r0, #0	; 0x0
  556de4:	0a000010 	beq	556e2c <_ZN13ScriptManager8setStateENS_5StateE+0x410>
  556de8:	ebf8e707 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556dec:	e1a03008 	mov	r3, r8
  556df0:	e3031120 	movw	r1, #12576	; 0x3120
  556df4:	e3032263 	movw	r2, #12899	; 0x3263
  556df8:	e5900004 	ldr	r0, [r0, #4]
  556dfc:	eb019d27 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  556e00:	e7943007 	ldr	r3, [r4, r7]
  556e04:	eaffff51 	b	556b50 <_ZN13ScriptManager8setStateENS_5StateE+0x134>
  556e08:	ebf8e6ff 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556e0c:	e1a03007 	mov	r3, r7
  556e10:	e59f7048 	ldr	r7, [pc, #72]	; 556e60 <_ZN13ScriptManager8setStateENS_5StateE+0x444>
  556e14:	e3031120 	movw	r1, #12576	; 0x3120
  556e18:	e303227f 	movw	r2, #12927	; 0x327f
  556e1c:	e5900004 	ldr	r0, [r0, #4]
  556e20:	eb019d1e 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  556e24:	e7943007 	ldr	r3, [r4, r7]
  556e28:	eaffff48 	b	556b50 <_ZN13ScriptManager8setStateENS_5StateE+0x134>
  556e2c:	ebf8e6f6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556e30:	e1a0300a 	mov	r3, sl
  556e34:	e3031120 	movw	r1, #12576	; 0x3120
  556e38:	e3032121 	movw	r2, #12577	; 0x3121
  556e3c:	e5900004 	ldr	r0, [r0, #4]
  556e40:	eb019d16 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  556e44:	e7943007 	ldr	r3, [r4, r7]
  556e48:	eaffff40 	b	556b50 <_ZN13ScriptManager8setStateENS_5StateE+0x134>
  556e4c:	0092ea70 	.word	0x0092ea70
  556e50:	000047e0 	.word	0x000047e0
  556e54:	00003dfc 	.word	0x00003dfc
  556e58:	00003748 	.word	0x00003748
  556e5c:	0000460c 	.word	0x0000460c
  556e60:	00000d60 	.word	0x00000d60
  556e64:	00002d64 	.word	0x00002d64
  556e68:	000049a4 	.word	0x000049a4
  556e6c:	00003600 	.word	0x00003600
  556e70:	007d6580 	.word	0x007d6580
