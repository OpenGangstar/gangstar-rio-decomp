/* _ZN13ScriptManager15returnToVehicleER7Vehicle
 * ScriptManager::returnToVehicle(Vehicle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20609
 * Address: 0x00557cfc  Size: 0x274
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 20609
 * Status: analysis listing
 */

00557cfc <_ZN13ScriptManager15returnToVehicleER7Vehicle>:
  557cfc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  557d00:	e59f523c 	ldr	r5, [pc, #572]	; 557f44 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x248>
  557d04:	e59f723c 	ldr	r7, [pc, #572]	; 557f48 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x24c>
  557d08:	e1a04001 	mov	r4, r1
  557d0c:	e08f5005 	add	r5, pc, r5
  557d10:	e7958007 	ldr	r8, [r5, r7]
  557d14:	e5983000 	ldr	r3, [r8]
  557d18:	e3130001 	tst	r3, #1	; 0x1
  557d1c:	0a000057 	beq	557e80 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x184>
  557d20:	e59f6224 	ldr	r6, [pc, #548]	; 557f4c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x250>
  557d24:	ebfc245c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  557d28:	e5900004 	ldr	r0, [r0, #4]
  557d2c:	eb01cf2d 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  557d30:	e795a006 	ldr	sl, [r5, r6]
  557d34:	e58a0004 	str	r0, [sl, #4]
  557d38:	ebfc2457 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  557d3c:	e7957007 	ldr	r7, [r5, r7]
  557d40:	e5973000 	ldr	r3, [r7]
  557d44:	e3130001 	tst	r3, #1	; 0x1
  557d48:	e1a08000 	mov	r8, r0
  557d4c:	0a00006d 	beq	557f08 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x20c>
  557d50:	e7950006 	ldr	r0, [r5, r6]
  557d54:	e1a01004 	mov	r1, r4
  557d58:	eb000101 	bl	558164 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>
  557d5c:	e3a02000 	mov	r2, #0	; 0x0
  557d60:	e1a01000 	mov	r1, r0
  557d64:	e1a00008 	mov	r0, r8
  557d68:	ebfc27db 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  557d6c:	e1a00004 	mov	r0, r4
  557d70:	e3a01001 	mov	r1, #1	; 0x1
  557d74:	ebf9ce21 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  557d78:	e59f31d0 	ldr	r3, [pc, #464]	; 557f50 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x254>
  557d7c:	e7956003 	ldr	r6, [r5, r3]
  557d80:	e5963000 	ldr	r3, [r6]
  557d84:	e3130001 	tst	r3, #1	; 0x1
  557d88:	0a00004d 	beq	557ec4 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x1c8>
  557d8c:	e3a01001 	mov	r1, #1	; 0x1
  557d90:	e1a00004 	mov	r0, r4
  557d94:	e1a02001 	mov	r2, r1
  557d98:	ebfb21da 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  557d9c:	e59f31b0 	ldr	r3, [pc, #432]	; 557f54 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x258>
  557da0:	e7957003 	ldr	r7, [r5, r3]
  557da4:	e5973000 	ldr	r3, [r7]
  557da8:	e3130001 	tst	r3, #1	; 0x1
  557dac:	0a000022 	beq	557e3c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x140>
  557db0:	e59f61a0 	ldr	r6, [pc, #416]	; 557f58 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x25c>
  557db4:	e7951006 	ldr	r1, [r5, r6]
  557db8:	e5b130fc 	ldr	r3, [r1, #252]!
  557dbc:	e1530001 	cmp	r3, r1
  557dc0:	0a000009 	beq	557dec <_ZN13ScriptManager15returnToVehicleER7Vehicle+0xf0>
  557dc4:	e5932008 	ldr	r2, [r3, #8]
  557dc8:	e1540002 	cmp	r4, r2
  557dcc:	1a000003 	bne	557de0 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0xe4>
  557dd0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  557dd4:	e5932008 	ldr	r2, [r3, #8]
  557dd8:	e1540002 	cmp	r4, r2
  557ddc:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  557de0:	e5933000 	ldr	r3, [r3]
  557de4:	e1530001 	cmp	r3, r1
  557de8:	1afffff9 	bne	557dd4 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0xd8>
  557dec:	e1a00004 	mov	r0, r4
  557df0:	ebf9cbad 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  557df4:	e7953006 	ldr	r3, [r5, r6]
  557df8:	e59380ec 	ldr	r8, [r3, #236]
  557dfc:	e1a07000 	mov	r7, r0
  557e00:	e3a00018 	mov	r0, #24	; 0x18
  557e04:	ebf8d157 	bl	38c368 <_Z11CustomAllocj>
  557e08:	e3700008 	cmn	r0, #8	; 0x8
  557e0c:	15804008 	strne	r4, [r0, #8]
  557e10:	e7954006 	ldr	r4, [r5, r6]
  557e14:	13a03000 	movne	r3, #0	; 0x0
  557e18:	15808010 	strne	r8, [r0, #16]
  557e1c:	15803014 	strne	r3, [r0, #20]
  557e20:	e28410fc 	add	r1, r4, #252	; 0xfc
  557e24:	1580700c 	strne	r7, [r0, #12]
  557e28:	eb1b8d7c 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  557e2c:	e59430ec 	ldr	r3, [r4, #236]
  557e30:	e2833001 	add	r3, r3, #1	; 0x1
  557e34:	e58430ec 	str	r3, [r4, #236]
  557e38:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  557e3c:	e1a00007 	mov	r0, r7
  557e40:	ebf8641c 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  557e44:	e3500000 	cmp	r0, #0	; 0x0
  557e48:	0affffd8 	beq	557db0 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0xb4>
  557e4c:	e59f6104 	ldr	r6, [pc, #260]	; 557f58 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x25c>
  557e50:	e7958006 	ldr	r8, [r5, r6]
  557e54:	e1a00008 	mov	r0, r8
  557e58:	eb01887a 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  557e5c:	e1a00007 	mov	r0, r7
  557e60:	ebf864c2 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  557e64:	e59f30f0 	ldr	r3, [pc, #240]	; 557f5c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x260>
  557e68:	e1a00008 	mov	r0, r8
  557e6c:	e7951003 	ldr	r1, [r5, r3]
  557e70:	e59f30e8 	ldr	r3, [pc, #232]	; 557f60 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x264>
  557e74:	e7952003 	ldr	r2, [r5, r3]
  557e78:	ebf862e8 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  557e7c:	eaffffcc 	b	557db4 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0xb8>
  557e80:	e1a00008 	mov	r0, r8
  557e84:	ebf8640b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  557e88:	e3500000 	cmp	r0, #0	; 0x0
  557e8c:	0affffa3 	beq	557d20 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x24>
  557e90:	e59f60b4 	ldr	r6, [pc, #180]	; 557f4c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x250>
  557e94:	e795a006 	ldr	sl, [r5, r6]
  557e98:	e1a0000a 	mov	r0, sl
  557e9c:	ebffe4cf 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  557ea0:	e1a00008 	mov	r0, r8
  557ea4:	ebf864b1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  557ea8:	e59f30b4 	ldr	r3, [pc, #180]	; 557f64 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x268>
  557eac:	e1a0000a 	mov	r0, sl
  557eb0:	e7951003 	ldr	r1, [r5, r3]
  557eb4:	e59f30a4 	ldr	r3, [pc, #164]	; 557f60 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x264>
  557eb8:	e7952003 	ldr	r2, [r5, r3]
  557ebc:	ebf862d7 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  557ec0:	eaffff97 	b	557d24 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x28>
  557ec4:	e1a00006 	mov	r0, r6
  557ec8:	ebf863fa 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  557ecc:	e3500000 	cmp	r0, #0	; 0x0
  557ed0:	0affffad 	beq	557d8c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x90>
  557ed4:	e59f308c 	ldr	r3, [pc, #140]	; 557f68 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x26c>
  557ed8:	e7957003 	ldr	r7, [r5, r3]
  557edc:	e1a00007 	mov	r0, r7
  557ee0:	ebfb2104 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  557ee4:	e1a00006 	mov	r0, r6
  557ee8:	ebf864a0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  557eec:	e59f3078 	ldr	r3, [pc, #120]	; 557f6c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x270>
  557ef0:	e1a00007 	mov	r0, r7
  557ef4:	e7951003 	ldr	r1, [r5, r3]
  557ef8:	e59f3060 	ldr	r3, [pc, #96]	; 557f60 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x264>
  557efc:	e7952003 	ldr	r2, [r5, r3]
  557f00:	ebf862c6 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  557f04:	eaffffa0 	b	557d8c <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x90>
  557f08:	e1a00007 	mov	r0, r7
  557f0c:	ebf863e9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  557f10:	e3500000 	cmp	r0, #0	; 0x0
  557f14:	0affff8d 	beq	557d50 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x54>
  557f18:	e1a0000a 	mov	r0, sl
  557f1c:	ebffe4af 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  557f20:	e1a00007 	mov	r0, r7
  557f24:	ebf86491 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  557f28:	e59f3034 	ldr	r3, [pc, #52]	; 557f64 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x268>
  557f2c:	e1a0000a 	mov	r0, sl
  557f30:	e7951003 	ldr	r1, [r5, r3]
  557f34:	e59f3024 	ldr	r3, [pc, #36]	; 557f60 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x264>
  557f38:	e7952003 	ldr	r2, [r5, r3]
  557f3c:	ebf862b7 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  557f40:	eaffff82 	b	557d50 <_ZN13ScriptManager15returnToVehicleER7Vehicle+0x54>
  557f44:	0092d798 	.word	0x0092d798
  557f48:	00001684 	.word	0x00001684
  557f4c:	00000e9c 	.word	0x00000e9c
  557f50:	00002200 	.word	0x00002200
  557f54:	00000fd4 	.word	0x00000fd4
  557f58:	00002a7c 	.word	0x00002a7c
  557f5c:	00003998 	.word	0x00003998
  557f60:	00001838 	.word	0x00001838
  557f64:	00004830 	.word	0x00004830
  557f68:	00002558 	.word	0x00002558
  557f6c:	00002714 	.word	0x00002714
