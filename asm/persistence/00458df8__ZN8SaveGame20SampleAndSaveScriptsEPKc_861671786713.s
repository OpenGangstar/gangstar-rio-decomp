/* _ZN8SaveGame20SampleAndSaveScriptsEPKc
 * SaveGame::SampleAndSaveScripts(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26857
 * Address: 0x00458df8  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26857
 * Status: analysis listing
 */

00458df8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc>:
  458df8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  458dfc:	e59f5380 	ldr	r5, [pc, #896]	; 459184 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x38c>
  458e00:	e59f2380 	ldr	r2, [pc, #896]	; 459188 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x390>
  458e04:	e24dde63 	sub	sp, sp, #1584	; 0x630
  458e08:	e24dd004 	sub	sp, sp, #4	; 0x4
  458e0c:	e08f5005 	add	r5, pc, r5
  458e10:	e59f3374 	ldr	r3, [pc, #884]	; 45918c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x394>
  458e14:	e1a06001 	mov	r6, r1
  458e18:	e58d2008 	str	r2, [sp, #8]
  458e1c:	e3a01001 	mov	r1, #1	; 0x1
  458e20:	e7952002 	ldr	r2, [r5, r2]
  458e24:	e08f3003 	add	r3, pc, r3
  458e28:	e1a07000 	mov	r7, r0
  458e2c:	e5c31000 	strb	r1, [r3]
  458e30:	e5923000 	ldr	r3, [r2]
  458e34:	e58d362c 	str	r3, [sp, #1580]
  458e38:	ebfce1ea 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  458e3c:	e2504000 	subs	r4, r0, #0	; 0x0
  458e40:	1a000009 	bne	458e6c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x74>
  458e44:	e59d1008 	ldr	r1, [sp, #8]
  458e48:	e1a00004 	mov	r0, r4
  458e4c:	e59d262c 	ldr	r2, [sp, #1580]
  458e50:	e7953001 	ldr	r3, [r5, r1]
  458e54:	e5933000 	ldr	r3, [r3]
  458e58:	e1520003 	cmp	r2, r3
  458e5c:	1a0000c7 	bne	459180 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x388>
  458e60:	e28ddf8d 	add	sp, sp, #564	; 0x234
  458e64:	e28ddb01 	add	sp, sp, #1024	; 0x400
  458e68:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  458e6c:	e28d3080 	add	r3, sp, #128	; 0x80
  458e70:	e1a01006 	mov	r1, r6
  458e74:	e2433004 	sub	r3, r3, #4	; 0x4
  458e78:	e3a020b0 	mov	r2, #176	; 0xb0
  458e7c:	e1a00003 	mov	r0, r3
  458e80:	e58d3010 	str	r3, [sp, #16]
  458e84:	eb03732d 	bl	535b40 <_ZN10FileStreamC1EPKci>
  458e88:	e59d0010 	ldr	r0, [sp, #16]
  458e8c:	eb037404 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  458e90:	e2504000 	subs	r4, r0, #0	; 0x0
  458e94:	1a000002 	bne	458ea4 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0xac>
  458e98:	e59d0010 	ldr	r0, [sp, #16]
  458e9c:	eb037351 	bl	535be8 <_ZN10FileStreamD1Ev>
  458ea0:	eaffffe7 	b	458e44 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x4c>
  458ea4:	e28d6070 	add	r6, sp, #112	; 0x70
  458ea8:	e3a02000 	mov	r2, #0	; 0x0
  458eac:	e2466004 	sub	r6, r6, #4	; 0x4
  458eb0:	e59d1010 	ldr	r1, [sp, #16]
  458eb4:	e1a00006 	mov	r0, r6
  458eb8:	e59f42d0 	ldr	r4, [pc, #720]	; 459190 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x398>
  458ebc:	eb0370ea 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  458ec0:	e1a01006 	mov	r1, r6
  458ec4:	e1a00007 	mov	r0, r7
  458ec8:	e28da040 	add	sl, sp, #64	; 0x40
  458ecc:	ebffe57b 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  458ed0:	e59f32bc 	ldr	r3, [pc, #700]	; 459194 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x39c>
  458ed4:	e28d1e5f 	add	r1, sp, #1520	; 0x5f0
  458ed8:	e3002530 	movw	r2, #1328	; 0x530
  458edc:	e2811008 	add	r1, r1, #8	; 0x8
  458ee0:	e1a00007 	mov	r0, r7
  458ee4:	e7953003 	ldr	r3, [r5, r3]
  458ee8:	e3402101 	movt	r2, #257	; 0x101
  458eec:	e58d2604 	str	r2, [sp, #1540]
  458ef0:	e3e02002 	mvn	r2, #2	; 0x2
  458ef4:	e2833008 	add	r3, r3, #8	; 0x8
  458ef8:	e58d25fc 	str	r2, [sp, #1532]
  458efc:	e58d35f8 	str	r3, [sp, #1528]
  458f00:	e3a02002 	mov	r2, #2	; 0x2
  458f04:	e58d2608 	str	r2, [sp, #1544]
  458f08:	ebffe56e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458f0c:	e7952004 	ldr	r2, [r5, r4]
  458f10:	e305334b 	movw	r3, #21323	; 0x534b
  458f14:	e3443d4d 	movt	r3, #19789	; 0x4d4d
  458f18:	e58d303c 	str	r3, [sp, #60]
  458f1c:	e2823008 	add	r3, r2, #8	; 0x8
  458f20:	e58d3038 	str	r3, [sp, #56]
  458f24:	eb001fdc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  458f28:	e3a06000 	mov	r6, #0	; 0x0
  458f2c:	e24aa008 	sub	sl, sl, #8	; 0x8
  458f30:	e5900004 	ldr	r0, [r0, #4]
  458f34:	eb05cfe5 	bl	5cced0 <_ZN7Mission15getMissionMasksEv>
  458f38:	e1a08000 	mov	r8, r0
  458f3c:	ea000006 	b	458f5c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x164>
  458f40:	e58d6044 	str	r6, [sp, #68]
  458f44:	e1a00007 	mov	r0, r7
  458f48:	e4983004 	ldr	r3, [r8], #4
  458f4c:	e1a0100a 	mov	r1, sl
  458f50:	e2866001 	add	r6, r6, #1	; 0x1
  458f54:	e58d3048 	str	r3, [sp, #72]
  458f58:	ebffe55a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458f5c:	ebfcdf2f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  458f60:	e5903534 	ldr	r3, [r0, #1332]
  458f64:	e1560003 	cmp	r6, r3
  458f68:	bafffff4 	blt	458f40 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x148>
  458f6c:	e7952004 	ldr	r2, [r5, r4]
  458f70:	e3053343 	movw	r3, #21315	; 0x5343
  458f74:	e3453255 	movt	r3, #21077	; 0x5255
  458f78:	e58d3028 	str	r3, [sp, #40]
  458f7c:	e2823008 	add	r3, r2, #8	; 0x8
  458f80:	e58d3024 	str	r3, [sp, #36]
  458f84:	ebfcdf25 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  458f88:	e3a04000 	mov	r4, #0	; 0x0
  458f8c:	e28d6030 	add	r6, sp, #48	; 0x30
  458f90:	e246600c 	sub	r6, r6, #12	; 0xc
  458f94:	e5903470 	ldr	r3, [r0, #1136]
  458f98:	e1540003 	cmp	r4, r3
  458f9c:	aa00000d 	bge	458fd8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1e0>
  458fa0:	ebfcdf1e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  458fa4:	e1a01004 	mov	r1, r4
  458fa8:	e3a02000 	mov	r2, #0	; 0x0
  458fac:	eb03f5d3 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  458fb0:	e2508000 	subs	r8, r0, #0	; 0x0
  458fb4:	0a000002 	beq	458fc4 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1cc>
  458fb8:	e5983020 	ldr	r3, [r8, #32]
  458fbc:	e3530000 	cmp	r3, #0	; 0x0
  458fc0:	0a000040 	beq	4590c8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x2d0>
  458fc4:	e2844001 	add	r4, r4, #1	; 0x1
  458fc8:	ebfcdf14 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  458fcc:	e5903470 	ldr	r3, [r0, #1136]
  458fd0:	e1540003 	cmp	r4, r3
  458fd4:	bafffff1 	blt	458fa0 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1a8>
  458fd8:	e59f21b8 	ldr	r2, [pc, #440]	; 459198 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3a0>
  458fdc:	e28da060 	add	sl, sp, #96	; 0x60
  458fe0:	e59f31b4 	ldr	r3, [pc, #436]	; 45919c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3a4>
  458fe4:	e3048e54 	movw	r8, #20052	; 0x4e54
  458fe8:	e59f11b0 	ldr	r1, [pc, #432]	; 4591a0 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3a8>
  458fec:	e24aa004 	sub	sl, sl, #4	; 0x4
  458ff0:	e7956002 	ldr	r6, [r5, r2]
  458ff4:	e3448d49 	movt	r8, #19785	; 0x4d49
  458ff8:	e59f21a4 	ldr	r2, [pc, #420]	; 4591a4 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3ac>
  458ffc:	e7954003 	ldr	r4, [r5, r3]
  459000:	e58d300c 	str	r3, [sp, #12]
  459004:	e58d101c 	str	r1, [sp, #28]
  459008:	e2849e71 	add	r9, r4, #1808	; 0x710
  45900c:	e7953001 	ldr	r3, [r5, r1]
  459010:	e2844e5a 	add	r4, r4, #1440	; 0x5a0
  459014:	e58d2004 	str	r2, [sp, #4]
  459018:	e2844008 	add	r4, r4, #8	; 0x8
  45901c:	e59f1184 	ldr	r1, [pc, #388]	; 4591a8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3b0>
  459020:	e2833008 	add	r3, r3, #8	; 0x8
  459024:	e59f2180 	ldr	r2, [pc, #384]	; 4591ac <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3b4>
  459028:	e2899008 	add	r9, r9, #8	; 0x8
  45902c:	e1a0b003 	mov	fp, r3
  459030:	e58d1014 	str	r1, [sp, #20]
  459034:	e58d2018 	str	r2, [sp, #24]
  459038:	ea00000a 	b	459068 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x270>
  45903c:	e5b43004 	ldr	r3, [r4, #4]!
  459040:	e1a0100a 	mov	r1, sl
  459044:	e1a00007 	mov	r0, r7
  459048:	e58d3068 	str	r3, [sp, #104]
  45904c:	ebffe51d 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  459050:	e59d1004 	ldr	r1, [sp, #4]
  459054:	e1540009 	cmp	r4, r9
  459058:	e7953001 	ldr	r3, [r5, r1]
  45905c:	e2833008 	add	r3, r3, #8	; 0x8
  459060:	e58d305c 	str	r3, [sp, #92]
  459064:	0a000028 	beq	45910c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x314>
  459068:	e5963000 	ldr	r3, [r6]
  45906c:	e58db05c 	str	fp, [sp, #92]
  459070:	e3130001 	tst	r3, #1	; 0x1
  459074:	e58d8060 	str	r8, [sp, #96]
  459078:	1affffef 	bne	45903c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x244>
  45907c:	e1a00006 	mov	r0, r6
  459080:	ebfc5f8c 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  459084:	e3500000 	cmp	r0, #0	; 0x0
  459088:	0affffeb 	beq	45903c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x244>
  45908c:	e59d100c 	ldr	r1, [sp, #12]
  459090:	e7953001 	ldr	r3, [r5, r1]
  459094:	e1a00003 	mov	r0, r3
  459098:	e58d3000 	str	r3, [sp]
  45909c:	eb03e04f 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  4590a0:	e1a00006 	mov	r0, r6
  4590a4:	ebfc6031 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4590a8:	e59d3000 	ldr	r3, [sp]
  4590ac:	e59d2014 	ldr	r2, [sp, #20]
  4590b0:	e1a00003 	mov	r0, r3
  4590b4:	e59d3018 	ldr	r3, [sp, #24]
  4590b8:	e7951002 	ldr	r1, [r5, r2]
  4590bc:	e7952003 	ldr	r2, [r5, r3]
  4590c0:	ebfc5e56 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4590c4:	eaffffdc 	b	45903c <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x244>
  4590c8:	e598301c 	ldr	r3, [r8, #28]
  4590cc:	e3530000 	cmp	r3, #0	; 0x0
  4590d0:	0affffbb 	beq	458fc4 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1cc>
  4590d4:	eb00a96f 	bl	483698 <_ZNK6Script12getMissionIDEv>
  4590d8:	e3700001 	cmn	r0, #1	; 0x1
  4590dc:	0affffb8 	beq	458fc4 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1cc>
  4590e0:	ebfcdece 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4590e4:	e1a01008 	mov	r1, r8
  4590e8:	eb03fd1a 	bl	558558 <_ZNK13ScriptManager17computeScriptHashEP6Script>
  4590ec:	e1a01006 	mov	r1, r6
  4590f0:	e2844001 	add	r4, r4, #1	; 0x1
  4590f4:	e58d0030 	str	r0, [sp, #48]
  4590f8:	e1a00007 	mov	r0, r7
  4590fc:	e5983024 	ldr	r3, [r8, #36]
  459100:	e58d3034 	str	r3, [sp, #52]
  459104:	ebffe4ef 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  459108:	eaffffae 	b	458fc8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x1d0>
  45910c:	e1a0b003 	mov	fp, r3
  459110:	e59d301c 	ldr	r3, [sp, #28]
  459114:	e28d1050 	add	r1, sp, #80	; 0x50
  459118:	e1a00007 	mov	r0, r7
  45911c:	e2411004 	sub	r1, r1, #4	; 0x4
  459120:	e3a04001 	mov	r4, #1	; 0x1
  459124:	e7952003 	ldr	r2, [r5, r3]
  459128:	e3043458 	movw	r3, #17496	; 0x4458
  45912c:	e344354e 	movt	r3, #17742	; 0x454e
  459130:	e58d3050 	str	r3, [sp, #80]
  459134:	e2822008 	add	r2, r2, #8	; 0x8
  459138:	e3e03000 	mvn	r3, #0	; 0x0
  45913c:	e58d204c 	str	r2, [sp, #76]
  459140:	e58d3058 	str	r3, [sp, #88]
  459144:	ebffe4df 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  459148:	e1a00007 	mov	r0, r7
  45914c:	e3a01000 	mov	r1, #0	; 0x0
  459150:	ebffe4da 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459154:	e59d0010 	ldr	r0, [sp, #16]
  459158:	eb03730e 	bl	535d98 <_ZN10FileStream5CloseEv>
  45915c:	e59f304c 	ldr	r3, [pc, #76]	; 4591b0 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0x3b8>
  459160:	e58db5f8 	str	fp, [sp, #1528]
  459164:	e58db04c 	str	fp, [sp, #76]
  459168:	e7953003 	ldr	r3, [r5, r3]
  45916c:	e58db024 	str	fp, [sp, #36]
  459170:	e2833008 	add	r3, r3, #8	; 0x8
  459174:	e58db038 	str	fp, [sp, #56]
  459178:	e58d306c 	str	r3, [sp, #108]
  45917c:	eaffff45 	b	458e98 <_ZN8SaveGame20SampleAndSaveScriptsEPKc+0xa0>
  459180:	ebfc5e29 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  459184:	00a2c698 	.word	0x00a2c698
  459188:	00004038 	.word	0x00004038
  45918c:	00bc6b69 	.word	0x00bc6b69
  459190:	00004aa8 	.word	0x00004aa8
  459194:	00002f78 	.word	0x00002f78
  459198:	00001684 	.word	0x00001684
  45919c:	00000e9c 	.word	0x00000e9c
  4591a0:	000009d8 	.word	0x000009d8
  4591a4:	00003e40 	.word	0x00003e40
  4591a8:	00004830 	.word	0x00004830
  4591ac:	00001838 	.word	0x00001838
  4591b0:	00003058 	.word	0x00003058
