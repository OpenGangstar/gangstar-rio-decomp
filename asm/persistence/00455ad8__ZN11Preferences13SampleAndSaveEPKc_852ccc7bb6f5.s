/* _ZN11Preferences13SampleAndSaveEPKc
 * Preferences::SampleAndSave(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30191
 * Address: 0x00455ad8  Size: 0x524
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30191
 * Status: analysis listing
 */

00455ad8 <_ZN11Preferences13SampleAndSaveEPKc>:
  455ad8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  455adc:	ed2d8b02 	vstmdb	sp!, {d8}
  455ae0:	e59f42e8 	ldr	r4, [pc, #744]	; 455dd0 <_ZN11Preferences13SampleAndSaveEPKc+0x2f8>
  455ae4:	e59f82e8 	ldr	r8, [pc, #744]	; 455dd4 <_ZN11Preferences13SampleAndSaveEPKc+0x2fc>
  455ae8:	e24dde6b 	sub	sp, sp, #1712	; 0x6b0
  455aec:	e08f4004 	add	r4, pc, r4
  455af0:	e24dd004 	sub	sp, sp, #4	; 0x4
  455af4:	e28d60b0 	add	r6, sp, #176	; 0xb0
  455af8:	e3a020b2 	mov	r2, #178	; 0xb2
  455afc:	e7943008 	ldr	r3, [r4, r8]
  455b00:	e1a05000 	mov	r5, r0
  455b04:	e1a00006 	mov	r0, r6
  455b08:	e5933000 	ldr	r3, [r3]
  455b0c:	e58d36ac 	str	r3, [sp, #1708]
  455b10:	eb03800a 	bl	535b40 <_ZN10FileStreamC1EPKci>
  455b14:	e1a00006 	mov	r0, r6
  455b18:	eb0380e1 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  455b1c:	e250a000 	subs	sl, r0, #0	; 0x0
  455b20:	1a00000b 	bne	455b54 <_ZN11Preferences13SampleAndSaveEPKc+0x7c>
  455b24:	e1a00006 	mov	r0, r6
  455b28:	eb03802e 	bl	535be8 <_ZN10FileStreamD1Ev>
  455b2c:	e7943008 	ldr	r3, [r4, r8]
  455b30:	e59d26ac 	ldr	r2, [sp, #1708]
  455b34:	e1a0000a 	mov	r0, sl
  455b38:	e5933000 	ldr	r3, [r3]
  455b3c:	e1520003 	cmp	r2, r3
  455b40:	1a00012c 	bne	455ff8 <_ZN11Preferences13SampleAndSaveEPKc+0x520>
  455b44:	e28ddfad 	add	sp, sp, #692	; 0x2b4
  455b48:	e28ddb01 	add	sp, sp, #1024	; 0x400
  455b4c:	ecbd8b02 	vldmia	sp!, {d8}
  455b50:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  455b54:	e59f127c 	ldr	r1, [pc, #636]	; 455dd8 <_ZN11Preferences13SampleAndSaveEPKc+0x300>
  455b58:	e28da0a0 	add	sl, sp, #160	; 0xa0
  455b5c:	e3a02000 	mov	r2, #0	; 0x0
  455b60:	e1a0000a 	mov	r0, sl
  455b64:	e28d7090 	add	r7, sp, #144	; 0x90
  455b68:	ed9f8a97 	flds	s16, [pc, #604]
  455b6c:	e58d100c 	str	r1, [sp, #12]
  455b70:	e1a01006 	mov	r1, r6
  455b74:	eb037dbc 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  455b78:	e1a0100a 	mov	r1, sl
  455b7c:	e1a00005 	mov	r0, r5
  455b80:	e28da070 	add	sl, sp, #112	; 0x70
  455b84:	ebfff24d 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  455b88:	e59d200c 	ldr	r2, [sp, #12]
  455b8c:	e7949002 	ldr	r9, [r4, r2]
  455b90:	e2899008 	add	r9, r9, #8	; 0x8
  455b94:	e58d9090 	str	r9, [sp, #144]
  455b98:	ebfcd3d6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  455b9c:	e1a01007 	mov	r1, r7
  455ba0:	e3003530 	movw	r3, #1328	; 0x530
  455ba4:	e1a00005 	mov	r0, r5
  455ba8:	e3403101 	movt	r3, #257	; 0x101
  455bac:	e58d309c 	str	r3, [sp, #156]
  455bb0:	e3e03000 	mvn	r3, #0	; 0x0
  455bb4:	e58d3094 	str	r3, [sp, #148]
  455bb8:	ebfff242 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455bbc:	e59f2218 	ldr	r2, [pc, #536]	; 455ddc <_ZN11Preferences13SampleAndSaveEPKc+0x304>
  455bc0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  455bc4:	e3a01000 	mov	r1, #0	; 0x0
  455bc8:	e3403001 	movt	r3, #1	; 0x1
  455bcc:	e58d1094 	str	r1, [sp, #148]
  455bd0:	e794b002 	ldr	fp, [r4, r2]
  455bd4:	e1a01007 	mov	r1, r7
  455bd8:	e59f2200 	ldr	r2, [pc, #512]	; 455de0 <_ZN11Preferences13SampleAndSaveEPKc+0x308>
  455bdc:	e1a00005 	mov	r0, r5
  455be0:	e58d2008 	str	r2, [sp, #8]
  455be4:	e28d2e62 	add	r2, sp, #1568	; 0x620
  455be8:	e282200c 	add	r2, r2, #12	; 0xc
  455bec:	e58d2004 	str	r2, [sp, #4]
  455bf0:	e59b2000 	ldr	r2, [fp]
  455bf4:	e7923003 	ldr	r3, [r2, r3]
  455bf8:	e593301c 	ldr	r3, [r3, #28]
  455bfc:	e58d309c 	str	r3, [sp, #156]
  455c00:	ebfff230 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455c04:	e3a03001 	mov	r3, #1	; 0x1
  455c08:	e58d3094 	str	r3, [sp, #148]
  455c0c:	ebfcec47 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  455c10:	eb03b245 	bl	54252c <_ZNK12SoundManager18getSfxOptionVolumeEv>
  455c14:	e1a01007 	mov	r1, r7
  455c18:	ee070a10 	fmsr	s14, r0
  455c1c:	ee677a08 	fmuls	s15, s14, s16
  455c20:	e1a00005 	mov	r0, r5
  455c24:	eefd7ae7 	ftosizs	s15, s15
  455c28:	edcd7a27 	fsts	s15, [sp, #156]
  455c2c:	ebfff225 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455c30:	e3a03002 	mov	r3, #2	; 0x2
  455c34:	e58d3094 	str	r3, [sp, #148]
  455c38:	ebfcec3c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  455c3c:	eb03b240 	bl	542544 <_ZNK12SoundManager18getVfxOptionVolumeEv>
  455c40:	e1a01007 	mov	r1, r7
  455c44:	ee070a10 	fmsr	s14, r0
  455c48:	ee677a08 	fmuls	s15, s14, s16
  455c4c:	e1a00005 	mov	r0, r5
  455c50:	eefd7ae7 	ftosizs	s15, s15
  455c54:	edcd7a27 	fsts	s15, [sp, #156]
  455c58:	ebfff21a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455c5c:	e3a03003 	mov	r3, #3	; 0x3
  455c60:	e58d3094 	str	r3, [sp, #148]
  455c64:	ebfcec31 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  455c68:	eb03b23b 	bl	54255c <_ZNK12SoundManager20getMusicOptionVolumeEv>
  455c6c:	e1a01007 	mov	r1, r7
  455c70:	ee070a10 	fmsr	s14, r0
  455c74:	ee677a08 	fmuls	s15, s14, s16
  455c78:	e1a00005 	mov	r0, r5
  455c7c:	eefd7ae7 	ftosizs	s15, s15
  455c80:	edcd7a27 	fsts	s15, [sp, #156]
  455c84:	ebfff20f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455c88:	e59b0000 	ldr	r0, [fp]
  455c8c:	e3a03004 	mov	r3, #4	; 0x4
  455c90:	e58d3094 	str	r3, [sp, #148]
  455c94:	ebfd2783 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  455c98:	e1a01007 	mov	r1, r7
  455c9c:	e58d009c 	str	r0, [sp, #156]
  455ca0:	e1a00005 	mov	r0, r5
  455ca4:	ebfff207 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455ca8:	e1a01007 	mov	r1, r7
  455cac:	e1a00005 	mov	r0, r5
  455cb0:	e3a03005 	mov	r3, #5	; 0x5
  455cb4:	e58d3094 	str	r3, [sp, #148]
  455cb8:	ebfff202 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455cbc:	ebfceb52 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  455cc0:	e3a03006 	mov	r3, #6	; 0x6
  455cc4:	e58d3094 	str	r3, [sp, #148]
  455cc8:	e1a01007 	mov	r1, r7
  455ccc:	e590305c 	ldr	r3, [r0, #92]
  455cd0:	e1a0b000 	mov	fp, r0
  455cd4:	e1a00005 	mov	r0, r5
  455cd8:	e58d309c 	str	r3, [sp, #156]
  455cdc:	ebfff1f9 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455ce0:	e59f30fc 	ldr	r3, [pc, #252]	; 455de4 <_ZN11Preferences13SampleAndSaveEPKc+0x30c>
  455ce4:	e3a02007 	mov	r2, #7	; 0x7
  455ce8:	e1a0100a 	mov	r1, sl
  455cec:	e58d2074 	str	r2, [sp, #116]
  455cf0:	e1a00005 	mov	r0, r5
  455cf4:	e7943003 	ldr	r3, [r4, r3]
  455cf8:	e2833008 	add	r3, r3, #8	; 0x8
  455cfc:	e58d3070 	str	r3, [sp, #112]
  455d00:	eddb7a18 	flds	s15, [fp, #96]
  455d04:	edcd7a1f 	fsts	s15, [sp, #124]
  455d08:	ebfff1ee 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455d0c:	e59f30d4 	ldr	r3, [pc, #212]	; 455de8 <_ZN11Preferences13SampleAndSaveEPKc+0x310>
  455d10:	e59d1008 	ldr	r1, [sp, #8]
  455d14:	e1a00005 	mov	r0, r5
  455d18:	e58d9080 	str	r9, [sp, #128]
  455d1c:	e7943003 	ldr	r3, [r4, r3]
  455d20:	e7942001 	ldr	r2, [r4, r1]
  455d24:	e28d1080 	add	r1, sp, #128	; 0x80
  455d28:	e5933000 	ldr	r3, [r3]
  455d2c:	e2822008 	add	r2, r2, #8	; 0x8
  455d30:	e58d2070 	str	r2, [sp, #112]
  455d34:	e3a0200e 	mov	r2, #14	; 0xe
  455d38:	e58d2084 	str	r2, [sp, #132]
  455d3c:	e58d308c 	str	r3, [sp, #140]
  455d40:	ebfff1e0 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455d44:	e1a0000a 	mov	r0, sl
  455d48:	ebfff116 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  455d4c:	e3a0300a 	mov	r3, #10	; 0xa
  455d50:	e58d3074 	str	r3, [sp, #116]
  455d54:	ebfcebf5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  455d58:	e1a0b000 	mov	fp, r0
  455d5c:	ebfcebf3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  455d60:	eb03aed9 	bl	5418cc <_ZNK12SoundManager11getPlaylistEv>
  455d64:	e59d2004 	ldr	r2, [sp, #4]
  455d68:	e1a01000 	mov	r1, r0
  455d6c:	e1a0000b 	mov	r0, fp
  455d70:	eb03aed7 	bl	5418d4 <_ZNK12SoundManager15getPlaylistNameEiPc>
  455d74:	e59d1004 	ldr	r1, [sp, #4]
  455d78:	e28a000c 	add	r0, sl, #12	; 0xc
  455d7c:	ebfe80bd 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  455d80:	e1a0100a 	mov	r1, sl
  455d84:	e1a00005 	mov	r0, r5
  455d88:	ebfff1ce 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455d8c:	e1a0000a 	mov	r0, sl
  455d90:	ebfff12e 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  455d94:	e3a03008 	mov	r3, #8	; 0x8
  455d98:	e58d3064 	str	r3, [sp, #100]
  455d9c:	e59f3048 	ldr	r3, [pc, #72]	; 455dec <_ZN11Preferences13SampleAndSaveEPKc+0x314>
  455da0:	e58d9060 	str	r9, [sp, #96]
  455da4:	e7943003 	ldr	r3, [r4, r3]
  455da8:	e5939000 	ldr	r9, [r3]
  455dac:	e3590000 	cmp	r9, #0	; 0x0
  455db0:	da000026 	ble	455e50 <_ZN11Preferences13SampleAndSaveEPKc+0x378>
  455db4:	e59f3034 	ldr	r3, [pc, #52]	; 455df0 <_ZN11Preferences13SampleAndSaveEPKc+0x318>
  455db8:	e28d2060 	add	r2, sp, #96	; 0x60
  455dbc:	e3a0a000 	mov	sl, #0	; 0x0
  455dc0:	e58d2004 	str	r2, [sp, #4]
  455dc4:	e794b003 	ldr	fp, [r4, r3]
  455dc8:	ea000013 	b	455e1c <_ZN11Preferences13SampleAndSaveEPKc+0x344>
  455dcc:	42c80000 	.word	0x42c80000
  455dd0:	00a2f9b8 	.word	0x00a2f9b8
  455dd4:	00004038 	.word	0x00004038
  455dd8:	000009d8 	.word	0x000009d8
  455ddc:	000047e0 	.word	0x000047e0
  455de0:	00003e40 	.word	0x00003e40
  455de4:	000027c8 	.word	0x000027c8
  455de8:	00003750 	.word	0x00003750
  455dec:	000024b8 	.word	0x000024b8
  455df0:	00001670 	.word	0x00001670
  455df4:	0000216c 	.word	0x0000216c
  455df8:	00004564 	.word	0x00004564
  455dfc:	00002fb4 	.word	0x00002fb4
  455e00:	0000421c 	.word	0x0000421c
  455e04:	00001214 	.word	0x00001214
  455e08:	00000a78 	.word	0x00000a78
  455e0c:	00003058 	.word	0x00003058
  455e10:	e28aa001 	add	sl, sl, #1	; 0x1
  455e14:	e15a0009 	cmp	sl, r9
  455e18:	0a00000c 	beq	455e50 <_ZN11Preferences13SampleAndSaveEPKc+0x378>
  455e1c:	e1a0000b 	mov	r0, fp
  455e20:	e1a0100a 	mov	r1, sl
  455e24:	eb002163 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  455e28:	e5903024 	ldr	r3, [r0, #36]
  455e2c:	e3130002 	tst	r3, #2	; 0x2
  455e30:	0afffff6 	beq	455e10 <_ZN11Preferences13SampleAndSaveEPKc+0x338>
  455e34:	e58da06c 	str	sl, [sp, #108]
  455e38:	e1a00005 	mov	r0, r5
  455e3c:	e59d1004 	ldr	r1, [sp, #4]
  455e40:	e28aa001 	add	sl, sl, #1	; 0x1
  455e44:	ebfff19f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455e48:	e15a0009 	cmp	sl, r9
  455e4c:	1afffff2 	bne	455e1c <_ZN11Preferences13SampleAndSaveEPKc+0x344>
  455e50:	e51fb064 	ldr	fp, [pc, #-100]	; 455df4 <_ZN11Preferences13SampleAndSaveEPKc+0x31c>
  455e54:	e3a0300b 	mov	r3, #11	; 0xb
  455e58:	e58d3054 	str	r3, [sp, #84]
  455e5c:	e28d9050 	add	r9, sp, #80	; 0x50
  455e60:	e3a0a001 	mov	sl, #1	; 0x1
  455e64:	e794b00b 	ldr	fp, [r4, fp]
  455e68:	e28bb008 	add	fp, fp, #8	; 0x8
  455e6c:	e58db050 	str	fp, [sp, #80]
  455e70:	ebfceae5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  455e74:	e1a01009 	mov	r1, r9
  455e78:	e5d030ca 	ldrb	r3, [r0, #202]
  455e7c:	e1a00005 	mov	r0, r5
  455e80:	e5cd305c 	strb	r3, [sp, #92]
  455e84:	ebfff18f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455e88:	e3a0300c 	mov	r3, #12	; 0xc
  455e8c:	e58d3054 	str	r3, [sp, #84]
  455e90:	ebfceadd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  455e94:	e1a01009 	mov	r1, r9
  455e98:	e5d030cb 	ldrb	r3, [r0, #203]
  455e9c:	e1a00005 	mov	r0, r5
  455ea0:	e5cd305c 	strb	r3, [sp, #92]
  455ea4:	ebfff187 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455ea8:	e3a0300d 	mov	r3, #13	; 0xd
  455eac:	e58d3054 	str	r3, [sp, #84]
  455eb0:	ebfcead5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  455eb4:	e1a01009 	mov	r1, r9
  455eb8:	e5d030cc 	ldrb	r3, [r0, #204]
  455ebc:	e1a00005 	mov	r0, r5
  455ec0:	e5cd305c 	strb	r3, [sp, #92]
  455ec4:	ebfff17f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455ec8:	e51f30d8 	ldr	r3, [pc, #-216]	; 455df8 <_ZN11Preferences13SampleAndSaveEPKc+0x320>
  455ecc:	e3a02009 	mov	r2, #9	; 0x9
  455ed0:	e58d2044 	str	r2, [sp, #68]
  455ed4:	e7943003 	ldr	r3, [r4, r3]
  455ed8:	e2833008 	add	r3, r3, #8	; 0x8
  455edc:	e58d3040 	str	r3, [sp, #64]
  455ee0:	eb002bed 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  455ee4:	e28d1040 	add	r1, sp, #64	; 0x40
  455ee8:	e5903000 	ldr	r3, [r0]
  455eec:	e1a00005 	mov	r0, r5
  455ef0:	e003300a 	and	r3, r3, sl
  455ef4:	e5cd304c 	strb	r3, [sp, #76]
  455ef8:	ebfff172 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455efc:	e59d300c 	ldr	r3, [sp, #12]
  455f00:	e28d1030 	add	r1, sp, #48	; 0x30
  455f04:	e1a00005 	mov	r0, r5
  455f08:	e3a02012 	mov	r2, #18	; 0x12
  455f0c:	e58d2034 	str	r2, [sp, #52]
  455f10:	e7949003 	ldr	r9, [r4, r3]
  455f14:	e51f3120 	ldr	r3, [pc, #-288]	; 455dfc <_ZN11Preferences13SampleAndSaveEPKc+0x324>
  455f18:	e2899008 	add	r9, r9, #8	; 0x8
  455f1c:	e58d9030 	str	r9, [sp, #48]
  455f20:	e7943003 	ldr	r3, [r4, r3]
  455f24:	e5933000 	ldr	r3, [r3]
  455f28:	e58d303c 	str	r3, [sp, #60]
  455f2c:	ebfff165 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455f30:	e51f3138 	ldr	r3, [pc, #-312]	; 455e00 <_ZN11Preferences13SampleAndSaveEPKc+0x328>
  455f34:	e28d1020 	add	r1, sp, #32	; 0x20
  455f38:	e1a00005 	mov	r0, r5
  455f3c:	e3a0c013 	mov	ip, #19	; 0x13
  455f40:	e58db020 	str	fp, [sp, #32]
  455f44:	e7942003 	ldr	r2, [r4, r3]
  455f48:	e51f314c 	ldr	r3, [pc, #-332]	; 455e04 <_ZN11Preferences13SampleAndSaveEPKc+0x32c>
  455f4c:	e58dc024 	str	ip, [sp, #36]
  455f50:	e5d22000 	ldrb	r2, [r2]
  455f54:	e7943003 	ldr	r3, [r4, r3]
  455f58:	e5d33000 	ldrb	r3, [r3]
  455f5c:	e1823003 	orr	r3, r2, r3
  455f60:	e5cd302c 	strb	r3, [sp, #44]
  455f64:	ebfff157 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455f68:	e51f3168 	ldr	r3, [pc, #-360]	; 455e08 <_ZN11Preferences13SampleAndSaveEPKc+0x330>
  455f6c:	e28d1010 	add	r1, sp, #16	; 0x10
  455f70:	e1a00005 	mov	r0, r5
  455f74:	e3a02014 	mov	r2, #20	; 0x14
  455f78:	e58d9010 	str	r9, [sp, #16]
  455f7c:	e7943003 	ldr	r3, [r4, r3]
  455f80:	e58d2014 	str	r2, [sp, #20]
  455f84:	e5933000 	ldr	r3, [r3]
  455f88:	e58d301c 	str	r3, [sp, #28]
  455f8c:	ebfff14d 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455f90:	e1a01007 	mov	r1, r7
  455f94:	e1a00005 	mov	r0, r5
  455f98:	e3003bad 	movw	r3, #2989	; 0xbad
  455f9c:	e58d3094 	str	r3, [sp, #148]
  455fa0:	ebfff148 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  455fa4:	e3a01000 	mov	r1, #0	; 0x0
  455fa8:	e1a00005 	mov	r0, r5
  455fac:	ebfff143 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  455fb0:	e1a00006 	mov	r0, r6
  455fb4:	eb037f77 	bl	535d98 <_ZN10FileStream5CloseEv>
  455fb8:	e51f21b4 	ldr	r2, [pc, #-436]	; 455e0c <_ZN11Preferences13SampleAndSaveEPKc+0x334>
  455fbc:	e59d1008 	ldr	r1, [sp, #8]
  455fc0:	e7942002 	ldr	r2, [r4, r2]
  455fc4:	e7943001 	ldr	r3, [r4, r1]
  455fc8:	e2822008 	add	r2, r2, #8	; 0x8
  455fcc:	e58d20a0 	str	r2, [sp, #160]
  455fd0:	e2833008 	add	r3, r3, #8	; 0x8
  455fd4:	e58d3090 	str	r3, [sp, #144]
  455fd8:	e58d3010 	str	r3, [sp, #16]
  455fdc:	e58d3020 	str	r3, [sp, #32]
  455fe0:	e58d3030 	str	r3, [sp, #48]
  455fe4:	e58d3040 	str	r3, [sp, #64]
  455fe8:	e58d3050 	str	r3, [sp, #80]
  455fec:	e58d3060 	str	r3, [sp, #96]
  455ff0:	e58d3080 	str	r3, [sp, #128]
  455ff4:	eafffeca 	b	455b24 <_ZN11Preferences13SampleAndSaveEPKc+0x4c>
  455ff8:	ebfc6a8b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
