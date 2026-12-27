/* _Z14nextCheckpointb
 * nextCheckpoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19446
 * Address: 0x003bad44  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:nextCheckpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19446
 * Status: analysis listing
 */

003bad44 <_Z14nextCheckpointb>:
  3bad44:	e92d4070 	push	{r4, r5, r6, lr}
  3bad48:	ebff57b4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bad4c:	eb06734e 	bl	557a8c <_ZNK13ScriptManager27getFirstAvailableCheckpointEv>
  3bad50:	e1a06000 	mov	r6, r0
  3bad54:	ebff57b1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bad58:	eb06736f 	bl	557b1c <_ZNK13ScriptManager17getVehicleToStealEv>
  3bad5c:	e59f3184 	ldr	r3, [pc, #388]	; 3baee8 <_Z14nextCheckpointb+0x1a4>
  3bad60:	e79f3003 	ldr	r3, [pc, r3]
  3bad64:	e5934000 	ldr	r4, [r3]
  3bad68:	e2543000 	subs	r3, r4, #0	; 0x0
  3bad6c:	13a03001 	movne	r3, #1	; 0x1
  3bad70:	e3560000 	cmp	r6, #0	; 0x0
  3bad74:	03a05000 	moveq	r5, #0	; 0x0
  3bad78:	12035001 	andne	r5, r3, #1	; 0x1
  3bad7c:	e3550000 	cmp	r5, #0	; 0x0
  3bad80:	1a00002e 	bne	3bae40 <_Z14nextCheckpointb+0xfc>
  3bad84:	e3500000 	cmp	r0, #0	; 0x0
  3bad88:	03a02000 	moveq	r2, #0	; 0x0
  3bad8c:	12032001 	andne	r2, r3, #1	; 0x1
  3bad90:	e3520000 	cmp	r2, #0	; 0x0
  3bad94:	1a000039 	bne	3bae80 <_Z14nextCheckpointb+0x13c>
  3bad98:	e3530000 	cmp	r3, #0	; 0x0
  3bad9c:	0a00001d 	beq	3bae18 <_Z14nextCheckpointb+0xd4>
  3bada0:	e5943000 	ldr	r3, [r4]
  3bada4:	e1a00004 	mov	r0, r4
  3bada8:	e1a0e00f 	mov	lr, pc
  3badac:	e593f140 	ldr	pc, [r3, #320]
  3badb0:	e3500000 	cmp	r0, #0	; 0x0
  3badb4:	0a000017 	beq	3bae18 <_Z14nextCheckpointb+0xd4>
  3badb8:	eb029837 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3badbc:	e5903008 	ldr	r3, [r0, #8]
  3badc0:	e3530000 	cmp	r3, #0	; 0x0
  3badc4:	0a000013 	beq	3bae18 <_Z14nextCheckpointb+0xd4>
  3badc8:	eb029833 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3badcc:	e5900008 	ldr	r0, [r0, #8]
  3badd0:	eb0316e6 	bl	480970 <_ZNK4Race13getCheckpointEv>
  3badd4:	e3500000 	cmp	r0, #0	; 0x0
  3badd8:	0a00000e 	beq	3bae18 <_Z14nextCheckpointb+0xd4>
  3baddc:	e5943000 	ldr	r3, [r4]
  3bade0:	e1a00004 	mov	r0, r4
  3bade4:	e1a0e00f 	mov	lr, pc
  3bade8:	e593f140 	ldr	pc, [r3, #320]
  3badec:	e5903000 	ldr	r3, [r0]
  3badf0:	e1a05000 	mov	r5, r0
  3badf4:	e5934088 	ldr	r4, [r3, #136]
  3badf8:	eb029827 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3badfc:	e5900008 	ldr	r0, [r0, #8]
  3bae00:	eb0316da 	bl	480970 <_ZNK4Race13getCheckpointEv>
  3bae04:	e1a01000 	mov	r1, r0
  3bae08:	e1a00005 	mov	r0, r5
  3bae0c:	e12fff34 	blx	r4
  3bae10:	ebfff4d2 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3bae14:	ea000005 	b	3bae30 <_Z14nextCheckpointb+0xec>
  3bae18:	ebff5780 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bae1c:	eb0680dd 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  3bae20:	e3500000 	cmp	r0, #0	; 0x0
  3bae24:	0a000020 	beq	3baeac <_Z14nextCheckpointb+0x168>
  3bae28:	ebff577c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bae2c:	eb06689e 	bl	5550ac <_ZN13ScriptManager12skipCutsceneEv>
  3bae30:	ebff5829 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bae34:	eb00f075 	bl	3f7010 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v>
  3bae38:	e8bd4070 	pop	{r4, r5, r6, lr}
  3bae3c:	ea000fa8 	b	3bece4 <_ZN14GSCashShopMenu13askForClosingEv>
  3bae40:	e5943000 	ldr	r3, [r4]
  3bae44:	e1a00004 	mov	r0, r4
  3bae48:	e1a0e00f 	mov	lr, pc
  3bae4c:	e593f140 	ldr	pc, [r3, #320]
  3bae50:	e2505000 	subs	r5, r0, #0	; 0x0
  3bae54:	0a000019 	beq	3baec0 <_Z14nextCheckpointb+0x17c>
  3bae58:	e5943000 	ldr	r3, [r4]
  3bae5c:	e1a00004 	mov	r0, r4
  3bae60:	e1a0e00f 	mov	lr, pc
  3bae64:	e593f140 	ldr	pc, [r3, #320]
  3bae68:	e1a01006 	mov	r1, r6
  3bae6c:	e5903000 	ldr	r3, [r0]
  3bae70:	e1a0e00f 	mov	lr, pc
  3bae74:	e593f088 	ldr	pc, [r3, #136]
  3bae78:	ebfff4b8 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3bae7c:	eaffffeb 	b	3bae30 <_Z14nextCheckpointb+0xec>
  3bae80:	e1a01000 	mov	r1, r0
  3bae84:	e3a02001 	mov	r2, #1	; 0x1
  3bae88:	e5943000 	ldr	r3, [r4]
  3bae8c:	e1a00004 	mov	r0, r4
  3bae90:	e1a0e00f 	mov	lr, pc
  3bae94:	e593f1dc 	ldr	pc, [r3, #476]
  3bae98:	e1a00004 	mov	r0, r4
  3bae9c:	e1a01005 	mov	r1, r5
  3baea0:	eb06eaea 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  3baea4:	ebfff4ad 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3baea8:	eaffffe0 	b	3bae30 <_Z14nextCheckpointb+0xec>
  3baeac:	ebff575b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3baeb0:	eb066e95 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3baeb4:	e3500000 	cmp	r0, #0	; 0x0
  3baeb8:	0affffdc 	beq	3bae30 <_Z14nextCheckpointb+0xec>
  3baebc:	eaffffd9 	b	3bae28 <_Z14nextCheckpointb+0xe4>
  3baec0:	e1a01006 	mov	r1, r6
  3baec4:	e5943000 	ldr	r3, [r4]
  3baec8:	e1a00004 	mov	r0, r4
  3baecc:	e1a0e00f 	mov	lr, pc
  3baed0:	e593f088 	ldr	pc, [r3, #136]
  3baed4:	e1a00004 	mov	r0, r4
  3baed8:	e1a01005 	mov	r1, r5
  3baedc:	eb06eadb 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  3baee0:	ebfff49e 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3baee4:	eaffffd1 	b	3bae30 <_Z14nextCheckpointb+0xec>
  3baee8:	00acde8c 	.word	0x00acde8c
