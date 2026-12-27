/* _Z18NativeContinueGameRKN7gameswf12FunctionCallE
 * NativeContinueGame(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34433
 * Address: 0x0059fbbc  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34433
 * Status: analysis listing
 */

0059fbbc <_Z18NativeContinueGameRKN7gameswf12FunctionCallE>:
  59fbbc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  59fbc0:	e59f4188 	ldr	r4, [pc, #392]	; 59fd50 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x194>
  59fbc4:	e59f3188 	ldr	r3, [pc, #392]	; 59fd54 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x198>
  59fbc8:	e08f4004 	add	r4, pc, r4
  59fbcc:	e7945003 	ldr	r5, [r4, r3]
  59fbd0:	e5950000 	ldr	r0, [r5]
  59fbd4:	ebf7c6a6 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  59fbd8:	e59f3178 	ldr	r3, [pc, #376]	; 59fd58 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x19c>
  59fbdc:	e5950000 	ldr	r0, [r5]
  59fbe0:	e7941003 	ldr	r1, [r4, r3]
  59fbe4:	e59f3170 	ldr	r3, [pc, #368]	; 59fd5c <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1a0>
  59fbe8:	e7942003 	ldr	r2, [r4, r3]
  59fbec:	ebf7e49d 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  59fbf0:	ebf95887 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  59fbf4:	e5d07014 	ldrb	r7, [r0, #20]
  59fbf8:	e3570000 	cmp	r7, #0	; 0x0
  59fbfc:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  59fc00:	ebfb04a5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59fc04:	e1a01007 	mov	r1, r7
  59fc08:	ebfb076a 	bl	4619b8 <_ZN12StoryManager8gameLoadEb>
  59fc0c:	e2505000 	subs	r5, r0, #0	; 0x0
  59fc10:	0a000024 	beq	59fca8 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0xec>
  59fc14:	e59f3144 	ldr	r3, [pc, #324]	; 59fd60 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1a4>
  59fc18:	e3a06001 	mov	r6, #1	; 0x1
  59fc1c:	e7941003 	ldr	r1, [r4, r3]
  59fc20:	e59f313c 	ldr	r3, [pc, #316]	; 59fd64 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1a8>
  59fc24:	e5c16000 	strb	r6, [r1]
  59fc28:	e7942003 	ldr	r2, [r4, r3]
  59fc2c:	e59f3134 	ldr	r3, [pc, #308]	; 59fd68 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1ac>
  59fc30:	e5c26000 	strb	r6, [r2]
  59fc34:	e7943003 	ldr	r3, [r4, r3]
  59fc38:	e5c37000 	strb	r7, [r3]
  59fc3c:	ebf7c43b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fc40:	ebfe84b7 	bl	540f24 <_ZN12SoundManager15stopLowFpsMusicEv>
  59fc44:	eb1a43f5 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  59fc48:	e59f311c 	ldr	r3, [pc, #284]	; 59fd6c <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1b0>
  59fc4c:	e30212ec 	movw	r1, #8940	; 0x22ec
  59fc50:	e7943003 	ldr	r3, [r4, r3]
  59fc54:	e5932000 	ldr	r2, [r3]
  59fc58:	eb004db8 	bl	5b3340 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x41c>
  59fc5c:	ebf7c36a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fc60:	e5903004 	ldr	r3, [r0, #4]
  59fc64:	e1a05000 	mov	r5, r0
  59fc68:	e3530000 	cmp	r3, #0	; 0x0
  59fc6c:	0a000023 	beq	59fd00 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x144>
  59fc70:	ebf7c365 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fc74:	e590300c 	ldr	r3, [r0, #12]
  59fc78:	e1a05000 	mov	r5, r0
  59fc7c:	e3530000 	cmp	r3, #0	; 0x0
  59fc80:	0a000028 	beq	59fd28 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x16c>
  59fc84:	ebf7c360 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fc88:	e3a05001 	mov	r5, #1	; 0x1
  59fc8c:	e5c050b4 	strb	r5, [r0, #180]
  59fc90:	ebf7c3e2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59fc94:	ebfedb2c 	bl	55694c <_ZN13ScriptManager11showLoadingEv>
  59fc98:	e59f30d0 	ldr	r3, [pc, #208]	; 59fd70 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1b4>
  59fc9c:	e7943003 	ldr	r3, [r4, r3]
  59fca0:	e5c35000 	strb	r5, [r3]
  59fca4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  59fca8:	ebf7c357 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fcac:	e3041007 	movw	r1, #16391	; 0x4007
  59fcb0:	e5900010 	ldr	r0, [r0, #16]
  59fcb4:	eb00812d 	bl	5c0170 <_ZN14MainMenuLayout9showAlertEi>
  59fcb8:	ebf7c3d8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59fcbc:	e59f10b0 	ldr	r1, [pc, #176]	; 59fd74 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1b8>
  59fcc0:	e1a02005 	mov	r2, r5
  59fcc4:	e08f1001 	add	r1, pc, r1
  59fcc8:	ebfeda99 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  59fccc:	e2504000 	subs	r4, r0, #0	; 0x0
  59fcd0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  59fcd4:	ebf7c3d1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59fcd8:	e3e02000 	mvn	r2, #0	; 0x0
  59fcdc:	e1a01005 	mov	r1, r5
  59fce0:	e1a03002 	mov	r3, r2
  59fce4:	ebfedca9 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  59fce8:	e1a00004 	mov	r0, r4
  59fcec:	ebfb8e66 	bl	48368c <_ZN6Script3runEv>
  59fcf0:	e1a00004 	mov	r0, r4
  59fcf4:	e1a01005 	mov	r1, r5
  59fcf8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  59fcfc:	eafb8d4c 	b	483234 <_ZN6Script6updateEi>
  59fd00:	e59f1070 	ldr	r1, [pc, #112]	; 59fd78 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1bc>
  59fd04:	e1a03006 	mov	r3, r6
  59fd08:	e3a02e41 	mov	r2, #1040	; 0x410
  59fd0c:	e3a0002c 	mov	r0, #44	; 0x2c
  59fd10:	e08f1001 	add	r1, pc, r1
  59fd14:	ebf7b164 	bl	38c2ac <_Z11CustomAllocjPKcii>
  59fd18:	e1a06000 	mov	r6, r0
  59fd1c:	eb0070de 	bl	5bc09c <_ZN16InGameTextLayoutC1Ev>
  59fd20:	e5856004 	str	r6, [r5, #4]
  59fd24:	eaffffd1 	b	59fc70 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0xb4>
  59fd28:	e59f104c 	ldr	r1, [pc, #76]	; 59fd7c <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0x1c0>
  59fd2c:	e30023fe 	movw	r2, #1022	; 0x3fe
  59fd30:	e3a03001 	mov	r3, #1	; 0x1
  59fd34:	e3a0000c 	mov	r0, #12	; 0xc
  59fd38:	e08f1001 	add	r1, pc, r1
  59fd3c:	ebf7b15a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  59fd40:	e1a06000 	mov	r6, r0
  59fd44:	eb007ee3 	bl	5bf8d8 <_ZN14UnderlayLayoutC1Ev>
  59fd48:	e585600c 	str	r6, [r5, #12]
  59fd4c:	eaffffcc 	b	59fc84 <_Z18NativeContinueGameRKN7gameswf12FunctionCallE+0xc8>
  59fd50:	008e58dc 	.word	0x008e58dc
  59fd54:	000047e0 	.word	0x000047e0
  59fd58:	000039b0 	.word	0x000039b0
  59fd5c:	000006d4 	.word	0x000006d4
  59fd60:	00003fd8 	.word	0x00003fd8
  59fd64:	000049a4 	.word	0x000049a4
  59fd68:	0000469c 	.word	0x0000469c
  59fd6c:	00001304 	.word	0x00001304
  59fd70:	00000744 	.word	0x00000744
  59fd74:	0078daf8 	.word	0x0078daf8
  59fd78:	007aff7c 	.word	0x007aff7c
  59fd7c:	007aff54 	.word	0x007aff54
