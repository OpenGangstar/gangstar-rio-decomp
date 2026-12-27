/* _ZN14ScriptCommands12MissionStart5setupEv
 * ScriptCommands::MissionStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16667
 * Address: 0x00606e50  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16667
 * Status: analysis listing
 */

00606e50 <_ZN14ScriptCommands12MissionStart5setupEv>:
  606e50:	e92d4030 	push	{r4, r5, lr}
  606e54:	e24dd00c 	sub	sp, sp, #12	; 0xc
  606e58:	e1a05000 	mov	r5, r0
  606e5c:	ebf6276f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606e60:	e3a01000 	mov	r1, #0	; 0x0
  606e64:	e1a0400d 	mov	r4, sp
  606e68:	ebfd3085 	bl	553084 <_ZN13ScriptManager17haveToSkipVarWaitEb>
  606e6c:	e1a0000d 	mov	r0, sp
  606e70:	ebf941a2 	bl	457500 <_ZN8SaveGameC1Ev>
  606e74:	e1a0000d 	mov	r0, sp
  606e78:	ebf956d1 	bl	45c9c4 <_ZN8SaveGame13MiniSaveEraseEv>
  606e7c:	ebf62767 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606e80:	e5953004 	ldr	r3, [r5, #4]
  606e84:	e5803014 	str	r3, [r0, #20]
  606e88:	e59f30d8 	ldr	r3, [pc, #216]	; 606f68 <_ZN14ScriptCommands12MissionStart5setupEv+0x118>
  606e8c:	e79f3003 	ldr	r3, [pc, r3]
  606e90:	e5933000 	ldr	r3, [r3]
  606e94:	e1a00003 	mov	r0, r3
  606e98:	e5933000 	ldr	r3, [r3]
  606e9c:	e1a0e00f 	mov	lr, pc
  606ea0:	e593f140 	ldr	pc, [r3, #320]
  606ea4:	e3500000 	cmp	r0, #0	; 0x0
  606ea8:	0a000004 	beq	606ec0 <_ZN14ScriptCommands12MissionStart5setupEv+0x70>
  606eac:	ebf60f11 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  606eb0:	e59030a4 	ldr	r3, [r0, #164]
  606eb4:	e59330c0 	ldr	r3, [r3, #192]
  606eb8:	e3130001 	tst	r3, #1	; 0x1
  606ebc:	0a000024 	beq	606f54 <_ZN14ScriptCommands12MissionStart5setupEv+0x104>
  606ec0:	ebffcdaf 	bl	5fa584 <_Z23checkVehicleForQuickFixv>
  606ec4:	e59f30a0 	ldr	r3, [pc, #160]	; 606f6c <_ZN14ScriptCommands12MissionStart5setupEv+0x11c>
  606ec8:	e79f3003 	ldr	r3, [pc, r3]
  606ecc:	e5930000 	ldr	r0, [r3]
  606ed0:	ebfab397 	bl	4b3d34 <_ZN6Player12switchPlayerEPS_>
  606ed4:	ebf626cc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606ed8:	e5903004 	ldr	r3, [r0, #4]
  606edc:	e3530000 	cmp	r3, #0	; 0x0
  606ee0:	0a000002 	beq	606ef0 <_ZN14ScriptCommands12MissionStart5setupEv+0xa0>
  606ee4:	ebf626c8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606ee8:	e5900004 	ldr	r0, [r0, #4]
  606eec:	ebfedf0f 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  606ef0:	ebf6274a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606ef4:	e3a03001 	mov	r3, #1	; 0x1
  606ef8:	e5803028 	str	r3, [r0, #40]
  606efc:	e5d53015 	ldrb	r3, [r5, #21]
  606f00:	e3530000 	cmp	r3, #0	; 0x0
  606f04:	1a000015 	bne	606f60 <_ZN14ScriptCommands12MissionStart5setupEv+0x110>
  606f08:	e59f3060 	ldr	r3, [pc, #96]	; 606f70 <_ZN14ScriptCommands12MissionStart5setupEv+0x120>
  606f0c:	e3a01001 	mov	r1, #1	; 0x1
  606f10:	e79f3003 	ldr	r3, [pc, r3]
  606f14:	e5930000 	ldr	r0, [r3]
  606f18:	ebf6480e 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  606f1c:	ebf6273f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606f20:	ebfd3e79 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  606f24:	e3500000 	cmp	r0, #0	; 0x0
  606f28:	1a000005 	bne	606f44 <_ZN14ScriptCommands12MissionStart5setupEv+0xf4>
  606f2c:	ebf60ef1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  606f30:	ebf86ea3 	bl	4229c4 <_ZN11CHudManager4showEv>
  606f34:	ebf60eef 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  606f38:	ebf8760c 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  606f3c:	ebf60eed 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  606f40:	ebf86fc9 	bl	422e6c <_ZN11CHudManager6unlockEv>
  606f44:	e1a0000d 	mov	r0, sp
  606f48:	ebf94187 	bl	45756c <_ZN8SaveGameD1Ev>
  606f4c:	e28dd00c 	add	sp, sp, #12	; 0xc
  606f50:	e8bd8030 	pop	{r4, r5, pc}
  606f54:	ebf62775 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  606f58:	ebfcf1d2 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  606f5c:	eaffffd7 	b	606ec0 <_ZN14ScriptCommands12MissionStart5setupEv+0x70>
  606f60:	ebf6c47e 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  606f64:	eaffffe7 	b	606f08 <_ZN14ScriptCommands12MissionStart5setupEv+0xb8>
  606f68:	00881d60 	.word	0x00881d60
  606f6c:	00882be8 	.word	0x00882be8
  606f70:	00882d74 	.word	0x00882d74
