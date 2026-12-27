/* _ZN13ScriptManager13reinitScriptsEv
 * ScriptManager::reinitScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 217
 * Address: 0x005538b8  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 217
 * Status: analysis listing
 */

005538b8 <_ZN13ScriptManager13reinitScriptsEv>:
  5538b8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5538bc:	e1a04000 	mov	r4, r0
  5538c0:	e3e01000 	mvn	r1, #0	; 0x0
  5538c4:	e59f5104 	ldr	r5, [pc, #260]	; 5539d0 <_ZN13ScriptManager13reinitScriptsEv+0x118>
  5538c8:	eb000e4a 	bl	5571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>
  5538cc:	e5943470 	ldr	r3, [r4, #1136]
  5538d0:	e08f5005 	add	r5, pc, r5
  5538d4:	e3530000 	cmp	r3, #0	; 0x0
  5538d8:	da00000e 	ble	553918 <_ZN13ScriptManager13reinitScriptsEv+0x60>
  5538dc:	e3a06000 	mov	r6, #0	; 0x0
  5538e0:	e1a09006 	mov	r9, r6
  5538e4:	e5948458 	ldr	r8, [r4, #1112]
  5538e8:	e1a0a106 	lsl	sl, r6, #2
  5538ec:	e7987106 	ldr	r7, [r8, r6, lsl #2]
  5538f0:	e2866001 	add	r6, r6, #1	; 0x1
  5538f4:	e2570000 	subs	r0, r7, #0	; 0x0
  5538f8:	0a000002 	beq	553908 <_ZN13ScriptManager13reinitScriptsEv+0x50>
  5538fc:	ebfcbc45 	bl	482a18 <_ZN6ScriptD1Ev>
  553900:	e1a00007 	mov	r0, r7
  553904:	ebf8e356 	bl	38c664 <_ZdlPv>
  553908:	e788900a 	str	r9, [r8, sl]
  55390c:	e5943470 	ldr	r3, [r4, #1136]
  553910:	e1530006 	cmp	r3, r6
  553914:	cafffff2 	bgt	5538e4 <_ZN13ScriptManager13reinitScriptsEv+0x2c>
  553918:	e5940458 	ldr	r0, [r4, #1112]
  55391c:	e3500000 	cmp	r0, #0	; 0x0
  553920:	0a000000 	beq	553928 <_ZN13ScriptManager13reinitScriptsEv+0x70>
  553924:	ebf8e350 	bl	38c66c <_ZdaPv>
  553928:	e59f10a4 	ldr	r1, [pc, #164]	; 5539d4 <_ZN13ScriptManager13reinitScriptsEv+0x11c>
  55392c:	e3a03000 	mov	r3, #0	; 0x0
  553930:	e1a02003 	mov	r2, r3
  553934:	e5843458 	str	r3, [r4, #1112]
  553938:	e5843464 	str	r3, [r4, #1124]
  55393c:	e08f1001 	add	r1, pc, r1
  553940:	e5843470 	str	r3, [r4, #1136]
  553944:	e1a00004 	mov	r0, r4
  553948:	eb00002a 	bl	5539f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  55394c:	e1a00004 	mov	r0, r4
  553950:	eb00058c 	bl	554f88 <_ZN13ScriptManager18unlockStoryScriptsEv>
  553954:	e59f307c 	ldr	r3, [pc, #124]	; 5539d8 <_ZN13ScriptManager13reinitScriptsEv+0x120>
  553958:	e7957003 	ldr	r7, [r5, r3]
  55395c:	e5973000 	ldr	r3, [r7]
  553960:	e3130001 	tst	r3, #1	; 0x1
  553964:	0a000008 	beq	55398c <_ZN13ScriptManager13reinitScriptsEv+0xd4>
  553968:	e59f606c 	ldr	r6, [pc, #108]	; 5539dc <_ZN13ScriptManager13reinitScriptsEv+0x124>
  55396c:	e7950006 	ldr	r0, [r5, r6]
  553970:	ebfcba9d 	bl	4823ec <_ZN22RandomEncounterManager16despawnEncounterEv>
  553974:	e59f3064 	ldr	r3, [pc, #100]	; 5539e0 <_ZN13ScriptManager13reinitScriptsEv+0x128>
  553978:	e7950003 	ldr	r0, [r5, r3]
  55397c:	eb022d7e 	bl	5def7c <_ZN17GameObjectManager21RemoveAllInteractionsEv>
  553980:	e3a03000 	mov	r3, #0	; 0x0
  553984:	e5c43828 	strb	r3, [r4, #2088]
  553988:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  55398c:	e1a00007 	mov	r0, r7
  553990:	ebf87548 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  553994:	e3500000 	cmp	r0, #0	; 0x0
  553998:	0afffff2 	beq	553968 <_ZN13ScriptManager13reinitScriptsEv+0xb0>
  55399c:	e59f6038 	ldr	r6, [pc, #56]	; 5539dc <_ZN13ScriptManager13reinitScriptsEv+0x124>
  5539a0:	e7958006 	ldr	r8, [r5, r6]
  5539a4:	e1a00008 	mov	r0, r8
  5539a8:	ebfcb746 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  5539ac:	e1a00007 	mov	r0, r7
  5539b0:	ebf875ee 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5539b4:	e59f3028 	ldr	r3, [pc, #40]	; 5539e4 <_ZN13ScriptManager13reinitScriptsEv+0x12c>
  5539b8:	e1a00008 	mov	r0, r8
  5539bc:	e7951003 	ldr	r1, [r5, r3]
  5539c0:	e59f3020 	ldr	r3, [pc, #32]	; 5539e8 <_ZN13ScriptManager13reinitScriptsEv+0x130>
  5539c4:	e7952003 	ldr	r2, [r5, r3]
  5539c8:	ebf87414 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5539cc:	eaffffe6 	b	55396c <_ZN13ScriptManager13reinitScriptsEv+0xb4>
  5539d0:	00931bd4 	.word	0x00931bd4
  5539d4:	007f82a4 	.word	0x007f82a4
  5539d8:	000016dc 	.word	0x000016dc
  5539dc:	00003804 	.word	0x00003804
  5539e0:	00003600 	.word	0x00003600
  5539e4:	0000265c 	.word	0x0000265c
  5539e8:	00001838 	.word	0x00001838
