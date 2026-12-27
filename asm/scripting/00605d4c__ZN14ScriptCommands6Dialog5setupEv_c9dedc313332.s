/* _ZN14ScriptCommands6Dialog5setupEv
 * ScriptCommands::Dialog::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7302
 * Address: 0x00605d4c  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7302
 * Status: analysis listing
 */

00605d4c <_ZN14ScriptCommands6Dialog5setupEv>:
  605d4c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  605d50:	e24dd044 	sub	sp, sp, #68	; 0x44
  605d54:	e1a04000 	mov	r4, r0
  605d58:	eb00018d 	bl	606394 <_ZN14ScriptCommands6Dialog3endEv>
  605d5c:	ebf62baf 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605d60:	ebfd47d2 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  605d64:	e3500000 	cmp	r0, #0	; 0x0
  605d68:	0a000002 	beq	605d78 <_ZN14ScriptCommands6Dialog5setupEv+0x2c>
  605d6c:	ebf62bab 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605d70:	ebfd47ce 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  605d74:	eb000186 	bl	606394 <_ZN14ScriptCommands6Dialog3endEv>
  605d78:	ebf62ba8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605d7c:	e594301c 	ldr	r3, [r4, #28]
  605d80:	e5d33000 	ldrb	r3, [r3]
  605d84:	e3530000 	cmp	r3, #0	; 0x0
  605d88:	03e07001 	mvneq	r7, #1	; 0x1
  605d8c:	01a05003 	moveq	r5, r3
  605d90:	e1a06000 	mov	r6, r0
  605d94:	0a00000e 	beq	605dd4 <_ZN14ScriptCommands6Dialog5setupEv+0x88>
  605d98:	e284101c 	add	r1, r4, #28	; 0x1c
  605d9c:	e5940004 	ldr	r0, [r4, #4]
  605da0:	ebf9f335 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  605da4:	e5903000 	ldr	r3, [r0]
  605da8:	e1a05000 	mov	r5, r0
  605dac:	e1a0e00f 	mov	lr, pc
  605db0:	e593f098 	ldr	pc, [r3, #152]
  605db4:	e3500000 	cmp	r0, #0	; 0x0
  605db8:	0a000001 	beq	605dc4 <_ZN14ScriptCommands6Dialog5setupEv+0x78>
  605dbc:	e28dd044 	add	sp, sp, #68	; 0x44
  605dc0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  605dc4:	e1a00005 	mov	r0, r5
  605dc8:	ebfdeca3 	bl	58105c <_ZNK9Character12getNameStrIDEv>
  605dcc:	e1a03005 	mov	r3, r5
  605dd0:	e1a07000 	mov	r7, r0
  605dd4:	e5942004 	ldr	r2, [r4, #4]
  605dd8:	e1a00006 	mov	r0, r6
  605ddc:	e1a01004 	mov	r1, r4
  605de0:	e5823018 	str	r3, [r2, #24]
  605de4:	ebfd47b3 	bl	557cb8 <_ZN13ScriptManager16setCurrentDialogEP14IScriptCommand>
  605de8:	ebf62b07 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605dec:	e5903008 	ldr	r3, [r0, #8]
  605df0:	e3530000 	cmp	r3, #0	; 0x0
  605df4:	0a00003a 	beq	605ee4 <_ZN14ScriptCommands6Dialog5setupEv+0x198>
  605df8:	ebf62b88 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605dfc:	ebfd42c2 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  605e00:	e3500000 	cmp	r0, #0	; 0x0
  605e04:	0a000036 	beq	605ee4 <_ZN14ScriptCommands6Dialog5setupEv+0x198>
  605e08:	ebf62aff 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605e0c:	e5941028 	ldr	r1, [r4, #40]
  605e10:	e5900008 	ldr	r0, [r0, #8]
  605e14:	ebfee600 	bl	5bf61c <_ZN15CinematicLayout9setDialogEi>
  605e18:	ebf62afb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605e1c:	e5903008 	ldr	r3, [r0, #8]
  605e20:	e3530000 	cmp	r3, #0	; 0x0
  605e24:	0a000003 	beq	605e38 <_ZN14ScriptCommands6Dialog5setupEv+0xec>
  605e28:	ebf62af7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605e2c:	e1a01007 	mov	r1, r7
  605e30:	e5900008 	ldr	r0, [r0, #8]
  605e34:	ebfee5aa 	bl	5bf4e4 <_ZN15CinematicLayout7setNameEi>
  605e38:	e594302c 	ldr	r3, [r4, #44]
  605e3c:	e1a00004 	mov	r0, r4
  605e40:	e5941028 	ldr	r1, [r4, #40]
  605e44:	e5843030 	str	r3, [r4, #48]
  605e48:	eb0001b6 	bl	606528 <_ZN14ScriptCommands6Dialog15computeTextTimeEi>
  605e4c:	e3550000 	cmp	r5, #0	; 0x0
  605e50:	e3a03000 	mov	r3, #0	; 0x0
  605e54:	e5843060 	str	r3, [r4, #96]
  605e58:	0a000018 	beq	605ec0 <_ZN14ScriptCommands6Dialog5setupEv+0x174>
  605e5c:	e1a00005 	mov	r0, r5
  605e60:	ebfdf86c 	bl	584018 <_ZN9Character21removeRandomAnimationEv>
  605e64:	e5941020 	ldr	r1, [r4, #32]
  605e68:	e3710001 	cmn	r1, #1	; 0x1
  605e6c:	0a000013 	beq	605ec0 <_ZN14ScriptCommands6Dialog5setupEv+0x174>
  605e70:	e30038b8 	movw	r3, #2232	; 0x8b8
  605e74:	e18320d5 	ldrd	r2, [r3, r5]
  605e78:	e2020001 	and	r0, r2, #1	; 0x1
  605e7c:	e3500000 	cmp	r0, #0	; 0x0
  605e80:	1a00000e 	bne	605ec0 <_ZN14ScriptCommands6Dialog5setupEv+0x174>
  605e84:	e5950884 	ldr	r0, [r5, #2180]
  605e88:	e3500000 	cmp	r0, #0	; 0x0
  605e8c:	0a000005 	beq	605ea8 <_ZN14ScriptCommands6Dialog5setupEv+0x15c>
  605e90:	e3a08c01 	mov	r8, #256	; 0x100
  605e94:	e3a09000 	mov	r9, #0	; 0x0
  605e98:	e0026008 	and	r6, r2, r8
  605e9c:	e0037009 	and	r7, r3, r9
  605ea0:	e3560c01 	cmp	r6, #256	; 0x100
  605ea4:	0a000044 	beq	605fbc <_ZN14ScriptCommands6Dialog5setupEv+0x270>
  605ea8:	e594c024 	ldr	ip, [r4, #36]
  605eac:	e35c0000 	cmp	ip, #0	; 0x0
  605eb0:	0a000038 	beq	605f98 <_ZN14ScriptCommands6Dialog5setupEv+0x24c>
  605eb4:	e1a00005 	mov	r0, r5
  605eb8:	e26c2000 	rsb	r2, ip, #0	; 0x0
  605ebc:	ebfdf87f 	bl	5840c0 <_ZN9Character18setRandomAnimationEii>
  605ec0:	e2845038 	add	r5, r4, #56	; 0x38
  605ec4:	ebf62b99 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  605ec8:	e1a01005 	mov	r1, r5
  605ecc:	ebfcf143 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  605ed0:	e2506000 	subs	r6, r0, #0	; 0x0
  605ed4:	0a000013 	beq	605f28 <_ZN14ScriptCommands6Dialog5setupEv+0x1dc>
  605ed8:	e3a03000 	mov	r3, #0	; 0x0
  605edc:	e5c43065 	strb	r3, [r4, #101]
  605ee0:	eaffffb5 	b	605dbc <_ZN14ScriptCommands6Dialog5setupEv+0x70>
  605ee4:	ebf62ac8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605ee8:	e5903004 	ldr	r3, [r0, #4]
  605eec:	e3530000 	cmp	r3, #0	; 0x0
  605ef0:	0affffc8 	beq	605e18 <_ZN14ScriptCommands6Dialog5setupEv+0xcc>
  605ef4:	ebf62b49 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605ef8:	ebfd4283 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  605efc:	e3500000 	cmp	r0, #0	; 0x0
  605f00:	1affffc4 	bne	605e18 <_ZN14ScriptCommands6Dialog5setupEv+0xcc>
  605f04:	ebf62ac0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605f08:	e5941028 	ldr	r1, [r4, #40]
  605f0c:	e5900004 	ldr	r0, [r0, #4]
  605f10:	ebfedf1e 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  605f14:	ebf62abc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  605f18:	e1a01007 	mov	r1, r7
  605f1c:	e5900004 	ldr	r0, [r0, #4]
  605f20:	ebfedf6c 	bl	5bdcd8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi>
  605f24:	eaffffbb 	b	605e18 <_ZN14ScriptCommands6Dialog5setupEv+0xcc>
  605f28:	ebf62b80 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  605f2c:	eef77a00 	fconsts	s15, #112
  605f30:	e28d7018 	add	r7, sp, #24	; 0x18
  605f34:	e59fc090 	ldr	ip, [pc, #144]	; 605fcc <_ZN14ScriptCommands6Dialog5setupEv+0x280>
  605f38:	e5942018 	ldr	r2, [r4, #24]
  605f3c:	e1a03006 	mov	r3, r6
  605f40:	e79fc00c 	ldr	ip, [pc, ip]
  605f44:	ed9f7a1f 	flds	s14, [pc, #124]
  605f48:	e58dc014 	str	ip, [sp, #20]
  605f4c:	ed8d7a02 	fsts	s14, [sp, #8]
  605f50:	e58d6000 	str	r6, [sp]
  605f54:	e58d600c 	str	r6, [sp, #12]
  605f58:	edcd7a04 	fsts	s15, [sp, #16]
  605f5c:	edcd7a01 	fsts	s15, [sp, #4]
  605f60:	e1a01000 	mov	r1, r0
  605f64:	e1a00007 	mov	r0, r7
  605f68:	ebfcec33 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  605f6c:	e1a01007 	mov	r1, r7
  605f70:	e1a00005 	mov	r0, r5
  605f74:	eb0c4a82 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  605f78:	e1a00007 	mov	r0, r7
  605f7c:	eb0c4a1d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  605f80:	ebf62b6a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  605f84:	e1a01005 	mov	r1, r5
  605f88:	ebfcf114 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  605f8c:	e2200001 	eor	r0, r0, #1	; 0x1
  605f90:	e5c40064 	strb	r0, [r4, #100]
  605f94:	eaffffcf 	b	605ed8 <_ZN14ScriptCommands6Dialog5setupEv+0x18c>
  605f98:	e58dc004 	str	ip, [sp, #4]
  605f9c:	e1a00005 	mov	r0, r5
  605fa0:	e59fc028 	ldr	ip, [pc, #40]	; 605fd0 <_ZN14ScriptCommands6Dialog5setupEv+0x284>
  605fa4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  605fa8:	e3a03f4b 	mov	r3, #300	; 0x12c
  605fac:	e79fc00c 	ldr	ip, [pc, ip]
  605fb0:	e58dc000 	str	ip, [sp]
  605fb4:	ebfdc4b1 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  605fb8:	eaffffc0 	b	605ec0 <_ZN14ScriptCommands6Dialog5setupEv+0x174>
  605fbc:	e3570000 	cmp	r7, #0	; 0x0
  605fc0:	0affffbe 	beq	605ec0 <_ZN14ScriptCommands6Dialog5setupEv+0x174>
  605fc4:	eaffffb7 	b	605ea8 <_ZN14ScriptCommands6Dialog5setupEv+0x15c>
  605fc8:	00000000 	.word	0x00000000
  605fcc:	008818dc 	.word	0x008818dc
  605fd0:	00881838 	.word	0x00881838
