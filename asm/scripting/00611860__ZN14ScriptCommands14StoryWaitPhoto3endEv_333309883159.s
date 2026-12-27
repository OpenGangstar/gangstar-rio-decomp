/* _ZN14ScriptCommands14StoryWaitPhoto3endEv
 * ScriptCommands::StoryWaitPhoto::end()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35270
 * Address: 0x00611860  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35270
 * Status: analysis listing
 */

00611860 <_ZN14ScriptCommands14StoryWaitPhoto3endEv>:
  611860:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  611864:	e2801010 	add	r1, r0, #16	; 0x10
  611868:	e24dd00c 	sub	sp, sp, #12	; 0xc
  61186c:	e5900004 	ldr	r0, [r0, #4]
  611870:	ebf9c481 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  611874:	e3e01000 	mvn	r1, #0	; 0x0
  611878:	e1a04000 	mov	r4, r0
  61187c:	ebf6e75f 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  611880:	e1a00004 	mov	r0, r4
  611884:	e3a01000 	mov	r1, #0	; 0x0
  611888:	e3a02001 	mov	r2, #1	; 0x1
  61188c:	ebf83b1d 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  611890:	ebf5fc5d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611894:	e1a06000 	mov	r6, r0
  611898:	e5b670fc 	ldr	r7, [r6, #252]!
  61189c:	e1570006 	cmp	r7, r6
  6118a0:	0a000006 	beq	6118c0 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x60>
  6118a4:	e5973008 	ldr	r3, [r7, #8]
  6118a8:	e5975000 	ldr	r5, [r7]
  6118ac:	e1540003 	cmp	r4, r3
  6118b0:	0a000025 	beq	61194c <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0xec>
  6118b4:	e1560005 	cmp	r6, r5
  6118b8:	e1a07005 	mov	r7, r5
  6118bc:	1afffff8 	bne	6118a4 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x44>
  6118c0:	ebf5fc51 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6118c4:	e5903004 	ldr	r3, [r0, #4]
  6118c8:	e3530000 	cmp	r3, #0	; 0x0
  6118cc:	0a000003 	beq	6118e0 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x80>
  6118d0:	ebf5fc4d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6118d4:	e3e01000 	mvn	r1, #0	; 0x0
  6118d8:	e5900004 	ldr	r0, [r0, #4]
  6118dc:	ebfeaefb 	bl	5bd4d0 <_ZN16InGameTextLayout10setWarningEi>
  6118e0:	e59f307c 	ldr	r3, [pc, #124]	; 611964 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x104>
  6118e4:	e79f4003 	ldr	r4, [pc, r3]
  6118e8:	e5943000 	ldr	r3, [r4]
  6118ec:	e1a00003 	mov	r0, r3
  6118f0:	e5933000 	ldr	r3, [r3]
  6118f4:	e1a0e00f 	mov	lr, pc
  6118f8:	e593f184 	ldr	pc, [r3, #388]
  6118fc:	e3500000 	cmp	r0, #0	; 0x0
  611900:	0a00000f 	beq	611944 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0xe4>
  611904:	e59f005c 	ldr	r0, [pc, #92]	; 611968 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x108>
  611908:	e3073af4 	movw	r3, #31476	; 0x7af4
  61190c:	e3403001 	movt	r3, #1	; 0x1
  611910:	e3a01001 	mov	r1, #1	; 0x1
  611914:	e79f0000 	ldr	r0, [pc, r0]
  611918:	e3a02000 	mov	r2, #0	; 0x0
  61191c:	e5900000 	ldr	r0, [r0]
  611920:	e7900003 	ldr	r0, [r0, r3]
  611924:	ebf8b26e 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  611928:	ebfbbf1d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  61192c:	e3a0c000 	mov	ip, #0	; 0x0
  611930:	e5942000 	ldr	r2, [r4]
  611934:	e3a03000 	mov	r3, #0	; 0x0
  611938:	e1a0100c 	mov	r1, ip
  61193c:	e58dc000 	str	ip, [sp]
  611940:	ebfbc25e 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  611944:	e28dd00c 	add	sp, sp, #12	; 0xc
  611948:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61194c:	e1a00007 	mov	r0, r7
  611950:	eb18a6b8 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  611954:	e1a00007 	mov	r0, r7
  611958:	e3a01000 	mov	r1, #0	; 0x0
  61195c:	ebf5ea87 	bl	38c380 <_Z10CustomFreePvi>
  611960:	eaffffd3 	b	6118b4 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x54>
  611964:	00877308 	.word	0x00877308
  611968:	00878370 	.word	0x00878370
