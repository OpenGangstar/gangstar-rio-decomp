/* _ZN22RandomEncountersTweaksC1Ev
 * RandomEncountersTweaks::RandomEncountersTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2684
 * Address: 0x00480c24  Size: 0x600
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncountersTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2684
 * Status: analysis listing
 */

00480c24 <_ZN22RandomEncountersTweaksC1Ev>:
  480c24:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  480c28:	e59f4578 	ldr	r4, [pc, #1400]	; 4811a8 <_ZN22RandomEncountersTweaksC1Ev+0x584>
  480c2c:	e59f2578 	ldr	r2, [pc, #1400]	; 4811ac <_ZN22RandomEncountersTweaksC1Ev+0x588>
  480c30:	e3073abc 	movw	r3, #31420	; 0x7abc
  480c34:	e08f4004 	add	r4, pc, r4
  480c38:	e24ddf4d 	sub	sp, sp, #308	; 0x134
  480c3c:	e3403001 	movt	r3, #1	; 0x1
  480c40:	e1a06000 	mov	r6, r0
  480c44:	e7942002 	ldr	r2, [r4, r2]
  480c48:	e2801060 	add	r1, r0, #96	; 0x60
  480c4c:	e58d1038 	str	r1, [sp, #56]
  480c50:	e2801064 	add	r1, r0, #100	; 0x64
  480c54:	e58d1034 	str	r1, [sp, #52]
  480c58:	e2801068 	add	r1, r0, #104	; 0x68
  480c5c:	e5922000 	ldr	r2, [r2]
  480c60:	e3a08000 	mov	r8, #0	; 0x0
  480c64:	e58d1030 	str	r1, [sp, #48]
  480c68:	e280106c 	add	r1, r0, #108	; 0x6c
  480c6c:	e58d102c 	str	r1, [sp, #44]
  480c70:	e2801070 	add	r1, r0, #112	; 0x70
  480c74:	e58d1028 	str	r1, [sp, #40]
  480c78:	e2801074 	add	r1, r0, #116	; 0x74
  480c7c:	e58d1024 	str	r1, [sp, #36]
  480c80:	e2801078 	add	r1, r0, #120	; 0x78
  480c84:	e58d1020 	str	r1, [sp, #32]
  480c88:	e28d1044 	add	r1, sp, #68	; 0x44
  480c8c:	e58d1008 	str	r1, [sp, #8]
  480c90:	e1a09006 	mov	r9, r6
  480c94:	e792a003 	ldr	sl, [r2, r3]
  480c98:	eb123745 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  480c9c:	e59f350c 	ldr	r3, [pc, #1292]	; 4811b0 <_ZN22RandomEncountersTweaksC1Ev+0x58c>
  480ca0:	e3e0c000 	mvn	ip, #0	; 0x0
  480ca4:	e59f7508 	ldr	r7, [pc, #1288]	; 4811b4 <_ZN22RandomEncountersTweaksC1Ev+0x590>
  480ca8:	e28d2f4b 	add	r2, sp, #300	; 0x12c
  480cac:	e5c6805c 	strb	r8, [r6, #92]
  480cb0:	e1a05008 	mov	r5, r8
  480cb4:	e7943003 	ldr	r3, [r4, r3]
  480cb8:	e08f7007 	add	r7, pc, r7
  480cbc:	e586a054 	str	sl, [r6, #84]
  480cc0:	e1a01007 	mov	r1, r7
  480cc4:	e2833008 	add	r3, r3, #8	; 0x8
  480cc8:	e59d0038 	ldr	r0, [sp, #56]
  480ccc:	e586c058 	str	ip, [r6, #88]
  480cd0:	e5863000 	str	r3, [r6]
  480cd4:	e5c6805d 	strb	r8, [r6, #93]
  480cd8:	eb1fb70f 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480cdc:	e1a01007 	mov	r1, r7
  480ce0:	e28d2f4a 	add	r2, sp, #296	; 0x128
  480ce4:	e59d0034 	ldr	r0, [sp, #52]
  480ce8:	eb1fb70b 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480cec:	e1a01007 	mov	r1, r7
  480cf0:	e28d2f49 	add	r2, sp, #292	; 0x124
  480cf4:	e59d0030 	ldr	r0, [sp, #48]
  480cf8:	eb1fb707 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480cfc:	e1a01007 	mov	r1, r7
  480d00:	e28d2e12 	add	r2, sp, #288	; 0x120
  480d04:	e59d002c 	ldr	r0, [sp, #44]
  480d08:	eb1fb703 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480d0c:	e1a01007 	mov	r1, r7
  480d10:	e28d2f47 	add	r2, sp, #284	; 0x11c
  480d14:	e59d0028 	ldr	r0, [sp, #40]
  480d18:	eb1fb6ff 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480d1c:	e1a01007 	mov	r1, r7
  480d20:	e28d2f46 	add	r2, sp, #280	; 0x118
  480d24:	e59d0024 	ldr	r0, [sp, #36]
  480d28:	eb1fb6fb 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480d2c:	e1a01007 	mov	r1, r7
  480d30:	e28d2f45 	add	r2, sp, #276	; 0x114
  480d34:	e59d0020 	ldr	r0, [sp, #32]
  480d38:	eb1fb6f7 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480d3c:	e59f1474 	ldr	r1, [pc, #1140]	; 4811b8 <_ZN22RandomEncountersTweaksC1Ev+0x594>
  480d40:	e586807c 	str	r8, [r6, #124]
  480d44:	e3a02010 	mov	r2, #16	; 0x10
  480d48:	e08f1001 	add	r1, pc, r1
  480d4c:	e2860040 	add	r0, r6, #64	; 0x40
  480d50:	eb1fbc0c 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  480d54:	e59f3460 	ldr	r3, [pc, #1120]	; 4811bc <_ZN22RandomEncountersTweaksC1Ev+0x598>
  480d58:	e59f1460 	ldr	r1, [pc, #1120]	; 4811c0 <_ZN22RandomEncountersTweaksC1Ev+0x59c>
  480d5c:	e1a00006 	mov	r0, r6
  480d60:	e59fa45c 	ldr	sl, [pc, #1116]	; 4811c4 <_ZN22RandomEncountersTweaksC1Ev+0x5a0>
  480d64:	e7942003 	ldr	r2, [r4, r3]
  480d68:	e08f1001 	add	r1, pc, r1
  480d6c:	ebfc2b08 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  480d70:	e59f3450 	ldr	r3, [pc, #1104]	; 4811c8 <_ZN22RandomEncountersTweaksC1Ev+0x5a4>
  480d74:	e59f1450 	ldr	r1, [pc, #1104]	; 4811cc <_ZN22RandomEncountersTweaksC1Ev+0x5a8>
  480d78:	e1a00006 	mov	r0, r6
  480d7c:	e59f844c 	ldr	r8, [pc, #1100]	; 4811d0 <_ZN22RandomEncountersTweaksC1Ev+0x5ac>
  480d80:	e7942003 	ldr	r2, [r4, r3]
  480d84:	e08f1001 	add	r1, pc, r1
  480d88:	ebfc2b01 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  480d8c:	e59f3440 	ldr	r3, [pc, #1088]	; 4811d4 <_ZN22RandomEncountersTweaksC1Ev+0x5b0>
  480d90:	e59f2440 	ldr	r2, [pc, #1088]	; 4811d8 <_ZN22RandomEncountersTweaksC1Ev+0x5b4>
  480d94:	e1a00006 	mov	r0, r6
  480d98:	e59f143c 	ldr	r1, [pc, #1084]	; 4811dc <_ZN22RandomEncountersTweaksC1Ev+0x5b8>
  480d9c:	e59fb43c 	ldr	fp, [pc, #1084]	; 4811e0 <_ZN22RandomEncountersTweaksC1Ev+0x5bc>
  480da0:	e58d201c 	str	r2, [sp, #28]
  480da4:	e08f1001 	add	r1, pc, r1
  480da8:	e7942003 	ldr	r2, [r4, r3]
  480dac:	ebfc2af8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  480db0:	e59f342c 	ldr	r3, [pc, #1068]	; 4811e4 <_ZN22RandomEncountersTweaksC1Ev+0x5c0>
  480db4:	e59f142c 	ldr	r1, [pc, #1068]	; 4811e8 <_ZN22RandomEncountersTweaksC1Ev+0x5c4>
  480db8:	e1a00006 	mov	r0, r6
  480dbc:	e286205c 	add	r2, r6, #92	; 0x5c
  480dc0:	e08f1001 	add	r1, pc, r1
  480dc4:	e58d3018 	str	r3, [sp, #24]
  480dc8:	ebfc2af1 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  480dcc:	e59f3418 	ldr	r3, [pc, #1048]	; 4811ec <_ZN22RandomEncountersTweaksC1Ev+0x5c8>
  480dd0:	e59f1418 	ldr	r1, [pc, #1048]	; 4811f0 <_ZN22RandomEncountersTweaksC1Ev+0x5cc>
  480dd4:	e1a00006 	mov	r0, r6
  480dd8:	e286205d 	add	r2, r6, #93	; 0x5d
  480ddc:	e08f1001 	add	r1, pc, r1
  480de0:	e58d3010 	str	r3, [sp, #16]
  480de4:	ebfc2aea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  480de8:	e59d0008 	ldr	r0, [sp, #8]
  480dec:	eb007bf6 	bl	49fdcc <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x232c>
  480df0:	e59f33fc 	ldr	r3, [pc, #1020]	; 4811f4 <_ZN22RandomEncountersTweaksC1Ev+0x5d0>
  480df4:	e794600a 	ldr	r6, [r4, sl]
  480df8:	e08f3003 	add	r3, pc, r3
  480dfc:	e58d300c 	str	r3, [sp, #12]
  480e00:	e59f33f0 	ldr	r3, [pc, #1008]	; 4811f8 <_ZN22RandomEncountersTweaksC1Ev+0x5d4>
  480e04:	e59f13f0 	ldr	r1, [pc, #1008]	; 4811fc <_ZN22RandomEncountersTweaksC1Ev+0x5d8>
  480e08:	e08f3003 	add	r3, pc, r3
  480e0c:	e58d3014 	str	r3, [sp, #20]
  480e10:	e5963000 	ldr	r3, [r6]
  480e14:	e58d103c 	str	r1, [sp, #60]
  480e18:	e3130001 	tst	r3, #1	; 0x1
  480e1c:	0a000030 	beq	480ee4 <_ZN22RandomEncountersTweaksC1Ev+0x2c0>
  480e20:	e7947008 	ldr	r7, [r4, r8]
  480e24:	e5973008 	ldr	r3, [r7, #8]
  480e28:	e1550003 	cmp	r5, r3
  480e2c:	aa00003f 	bge	480f30 <_ZN22RandomEncountersTweaksC1Ev+0x30c>
  480e30:	e794600a 	ldr	r6, [r4, sl]
  480e34:	e5963000 	ldr	r3, [r6]
  480e38:	e3130001 	tst	r3, #1	; 0x1
  480e3c:	0a0000a8 	beq	4810e4 <_ZN22RandomEncountersTweaksC1Ev+0x4c0>
  480e40:	e7943008 	ldr	r3, [r4, r8]
  480e44:	e5933014 	ldr	r3, [r3, #20]
  480e48:	e0833285 	add	r3, r3, r5, lsl #5
  480e4c:	e593601c 	ldr	r6, [r3, #28]
  480e50:	e3760001 	cmn	r6, #1	; 0x1
  480e54:	0a00001d 	beq	480ed0 <_ZN22RandomEncountersTweaksC1Ev+0x2ac>
  480e58:	e59d1008 	ldr	r1, [sp, #8]
  480e5c:	e2810008 	add	r0, r1, #8	; 0x8
  480e60:	e1a01005 	mov	r1, r5
  480e64:	eb1f931e 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  480e68:	e3a02001 	mov	r2, #1	; 0x1
  480e6c:	e59d100c 	ldr	r1, [sp, #12]
  480e70:	e1a07000 	mov	r7, r0
  480e74:	eb1f95d7 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  480e78:	e59d2010 	ldr	r2, [sp, #16]
  480e7c:	e7943002 	ldr	r3, [r4, r2]
  480e80:	e5932000 	ldr	r2, [r3]
  480e84:	e3120001 	tst	r2, #1	; 0x1
  480e88:	0a0000a4 	beq	481120 <_ZN22RandomEncountersTweaksC1Ev+0x4fc>
  480e8c:	e1a01006 	mov	r1, r6
  480e90:	e794000b 	ldr	r0, [r4, fp]
  480e94:	eb03685d 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  480e98:	e2506000 	subs	r6, r0, #0	; 0x0
  480e9c:	0a0000b7 	beq	481180 <_ZN22RandomEncountersTweaksC1Ev+0x55c>
  480ea0:	ebfbbdaf 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  480ea4:	e1a01006 	mov	r1, r6
  480ea8:	e1a02000 	mov	r2, r0
  480eac:	e1a00007 	mov	r0, r7
  480eb0:	eb1f95c8 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  480eb4:	e1a00007 	mov	r0, r7
  480eb8:	e59d1014 	ldr	r1, [sp, #20]
  480ebc:	e3a02001 	mov	r2, #1	; 0x1
  480ec0:	eb1f95c4 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  480ec4:	e5993058 	ldr	r3, [r9, #88]
  480ec8:	e3730001 	cmn	r3, #1	; 0x1
  480ecc:	05895058 	streq	r5, [r9, #88]
  480ed0:	e794600a 	ldr	r6, [r4, sl]
  480ed4:	e2855001 	add	r5, r5, #1	; 0x1
  480ed8:	e5963000 	ldr	r3, [r6]
  480edc:	e3130001 	tst	r3, #1	; 0x1
  480ee0:	1affffce 	bne	480e20 <_ZN22RandomEncountersTweaksC1Ev+0x1fc>
  480ee4:	e1a00006 	mov	r0, r6
  480ee8:	ebfbbff2 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  480eec:	e3500000 	cmp	r0, #0	; 0x0
  480ef0:	0affffca 	beq	480e20 <_ZN22RandomEncountersTweaksC1Ev+0x1fc>
  480ef4:	e7947008 	ldr	r7, [r4, r8]
  480ef8:	e1a00007 	mov	r0, r7
  480efc:	eb0001f1 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  480f00:	e1a00006 	mov	r0, r6
  480f04:	ebfbc099 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  480f08:	e59d201c 	ldr	r2, [sp, #28]
  480f0c:	e59d3018 	ldr	r3, [sp, #24]
  480f10:	e1a00007 	mov	r0, r7
  480f14:	e7941002 	ldr	r1, [r4, r2]
  480f18:	e7942003 	ldr	r2, [r4, r3]
  480f1c:	ebfbbebf 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  480f20:	e7947008 	ldr	r7, [r4, r8]
  480f24:	e5973008 	ldr	r3, [r7, #8]
  480f28:	e1550003 	cmp	r5, r3
  480f2c:	baffffbf 	blt	480e30 <_ZN22RandomEncountersTweaksC1Ev+0x20c>
  480f30:	e59f42c8 	ldr	r4, [pc, #712]	; 481200 <_ZN22RandomEncountersTweaksC1Ev+0x5dc>
  480f34:	e2892058 	add	r2, r9, #88	; 0x58
  480f38:	e1a00009 	mov	r0, r9
  480f3c:	e1a06009 	mov	r6, r9
  480f40:	e08f4004 	add	r4, pc, r4
  480f44:	e28dbc01 	add	fp, sp, #256	; 0x100
  480f48:	e1a01004 	mov	r1, r4
  480f4c:	e2899008 	add	r9, r9, #8	; 0x8
  480f50:	ebfc29f6 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  480f54:	e59d2008 	ldr	r2, [sp, #8]
  480f58:	e28d0f41 	add	r0, sp, #260	; 0x104
  480f5c:	e1a0a009 	mov	sl, r9
  480f60:	e282100c 	add	r1, r2, #12	; 0xc
  480f64:	eb1fa86b 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  480f68:	e59d3104 	ldr	r3, [sp, #260]
  480f6c:	e1a01004 	mov	r1, r4
  480f70:	e1a0000b 	mov	r0, fp
  480f74:	e28d2e11 	add	r2, sp, #272	; 0x110
  480f78:	e58d300c 	str	r3, [sp, #12]
  480f7c:	eb1fb666 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  480f80:	e596400c 	ldr	r4, [r6, #12]
  480f84:	e3540000 	cmp	r4, #0	; 0x0
  480f88:	0a000011 	beq	480fd4 <_ZN22RandomEncountersTweaksC1Ev+0x3b0>
  480f8c:	e59d8100 	ldr	r8, [sp, #256]
  480f90:	e518700c 	ldr	r7, [r8, #-12]
  480f94:	e5943010 	ldr	r3, [r4, #16]
  480f98:	e1a01008 	mov	r1, r8
  480f9c:	e1a00003 	mov	r0, r3
  480fa0:	e513500c 	ldr	r5, [r3, #-12]
  480fa4:	e1570005 	cmp	r7, r5
  480fa8:	31a02007 	movcc	r2, r7
  480fac:	21a02005 	movcs	r2, r5
  480fb0:	ebfbbf57 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  480fb4:	e3500000 	cmp	r0, #0	; 0x0
  480fb8:	00670005 	rsbeq	r0, r7, r5
  480fbc:	e3500000 	cmp	r0, #0	; 0x0
  480fc0:	a1a0a004 	movge	sl, r4
  480fc4:	b594400c 	ldrlt	r4, [r4, #12]
  480fc8:	a5944008 	ldrge	r4, [r4, #8]
  480fcc:	e3540000 	cmp	r4, #0	; 0x0
  480fd0:	1affffef 	bne	480f94 <_ZN22RandomEncountersTweaksC1Ev+0x370>
  480fd4:	e159000a 	cmp	r9, sl
  480fd8:	0a000070 	beq	4811a0 <_ZN22RandomEncountersTweaksC1Ev+0x57c>
  480fdc:	e1a0000b 	mov	r0, fp
  480fe0:	e28a1010 	add	r1, sl, #16	; 0x10
  480fe4:	eb1fb4fe 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  480fe8:	e3500000 	cmp	r0, #0	; 0x0
  480fec:	ba00006b 	blt	4811a0 <_ZN22RandomEncountersTweaksC1Ev+0x57c>
  480ff0:	e59d0100 	ldr	r0, [sp, #256]
  480ff4:	e28d1f43 	add	r1, sp, #268	; 0x10c
  480ff8:	e240000c 	sub	r0, r0, #12	; 0xc
  480ffc:	eb1fb3dd 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  481000:	e159000a 	cmp	r9, sl
  481004:	0a00000a 	beq	481034 <_ZN22RandomEncountersTweaksC1Ev+0x410>
  481008:	e59d000c 	ldr	r0, [sp, #12]
  48100c:	ebfbbd54 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  481010:	e59d100c 	ldr	r1, [sp, #12]
  481014:	e1a02000 	mov	r2, r0
  481018:	e28a001c 	add	r0, sl, #28	; 0x1c
  48101c:	eb1fbb59 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  481020:	e59f11dc 	ldr	r1, [pc, #476]	; 481204 <_ZN22RandomEncountersTweaksC1Ev+0x5e0>
  481024:	e28a0020 	add	r0, sl, #32	; 0x20
  481028:	e3a02000 	mov	r2, #0	; 0x0
  48102c:	e08f1001 	add	r1, pc, r1
  481030:	eb1fbb54 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  481034:	e59d0104 	ldr	r0, [sp, #260]
  481038:	e28d1f42 	add	r1, sp, #264	; 0x108
  48103c:	e240000c 	sub	r0, r0, #12	; 0xc
  481040:	eb1fb3cc 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  481044:	e59f11bc 	ldr	r1, [pc, #444]	; 481208 <_ZN22RandomEncountersTweaksC1Ev+0x5e4>
  481048:	e59d2038 	ldr	r2, [sp, #56]
  48104c:	e1a00006 	mov	r0, r6
  481050:	e08f1001 	add	r1, pc, r1
  481054:	ebfc2a1b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  481058:	e59f11ac 	ldr	r1, [pc, #428]	; 48120c <_ZN22RandomEncountersTweaksC1Ev+0x5e8>
  48105c:	e59d2034 	ldr	r2, [sp, #52]
  481060:	e1a00006 	mov	r0, r6
  481064:	e08f1001 	add	r1, pc, r1
  481068:	ebfc2a16 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  48106c:	e59f119c 	ldr	r1, [pc, #412]	; 481210 <_ZN22RandomEncountersTweaksC1Ev+0x5ec>
  481070:	e59d2030 	ldr	r2, [sp, #48]
  481074:	e1a00006 	mov	r0, r6
  481078:	e08f1001 	add	r1, pc, r1
  48107c:	ebfc2a11 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  481080:	e59f118c 	ldr	r1, [pc, #396]	; 481214 <_ZN22RandomEncountersTweaksC1Ev+0x5f0>
  481084:	e59d202c 	ldr	r2, [sp, #44]
  481088:	e1a00006 	mov	r0, r6
  48108c:	e08f1001 	add	r1, pc, r1
  481090:	ebfc2a0c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  481094:	e59f117c 	ldr	r1, [pc, #380]	; 481218 <_ZN22RandomEncountersTweaksC1Ev+0x5f4>
  481098:	e59d2028 	ldr	r2, [sp, #40]
  48109c:	e1a00006 	mov	r0, r6
  4810a0:	e08f1001 	add	r1, pc, r1
  4810a4:	ebfc2a07 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4810a8:	e59f116c 	ldr	r1, [pc, #364]	; 48121c <_ZN22RandomEncountersTweaksC1Ev+0x5f8>
  4810ac:	e59d2024 	ldr	r2, [sp, #36]
  4810b0:	e1a00006 	mov	r0, r6
  4810b4:	e08f1001 	add	r1, pc, r1
  4810b8:	ebfc2a02 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4810bc:	e59f115c 	ldr	r1, [pc, #348]	; 481220 <_ZN22RandomEncountersTweaksC1Ev+0x5fc>
  4810c0:	e59d2020 	ldr	r2, [sp, #32]
  4810c4:	e1a00006 	mov	r0, r6
  4810c8:	e08f1001 	add	r1, pc, r1
  4810cc:	ebfc29fd 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4810d0:	e59d0008 	ldr	r0, [sp, #8]
  4810d4:	eb1fa1e1 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  4810d8:	e1a00006 	mov	r0, r6
  4810dc:	e28ddf4d 	add	sp, sp, #308	; 0x134
  4810e0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4810e4:	e1a00006 	mov	r0, r6
  4810e8:	ebfbbf72 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4810ec:	e3500000 	cmp	r0, #0	; 0x0
  4810f0:	0affff52 	beq	480e40 <_ZN22RandomEncountersTweaksC1Ev+0x21c>
  4810f4:	e1a00007 	mov	r0, r7
  4810f8:	eb000172 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  4810fc:	e1a00006 	mov	r0, r6
  481100:	ebfbc01a 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  481104:	e59d201c 	ldr	r2, [sp, #28]
  481108:	e59d3018 	ldr	r3, [sp, #24]
  48110c:	e1a00007 	mov	r0, r7
  481110:	e7941002 	ldr	r1, [r4, r2]
  481114:	e7942003 	ldr	r2, [r4, r3]
  481118:	ebfbbe40 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  48111c:	eaffff47 	b	480e40 <_ZN22RandomEncountersTweaksC1Ev+0x21c>
  481120:	e1a00003 	mov	r0, r3
  481124:	e58d3000 	str	r3, [sp]
  481128:	ebfbbf62 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  48112c:	e3500000 	cmp	r0, #0	; 0x0
  481130:	0affff55 	beq	480e8c <_ZN22RandomEncountersTweaksC1Ev+0x268>
  481134:	e794200b 	ldr	r2, [r4, fp]
  481138:	e1a00002 	mov	r0, r2
  48113c:	e58d2004 	str	r2, [sp, #4]
  481140:	eb034026 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  481144:	e59d3000 	ldr	r3, [sp]
  481148:	e1a00003 	mov	r0, r3
  48114c:	ebfbc007 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  481150:	e59d303c 	ldr	r3, [sp, #60]
  481154:	e59d2004 	ldr	r2, [sp, #4]
  481158:	e7941003 	ldr	r1, [r4, r3]
  48115c:	e1a00002 	mov	r0, r2
  481160:	e59d3018 	ldr	r3, [sp, #24]
  481164:	e7942003 	ldr	r2, [r4, r3]
  481168:	ebfbbe2c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  48116c:	e1a01006 	mov	r1, r6
  481170:	e794000b 	ldr	r0, [r4, fp]
  481174:	eb0367a5 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  481178:	e2506000 	subs	r6, r0, #0	; 0x0
  48117c:	1affff47 	bne	480ea0 <_ZN22RandomEncountersTweaksC1Ev+0x27c>
  481180:	e5973000 	ldr	r3, [r7]
  481184:	e513300c 	ldr	r3, [r3, #-12]
  481188:	e0873003 	add	r3, r7, r3
  48118c:	e1a00003 	mov	r0, r3
  481190:	e5931014 	ldr	r1, [r3, #20]
  481194:	e3811001 	orr	r1, r1, #1	; 0x1
  481198:	eb1f1d7d 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  48119c:	eaffff44 	b	480eb4 <_ZN22RandomEncountersTweaksC1Ev+0x290>
  4811a0:	e1a0a009 	mov	sl, r9
  4811a4:	eaffff91 	b	480ff0 <_ZN22RandomEncountersTweaksC1Ev+0x3cc>
  4811a8:	00a04870 	.word	0x00a04870
  4811ac:	000047e0 	.word	0x000047e0
  4811b0:	00002f6c 	.word	0x00002f6c
  4811b4:	008adb80 	.word	0x008adb80
  4811b8:	008aae50 	.word	0x008aae50
  4811bc:	00001f98 	.word	0x00001f98
  4811c0:	008b7c44 	.word	0x008b7c44
  4811c4:	000016dc 	.word	0x000016dc
  4811c8:	00000834 	.word	0x00000834
  4811cc:	008b7c40 	.word	0x008b7c40
  4811d0:	00003804 	.word	0x00003804
  4811d4:	00003954 	.word	0x00003954
  4811d8:	0000265c 	.word	0x0000265c
  4811dc:	008b7c30 	.word	0x008b7c30
  4811e0:	00000e9c 	.word	0x00000e9c
  4811e4:	00001838 	.word	0x00001838
  4811e8:	008b7c20 	.word	0x008b7c20
  4811ec:	00001684 	.word	0x00001684
  4811f0:	008b7c14 	.word	0x008b7c14
  4811f4:	00926c04 	.word	0x00926c04
  4811f8:	008d0ae8 	.word	0x008d0ae8
  4811fc:	00004830 	.word	0x00004830
  481200:	008b7ad4 	.word	0x008b7ad4
  481204:	008f34b8 	.word	0x008f34b8
  481208:	008b79d0 	.word	0x008b79d0
  48120c:	008b79cc 	.word	0x008b79cc
  481210:	008b79c8 	.word	0x008b79c8
  481214:	008b79c4 	.word	0x008b79c4
  481218:	008b79c8 	.word	0x008b79c8
  48121c:	008b79cc 	.word	0x008b79cc
  481220:	008b79d0 	.word	0x008b79d0
