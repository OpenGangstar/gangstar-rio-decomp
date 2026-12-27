/* _ZN6GSMain8MainMenuC2Ev
 * GSMain::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3955
 * Address: 0x003c6a5c  Size: 0x388
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3955
 * Status: analysis listing
 */

003c6a5c <_ZN6GSMain8MainMenuC2Ev>:
  3c6a5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c6a60:	e59f434c 	ldr	r4, [pc, #844]	; 3c6db4 <_ZN6GSMain8MainMenuC2Ev+0x358>
  3c6a64:	e59f834c 	ldr	r8, [pc, #844]	; 3c6db8 <_ZN6GSMain8MainMenuC2Ev+0x35c>
  3c6a68:	e24dde49 	sub	sp, sp, #1168	; 0x490
  3c6a6c:	e08f4004 	add	r4, pc, r4
  3c6a70:	e59f3344 	ldr	r3, [pc, #836]	; 3c6dbc <_ZN6GSMain8MainMenuC2Ev+0x360>
  3c6a74:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c6a78:	e3a06000 	mov	r6, #0	; 0x0
  3c6a7c:	e7942008 	ldr	r2, [r4, r8]
  3c6a80:	e1a05000 	mov	r5, r0
  3c6a84:	e7943003 	ldr	r3, [r4, r3]
  3c6a88:	e59f9330 	ldr	r9, [pc, #816]	; 3c6dc0 <_ZN6GSMain8MainMenuC2Ev+0x364>
  3c6a8c:	e5922000 	ldr	r2, [r2]
  3c6a90:	e2833008 	add	r3, r3, #8	; 0x8
  3c6a94:	e8800048 	stm	r0, {r3, r6}
  3c6a98:	e5806008 	str	r6, [r0, #8]
  3c6a9c:	e580600c 	str	r6, [r0, #12]
  3c6aa0:	e5806010 	str	r6, [r0, #16]
  3c6aa4:	e5806014 	str	r6, [r0, #20]
  3c6aa8:	e5806018 	str	r6, [r0, #24]
  3c6aac:	e58d2494 	str	r2, [sp, #1172]
  3c6ab0:	ebff289e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6ab4:	eb05e918 	bl	540f1c <_ZN12SoundManager17resumeLowFpsMusicEv>
  3c6ab8:	e59f3304 	ldr	r3, [pc, #772]	; 3c6dc4 <_ZN6GSMain8MainMenuC2Ev+0x368>
  3c6abc:	e7943003 	ldr	r3, [r4, r3]
  3c6ac0:	e5930000 	ldr	r0, [r3]
  3c6ac4:	eb05a2b3 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c6ac8:	e7947009 	ldr	r7, [r4, r9]
  3c6acc:	e1a01006 	mov	r1, r6
  3c6ad0:	e5970000 	ldr	r0, [r7]
  3c6ad4:	ebff491f 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c6ad8:	e5970000 	ldr	r0, [r7]
  3c6adc:	e3a01001 	mov	r1, #1	; 0x1
  3c6ae0:	ebff491c 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c6ae4:	ebff284d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c6ae8:	e3e02000 	mvn	r2, #0	; 0x0
  3c6aec:	e1a03002 	mov	r3, r2
  3c6af0:	e1a01006 	mov	r1, r6
  3c6af4:	eb064125 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c6af8:	ebff2848 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c6afc:	e59f12c4 	ldr	r1, [pc, #708]	; 3c6dc8 <_ZN6GSMain8MainMenuC2Ev+0x36c>
  3c6b00:	e1a02006 	mov	r2, r6
  3c6b04:	e08f1001 	add	r1, pc, r1
  3c6b08:	eb063f09 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c6b0c:	e2507000 	subs	r7, r0, #0	; 0x0
  3c6b10:	0a000003 	beq	3c6b24 <_ZN6GSMain8MainMenuC2Ev+0xc8>
  3c6b14:	eb02f2dc 	bl	48368c <_ZN6Script3runEv>
  3c6b18:	e1a00007 	mov	r0, r7
  3c6b1c:	e1a01006 	mov	r1, r6
  3c6b20:	eb02f1c3 	bl	483234 <_ZN6Script6updateEi>
  3c6b24:	e59f32a0 	ldr	r3, [pc, #672]	; 3c6dcc <_ZN6GSMain8MainMenuC2Ev+0x370>
  3c6b28:	e3a07001 	mov	r7, #1	; 0x1
  3c6b2c:	e59f629c 	ldr	r6, [pc, #668]	; 3c6dd0 <_ZN6GSMain8MainMenuC2Ev+0x374>
  3c6b30:	e28dad12 	add	sl, sp, #1152	; 0x480
  3c6b34:	e28aa004 	add	sl, sl, #4	; 0x4
  3c6b38:	e7943003 	ldr	r3, [r4, r3]
  3c6b3c:	e5c37000 	strb	r7, [r3]
  3c6b40:	ebff0fec 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6b44:	eb0170a3 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c6b48:	ebff0fea 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6b4c:	eb0170c3 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c6b50:	e59f327c 	ldr	r3, [pc, #636]	; 3c6dd4 <_ZN6GSMain8MainMenuC2Ev+0x378>
  3c6b54:	e7943003 	ldr	r3, [r4, r3]
  3c6b58:	e5c37000 	strb	r7, [r3]
  3c6b5c:	eb04ea90 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c6b60:	eeb77a00 	fconsts	s14, #112
  3c6b64:	e3a03000 	mov	r3, #0	; 0x0
  3c6b68:	eddf7a8e 	flds	s15, [pc, #568]
  3c6b6c:	eddf6a8e 	flds	s13, [pc, #568]
  3c6b70:	e5c03037 	strb	r3, [r0, #55]
  3c6b74:	edcd7a0d 	fsts	s15, [sp, #52]
  3c6b78:	edcd7a14 	fsts	s15, [sp, #80]
  3c6b7c:	edcd7a0f 	fsts	s15, [sp, #60]
  3c6b80:	edcd7a11 	fsts	s15, [sp, #68]
  3c6b84:	edcd7a0c 	fsts	s15, [sp, #48]
  3c6b88:	ed8d7a0e 	fsts	s14, [sp, #56]
  3c6b8c:	ed8d7a10 	fsts	s14, [sp, #64]
  3c6b90:	edcd6a12 	fsts	s13, [sp, #72]
  3c6b94:	eddf6a85 	flds	s13, [pc, #532]
  3c6b98:	edcd6a13 	fsts	s13, [sp, #76]
  3c6b9c:	ebff2863 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6ba0:	e28d1048 	add	r1, sp, #72	; 0x48
  3c6ba4:	e28d3038 	add	r3, sp, #56	; 0x38
  3c6ba8:	e2433008 	sub	r3, r3, #8	; 0x8
  3c6bac:	e241200c 	sub	r2, r1, #12	; 0xc
  3c6bb0:	eb05ec22 	bl	541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  3c6bb4:	e1a0000a 	mov	r0, sl
  3c6bb8:	eb05f3ba 	bl	543aa8 <_Z21GenerateVersionNumberPc>
  3c6bbc:	e7940006 	ldr	r0, [r4, r6]
  3c6bc0:	e1d030d0 	ldrsb	r3, [r0]
  3c6bc4:	e3530000 	cmp	r3, #0	; 0x0
  3c6bc8:	0a000003 	beq	3c6bdc <_ZN6GSMain8MainMenuC2Ev+0x180>
  3c6bcc:	e1a0100a 	mov	r1, sl
  3c6bd0:	ebfea798 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c6bd4:	e3500000 	cmp	r0, #0	; 0x0
  3c6bd8:	ba000012 	blt	3c6c28 <_ZN6GSMain8MainMenuC2Ev+0x1cc>
  3c6bdc:	e28d6058 	add	r6, sp, #88	; 0x58
  3c6be0:	e2466004 	sub	r6, r6, #4	; 0x4
  3c6be4:	e1a00006 	mov	r0, r6
  3c6be8:	eb023b8c 	bl	455a20 <_ZN11PreferencesC1Ev>
  3c6bec:	eb0241b5 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  3c6bf0:	e1a01000 	mov	r1, r0
  3c6bf4:	e1a00006 	mov	r0, r6
  3c6bf8:	eb023bb6 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  3c6bfc:	e1a00006 	mov	r0, r6
  3c6c00:	eb023ba0 	bl	455a88 <_ZN11PreferencesD1Ev>
  3c6c04:	e7943008 	ldr	r3, [r4, r8]
  3c6c08:	e59d2494 	ldr	r2, [sp, #1172]
  3c6c0c:	e1a00005 	mov	r0, r5
  3c6c10:	e5933000 	ldr	r3, [r3]
  3c6c14:	e1520003 	cmp	r2, r3
  3c6c18:	1a000061 	bne	3c6da4 <_ZN6GSMain8MainMenuC2Ev+0x348>
  3c6c1c:	e28dd09c 	add	sp, sp, #156	; 0x9c
  3c6c20:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3c6c24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c6c28:	eb00bc79 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c6c2c:	e5d03014 	ldrb	r3, [r0, #20]
  3c6c30:	e3530000 	cmp	r3, #0	; 0x0
  3c6c34:	1affffe8 	bne	3c6bdc <_ZN6GSMain8MainMenuC2Ev+0x180>
  3c6c38:	e7942009 	ldr	r2, [r4, r9]
  3c6c3c:	e3073b20 	movw	r3, #31520	; 0x7b20
  3c6c40:	e3403001 	movt	r3, #1	; 0x1
  3c6c44:	e5922000 	ldr	r2, [r2]
  3c6c48:	e7d2b003 	ldrb	fp, [r2, r3]
  3c6c4c:	e35b0000 	cmp	fp, #0	; 0x0
  3c6c50:	1affffe1 	bne	3c6bdc <_ZN6GSMain8MainMenuC2Ev+0x180>
  3c6c54:	e28d9068 	add	r9, sp, #104	; 0x68
  3c6c58:	e59f1178 	ldr	r1, [pc, #376]	; 3c6dd8 <_ZN6GSMain8MainMenuC2Ev+0x37c>
  3c6c5c:	e2493004 	sub	r3, r9, #4	; 0x4
  3c6c60:	e1a02007 	mov	r2, r7
  3c6c64:	e28d7028 	add	r7, sp, #40	; 0x28
  3c6c68:	e1a00003 	mov	r0, r3
  3c6c6c:	e08f1001 	add	r1, pc, r1
  3c6c70:	e2477008 	sub	r7, r7, #8	; 0x8
  3c6c74:	e58d3008 	str	r3, [sp, #8]
  3c6c78:	eb05bd6e 	bl	536238 <_ZN9ResStreamC1EPKci>
  3c6c7c:	e59d1008 	ldr	r1, [sp, #8]
  3c6c80:	e1a0200b 	mov	r2, fp
  3c6c84:	e1a00007 	mov	r0, r7
  3c6c88:	eb05b977 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3c6c8c:	e1a00007 	mov	r0, r7
  3c6c90:	eb05b9d4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c6c94:	e3500000 	cmp	r0, #0	; 0x0
  3c6c98:	da00002e 	ble	3c6d58 <_ZN6GSMain8MainMenuC2Ev+0x2fc>
  3c6c9c:	e28d3068 	add	r3, sp, #104	; 0x68
  3c6ca0:	e58da018 	str	sl, [sp, #24]
  3c6ca4:	e243300c 	sub	r3, r3, #12	; 0xc
  3c6ca8:	e58d300c 	str	r3, [sp, #12]
  3c6cac:	e2853010 	add	r3, r5, #16	; 0x10
  3c6cb0:	e58d3010 	str	r3, [sp, #16]
  3c6cb4:	e59f3120 	ldr	r3, [pc, #288]	; 3c6ddc <_ZN6GSMain8MainMenuC2Ev+0x380>
  3c6cb8:	e2499008 	sub	r9, r9, #8	; 0x8
  3c6cbc:	e58d801c 	str	r8, [sp, #28]
  3c6cc0:	e1a0a000 	mov	sl, r0
  3c6cc4:	e58d5014 	str	r5, [sp, #20]
  3c6cc8:	e7943003 	ldr	r3, [r4, r3]
  3c6ccc:	e58d3004 	str	r3, [sp, #4]
  3c6cd0:	e283300c 	add	r3, r3, #12	; 0xc
  3c6cd4:	e1a08003 	mov	r8, r3
  3c6cd8:	ea000006 	b	3c6cf8 <_ZN6GSMain8MainMenuC2Ev+0x29c>
  3c6cdc:	e59d3004 	ldr	r3, [sp, #4]
  3c6ce0:	e245500c 	sub	r5, r5, #12	; 0xc
  3c6ce4:	e1550003 	cmp	r5, r3
  3c6ce8:	1a000024 	bne	3c6d80 <_ZN6GSMain8MainMenuC2Ev+0x324>
  3c6cec:	e28bb001 	add	fp, fp, #1	; 0x1
  3c6cf0:	e15b000a 	cmp	fp, sl
  3c6cf4:	0a000014 	beq	3c6d4c <_ZN6GSMain8MainMenuC2Ev+0x2f0>
  3c6cf8:	e3a01004 	mov	r1, #4	; 0x4
  3c6cfc:	e1a00007 	mov	r0, r7
  3c6d00:	e58d8060 	str	r8, [sp, #96]
  3c6d04:	eb05b98c 	bl	53533c <_ZN10DataStream4SkipEi>
  3c6d08:	e1a00007 	mov	r0, r7
  3c6d0c:	eb05b9b5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c6d10:	e1a01009 	mov	r1, r9
  3c6d14:	e58d005c 	str	r0, [sp, #92]
  3c6d18:	e1a00007 	mov	r0, r7
  3c6d1c:	eb05ba4c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c6d20:	e59d5060 	ldr	r5, [sp, #96]
  3c6d24:	e7940006 	ldr	r0, [r4, r6]
  3c6d28:	e1a01005 	mov	r1, r5
  3c6d2c:	ebfea741 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c6d30:	e3500000 	cmp	r0, #0	; 0x0
  3c6d34:	aaffffe8 	bge	3c6cdc <_ZN6GSMain8MainMenuC2Ev+0x280>
  3c6d38:	e59d0010 	ldr	r0, [sp, #16]
  3c6d3c:	e59d100c 	ldr	r1, [sp, #12]
  3c6d40:	eb00bbad 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3c6d44:	e59d5060 	ldr	r5, [sp, #96]
  3c6d48:	eaffffe3 	b	3c6cdc <_ZN6GSMain8MainMenuC2Ev+0x280>
  3c6d4c:	e59d5014 	ldr	r5, [sp, #20]
  3c6d50:	e59da018 	ldr	sl, [sp, #24]
  3c6d54:	e59d801c 	ldr	r8, [sp, #28]
  3c6d58:	e7940006 	ldr	r0, [r4, r6]
  3c6d5c:	e1a0100a 	mov	r1, sl
  3c6d60:	ebfea7b8 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  3c6d64:	e59f3074 	ldr	r3, [pc, #116]	; 3c6de0 <_ZN6GSMain8MainMenuC2Ev+0x384>
  3c6d68:	e59d0008 	ldr	r0, [sp, #8]
  3c6d6c:	e7943003 	ldr	r3, [r4, r3]
  3c6d70:	e2833008 	add	r3, r3, #8	; 0x8
  3c6d74:	e58d3020 	str	r3, [sp, #32]
  3c6d78:	eb05bd61 	bl	536304 <_ZN9ResStreamD1Ev>
  3c6d7c:	eaffff96 	b	3c6bdc <_ZN6GSMain8MainMenuC2Ev+0x180>
  3c6d80:	e2850008 	add	r0, r5, #8	; 0x8
  3c6d84:	e3e01000 	mvn	r1, #0	; 0x0
  3c6d88:	eb22f454 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3c6d8c:	e3500000 	cmp	r0, #0	; 0x0
  3c6d90:	caffffd5 	bgt	3c6cec <_ZN6GSMain8MainMenuC2Ev+0x290>
  3c6d94:	e1a00005 	mov	r0, r5
  3c6d98:	e3a01000 	mov	r1, #0	; 0x0
  3c6d9c:	ebff1577 	bl	38c380 <_Z10CustomFreePvi>
  3c6da0:	eaffffd1 	b	3c6cec <_ZN6GSMain8MainMenuC2Ev+0x290>
  3c6da4:	ebfea720 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c6da8:	00000000 	.word	0x00000000
  3c6dac:	c9742400 	.word	0xc9742400
  3c6db0:	49742400 	.word	0x49742400
  3c6db4:	00abea38 	.word	0x00abea38
  3c6db8:	00004038 	.word	0x00004038
  3c6dbc:	00003910 	.word	0x00003910
  3c6dc0:	000047e0 	.word	0x000047e0
  3c6dc4:	00000654 	.word	0x00000654
  3c6dc8:	00966cb8 	.word	0x00966cb8
  3c6dcc:	00000e50 	.word	0x00000e50
  3c6dd0:	00003f68 	.word	0x00003f68
  3c6dd4:	0000469c 	.word	0x0000469c
  3c6dd8:	00966c18 	.word	0x00966c18
  3c6ddc:	000041b8 	.word	0x000041b8
  3c6de0:	00003058 	.word	0x00003058
