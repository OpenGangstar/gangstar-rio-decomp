/* _ZN6GSMain8MainMenuC1Ev
 * GSMain::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24835
 * Address: 0x003c6de4  Size: 0x388
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24835
 * Status: analysis listing
 */

003c6de4 <_ZN6GSMain8MainMenuC1Ev>:
  3c6de4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c6de8:	e59f434c 	ldr	r4, [pc, #844]	; 3c713c <_ZN6GSMain8MainMenuC1Ev+0x358>
  3c6dec:	e59f834c 	ldr	r8, [pc, #844]	; 3c7140 <_ZN6GSMain8MainMenuC1Ev+0x35c>
  3c6df0:	e24dde49 	sub	sp, sp, #1168	; 0x490
  3c6df4:	e08f4004 	add	r4, pc, r4
  3c6df8:	e59f3344 	ldr	r3, [pc, #836]	; 3c7144 <_ZN6GSMain8MainMenuC1Ev+0x360>
  3c6dfc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c6e00:	e3a06000 	mov	r6, #0	; 0x0
  3c6e04:	e7942008 	ldr	r2, [r4, r8]
  3c6e08:	e1a05000 	mov	r5, r0
  3c6e0c:	e7943003 	ldr	r3, [r4, r3]
  3c6e10:	e59f9330 	ldr	r9, [pc, #816]	; 3c7148 <_ZN6GSMain8MainMenuC1Ev+0x364>
  3c6e14:	e5922000 	ldr	r2, [r2]
  3c6e18:	e2833008 	add	r3, r3, #8	; 0x8
  3c6e1c:	e8800048 	stm	r0, {r3, r6}
  3c6e20:	e5806008 	str	r6, [r0, #8]
  3c6e24:	e580600c 	str	r6, [r0, #12]
  3c6e28:	e5806010 	str	r6, [r0, #16]
  3c6e2c:	e5806014 	str	r6, [r0, #20]
  3c6e30:	e5806018 	str	r6, [r0, #24]
  3c6e34:	e58d2494 	str	r2, [sp, #1172]
  3c6e38:	ebff27bc 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6e3c:	eb05e836 	bl	540f1c <_ZN12SoundManager17resumeLowFpsMusicEv>
  3c6e40:	e59f3304 	ldr	r3, [pc, #772]	; 3c714c <_ZN6GSMain8MainMenuC1Ev+0x368>
  3c6e44:	e7943003 	ldr	r3, [r4, r3]
  3c6e48:	e5930000 	ldr	r0, [r3]
  3c6e4c:	eb05a1d1 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c6e50:	e7947009 	ldr	r7, [r4, r9]
  3c6e54:	e1a01006 	mov	r1, r6
  3c6e58:	e5970000 	ldr	r0, [r7]
  3c6e5c:	ebff483d 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c6e60:	e5970000 	ldr	r0, [r7]
  3c6e64:	e3a01001 	mov	r1, #1	; 0x1
  3c6e68:	ebff483a 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c6e6c:	ebff276b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c6e70:	e3e02000 	mvn	r2, #0	; 0x0
  3c6e74:	e1a03002 	mov	r3, r2
  3c6e78:	e1a01006 	mov	r1, r6
  3c6e7c:	eb064043 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c6e80:	ebff2766 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c6e84:	e59f12c4 	ldr	r1, [pc, #708]	; 3c7150 <_ZN6GSMain8MainMenuC1Ev+0x36c>
  3c6e88:	e1a02006 	mov	r2, r6
  3c6e8c:	e08f1001 	add	r1, pc, r1
  3c6e90:	eb063e27 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c6e94:	e2507000 	subs	r7, r0, #0	; 0x0
  3c6e98:	0a000003 	beq	3c6eac <_ZN6GSMain8MainMenuC1Ev+0xc8>
  3c6e9c:	eb02f1fa 	bl	48368c <_ZN6Script3runEv>
  3c6ea0:	e1a00007 	mov	r0, r7
  3c6ea4:	e1a01006 	mov	r1, r6
  3c6ea8:	eb02f0e1 	bl	483234 <_ZN6Script6updateEi>
  3c6eac:	e59f32a0 	ldr	r3, [pc, #672]	; 3c7154 <_ZN6GSMain8MainMenuC1Ev+0x370>
  3c6eb0:	e3a07001 	mov	r7, #1	; 0x1
  3c6eb4:	e59f629c 	ldr	r6, [pc, #668]	; 3c7158 <_ZN6GSMain8MainMenuC1Ev+0x374>
  3c6eb8:	e28dad12 	add	sl, sp, #1152	; 0x480
  3c6ebc:	e28aa004 	add	sl, sl, #4	; 0x4
  3c6ec0:	e7943003 	ldr	r3, [r4, r3]
  3c6ec4:	e5c37000 	strb	r7, [r3]
  3c6ec8:	ebff0f0a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6ecc:	eb016fc1 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c6ed0:	ebff0f08 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6ed4:	eb016fe1 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c6ed8:	e59f327c 	ldr	r3, [pc, #636]	; 3c715c <_ZN6GSMain8MainMenuC1Ev+0x378>
  3c6edc:	e7943003 	ldr	r3, [r4, r3]
  3c6ee0:	e5c37000 	strb	r7, [r3]
  3c6ee4:	eb04e9ae 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c6ee8:	eeb77a00 	fconsts	s14, #112
  3c6eec:	e3a03000 	mov	r3, #0	; 0x0
  3c6ef0:	eddf7a8e 	flds	s15, [pc, #568]
  3c6ef4:	eddf6a8e 	flds	s13, [pc, #568]
  3c6ef8:	e5c03037 	strb	r3, [r0, #55]
  3c6efc:	edcd7a0d 	fsts	s15, [sp, #52]
  3c6f00:	edcd7a14 	fsts	s15, [sp, #80]
  3c6f04:	edcd7a0f 	fsts	s15, [sp, #60]
  3c6f08:	edcd7a11 	fsts	s15, [sp, #68]
  3c6f0c:	edcd7a0c 	fsts	s15, [sp, #48]
  3c6f10:	ed8d7a0e 	fsts	s14, [sp, #56]
  3c6f14:	ed8d7a10 	fsts	s14, [sp, #64]
  3c6f18:	edcd6a12 	fsts	s13, [sp, #72]
  3c6f1c:	eddf6a85 	flds	s13, [pc, #532]
  3c6f20:	edcd6a13 	fsts	s13, [sp, #76]
  3c6f24:	ebff2781 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6f28:	e28d1048 	add	r1, sp, #72	; 0x48
  3c6f2c:	e28d3038 	add	r3, sp, #56	; 0x38
  3c6f30:	e2433008 	sub	r3, r3, #8	; 0x8
  3c6f34:	e241200c 	sub	r2, r1, #12	; 0xc
  3c6f38:	eb05eb40 	bl	541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  3c6f3c:	e1a0000a 	mov	r0, sl
  3c6f40:	eb05f2d8 	bl	543aa8 <_Z21GenerateVersionNumberPc>
  3c6f44:	e7940006 	ldr	r0, [r4, r6]
  3c6f48:	e1d030d0 	ldrsb	r3, [r0]
  3c6f4c:	e3530000 	cmp	r3, #0	; 0x0
  3c6f50:	0a000003 	beq	3c6f64 <_ZN6GSMain8MainMenuC1Ev+0x180>
  3c6f54:	e1a0100a 	mov	r1, sl
  3c6f58:	ebfea6b6 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c6f5c:	e3500000 	cmp	r0, #0	; 0x0
  3c6f60:	ba000012 	blt	3c6fb0 <_ZN6GSMain8MainMenuC1Ev+0x1cc>
  3c6f64:	e28d6058 	add	r6, sp, #88	; 0x58
  3c6f68:	e2466004 	sub	r6, r6, #4	; 0x4
  3c6f6c:	e1a00006 	mov	r0, r6
  3c6f70:	eb023aaa 	bl	455a20 <_ZN11PreferencesC1Ev>
  3c6f74:	eb0240d3 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  3c6f78:	e1a01000 	mov	r1, r0
  3c6f7c:	e1a00006 	mov	r0, r6
  3c6f80:	eb023ad4 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  3c6f84:	e1a00006 	mov	r0, r6
  3c6f88:	eb023abe 	bl	455a88 <_ZN11PreferencesD1Ev>
  3c6f8c:	e7943008 	ldr	r3, [r4, r8]
  3c6f90:	e59d2494 	ldr	r2, [sp, #1172]
  3c6f94:	e1a00005 	mov	r0, r5
  3c6f98:	e5933000 	ldr	r3, [r3]
  3c6f9c:	e1520003 	cmp	r2, r3
  3c6fa0:	1a000061 	bne	3c712c <_ZN6GSMain8MainMenuC1Ev+0x348>
  3c6fa4:	e28dd09c 	add	sp, sp, #156	; 0x9c
  3c6fa8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3c6fac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c6fb0:	eb00bb97 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c6fb4:	e5d03014 	ldrb	r3, [r0, #20]
  3c6fb8:	e3530000 	cmp	r3, #0	; 0x0
  3c6fbc:	1affffe8 	bne	3c6f64 <_ZN6GSMain8MainMenuC1Ev+0x180>
  3c6fc0:	e7942009 	ldr	r2, [r4, r9]
  3c6fc4:	e3073b20 	movw	r3, #31520	; 0x7b20
  3c6fc8:	e3403001 	movt	r3, #1	; 0x1
  3c6fcc:	e5922000 	ldr	r2, [r2]
  3c6fd0:	e7d2b003 	ldrb	fp, [r2, r3]
  3c6fd4:	e35b0000 	cmp	fp, #0	; 0x0
  3c6fd8:	1affffe1 	bne	3c6f64 <_ZN6GSMain8MainMenuC1Ev+0x180>
  3c6fdc:	e28d9068 	add	r9, sp, #104	; 0x68
  3c6fe0:	e59f1178 	ldr	r1, [pc, #376]	; 3c7160 <_ZN6GSMain8MainMenuC1Ev+0x37c>
  3c6fe4:	e2493004 	sub	r3, r9, #4	; 0x4
  3c6fe8:	e1a02007 	mov	r2, r7
  3c6fec:	e28d7028 	add	r7, sp, #40	; 0x28
  3c6ff0:	e1a00003 	mov	r0, r3
  3c6ff4:	e08f1001 	add	r1, pc, r1
  3c6ff8:	e2477008 	sub	r7, r7, #8	; 0x8
  3c6ffc:	e58d3008 	str	r3, [sp, #8]
  3c7000:	eb05bc8c 	bl	536238 <_ZN9ResStreamC1EPKci>
  3c7004:	e59d1008 	ldr	r1, [sp, #8]
  3c7008:	e1a0200b 	mov	r2, fp
  3c700c:	e1a00007 	mov	r0, r7
  3c7010:	eb05b895 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3c7014:	e1a00007 	mov	r0, r7
  3c7018:	eb05b8f2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c701c:	e3500000 	cmp	r0, #0	; 0x0
  3c7020:	da00002e 	ble	3c70e0 <_ZN6GSMain8MainMenuC1Ev+0x2fc>
  3c7024:	e28d3068 	add	r3, sp, #104	; 0x68
  3c7028:	e58da018 	str	sl, [sp, #24]
  3c702c:	e243300c 	sub	r3, r3, #12	; 0xc
  3c7030:	e58d300c 	str	r3, [sp, #12]
  3c7034:	e2853010 	add	r3, r5, #16	; 0x10
  3c7038:	e58d3010 	str	r3, [sp, #16]
  3c703c:	e59f3120 	ldr	r3, [pc, #288]	; 3c7164 <_ZN6GSMain8MainMenuC1Ev+0x380>
  3c7040:	e2499008 	sub	r9, r9, #8	; 0x8
  3c7044:	e58d801c 	str	r8, [sp, #28]
  3c7048:	e1a0a000 	mov	sl, r0
  3c704c:	e58d5014 	str	r5, [sp, #20]
  3c7050:	e7943003 	ldr	r3, [r4, r3]
  3c7054:	e58d3004 	str	r3, [sp, #4]
  3c7058:	e283300c 	add	r3, r3, #12	; 0xc
  3c705c:	e1a08003 	mov	r8, r3
  3c7060:	ea000006 	b	3c7080 <_ZN6GSMain8MainMenuC1Ev+0x29c>
  3c7064:	e59d3004 	ldr	r3, [sp, #4]
  3c7068:	e245500c 	sub	r5, r5, #12	; 0xc
  3c706c:	e1550003 	cmp	r5, r3
  3c7070:	1a000024 	bne	3c7108 <_ZN6GSMain8MainMenuC1Ev+0x324>
  3c7074:	e28bb001 	add	fp, fp, #1	; 0x1
  3c7078:	e15b000a 	cmp	fp, sl
  3c707c:	0a000014 	beq	3c70d4 <_ZN6GSMain8MainMenuC1Ev+0x2f0>
  3c7080:	e3a01004 	mov	r1, #4	; 0x4
  3c7084:	e1a00007 	mov	r0, r7
  3c7088:	e58d8060 	str	r8, [sp, #96]
  3c708c:	eb05b8aa 	bl	53533c <_ZN10DataStream4SkipEi>
  3c7090:	e1a00007 	mov	r0, r7
  3c7094:	eb05b8d3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c7098:	e1a01009 	mov	r1, r9
  3c709c:	e58d005c 	str	r0, [sp, #92]
  3c70a0:	e1a00007 	mov	r0, r7
  3c70a4:	eb05b96a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c70a8:	e59d5060 	ldr	r5, [sp, #96]
  3c70ac:	e7940006 	ldr	r0, [r4, r6]
  3c70b0:	e1a01005 	mov	r1, r5
  3c70b4:	ebfea65f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c70b8:	e3500000 	cmp	r0, #0	; 0x0
  3c70bc:	aaffffe8 	bge	3c7064 <_ZN6GSMain8MainMenuC1Ev+0x280>
  3c70c0:	e59d0010 	ldr	r0, [sp, #16]
  3c70c4:	e59d100c 	ldr	r1, [sp, #12]
  3c70c8:	eb00bacb 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3c70cc:	e59d5060 	ldr	r5, [sp, #96]
  3c70d0:	eaffffe3 	b	3c7064 <_ZN6GSMain8MainMenuC1Ev+0x280>
  3c70d4:	e59d5014 	ldr	r5, [sp, #20]
  3c70d8:	e59da018 	ldr	sl, [sp, #24]
  3c70dc:	e59d801c 	ldr	r8, [sp, #28]
  3c70e0:	e7940006 	ldr	r0, [r4, r6]
  3c70e4:	e1a0100a 	mov	r1, sl
  3c70e8:	ebfea6d6 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  3c70ec:	e59f3074 	ldr	r3, [pc, #116]	; 3c7168 <_ZN6GSMain8MainMenuC1Ev+0x384>
  3c70f0:	e59d0008 	ldr	r0, [sp, #8]
  3c70f4:	e7943003 	ldr	r3, [r4, r3]
  3c70f8:	e2833008 	add	r3, r3, #8	; 0x8
  3c70fc:	e58d3020 	str	r3, [sp, #32]
  3c7100:	eb05bc7f 	bl	536304 <_ZN9ResStreamD1Ev>
  3c7104:	eaffff96 	b	3c6f64 <_ZN6GSMain8MainMenuC1Ev+0x180>
  3c7108:	e2850008 	add	r0, r5, #8	; 0x8
  3c710c:	e3e01000 	mvn	r1, #0	; 0x0
  3c7110:	eb22f372 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3c7114:	e3500000 	cmp	r0, #0	; 0x0
  3c7118:	caffffd5 	bgt	3c7074 <_ZN6GSMain8MainMenuC1Ev+0x290>
  3c711c:	e1a00005 	mov	r0, r5
  3c7120:	e3a01000 	mov	r1, #0	; 0x0
  3c7124:	ebff1495 	bl	38c380 <_Z10CustomFreePvi>
  3c7128:	eaffffd1 	b	3c7074 <_ZN6GSMain8MainMenuC1Ev+0x290>
  3c712c:	ebfea63e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c7130:	00000000 	.word	0x00000000
  3c7134:	c9742400 	.word	0xc9742400
  3c7138:	49742400 	.word	0x49742400
  3c713c:	00abe6b0 	.word	0x00abe6b0
  3c7140:	00004038 	.word	0x00004038
  3c7144:	00003910 	.word	0x00003910
  3c7148:	000047e0 	.word	0x000047e0
  3c714c:	00000654 	.word	0x00000654
  3c7150:	00966930 	.word	0x00966930
  3c7154:	00000e50 	.word	0x00000e50
  3c7158:	00003f68 	.word	0x00003f68
  3c715c:	0000469c 	.word	0x0000469c
  3c7160:	00966890 	.word	0x00966890
  3c7164:	000041b8 	.word	0x000041b8
  3c7168:	00003058 	.word	0x00003058
