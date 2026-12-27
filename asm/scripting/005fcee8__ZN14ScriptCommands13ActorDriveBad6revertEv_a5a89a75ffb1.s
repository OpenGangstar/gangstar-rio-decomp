/* _ZN14ScriptCommands13ActorDriveBad6revertEv
 * ScriptCommands::ActorDriveBad::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35843
 * Address: 0x005fcee8  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35843
 * Status: analysis listing
 */

005fcee8 <_ZN14ScriptCommands13ActorDriveBad6revertEv>:
  5fcee8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fceec:	e3a01000 	mov	r1, #0	; 0x0
  5fcef0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fcef4:	e1a05000 	mov	r5, r0
  5fcef8:	e3a02001 	mov	r2, #1	; 0x1
  5fcefc:	e5900018 	ldr	r0, [r0, #24]
  5fcf00:	ebf88d80 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  5fcf04:	e59f7158 	ldr	r7, [pc, #344]	; 5fd064 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x17c>
  5fcf08:	ebf64ebf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5fcf0c:	e5958018 	ldr	r8, [r5, #24]
  5fcf10:	e08f7007 	add	r7, pc, r7
  5fcf14:	e1a06000 	mov	r6, r0
  5fcf18:	e5b6a0fc 	ldr	sl, [r6, #252]!
  5fcf1c:	e15a0006 	cmp	sl, r6
  5fcf20:	0a000006 	beq	5fcf40 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x58>
  5fcf24:	e59a3008 	ldr	r3, [sl, #8]
  5fcf28:	e59a4000 	ldr	r4, [sl]
  5fcf2c:	e1580003 	cmp	r8, r3
  5fcf30:	0a000045 	beq	5fd04c <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x164>
  5fcf34:	e1560004 	cmp	r6, r4
  5fcf38:	e1a0a004 	mov	sl, r4
  5fcf3c:	1afffff8 	bne	5fcf24 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x3c>
  5fcf40:	ebf636ec 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fcf44:	e3a01000 	mov	r1, #0	; 0x0
  5fcf48:	ebf89cdf 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fcf4c:	e5953010 	ldr	r3, [r5, #16]
  5fcf50:	e3530000 	cmp	r3, #0	; 0x0
  5fcf54:	0a00003a 	beq	5fd044 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x15c>
  5fcf58:	e59f3108 	ldr	r3, [pc, #264]	; 5fd068 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x180>
  5fcf5c:	e3a06000 	mov	r6, #0	; 0x0
  5fcf60:	e59fa104 	ldr	sl, [pc, #260]	; 5fd06c <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x184>
  5fcf64:	e1a04006 	mov	r4, r6
  5fcf68:	e59f9100 	ldr	r9, [pc, #256]	; 5fd070 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x188>
  5fcf6c:	e7978003 	ldr	r8, [r7, r3]
  5fcf70:	e59fb0fc 	ldr	fp, [pc, #252]	; 5fd074 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x18c>
  5fcf74:	ea00000b 	b	5fcfa8 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0xc0>
  5fcf78:	e5953014 	ldr	r3, [r5, #20]
  5fcf7c:	e3a02000 	mov	r2, #0	; 0x0
  5fcf80:	e797000a 	ldr	r0, [r7, sl]
  5fcf84:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fcf88:	ebfd65dc 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fcf8c:	e590301c 	ldr	r3, [r0, #28]
  5fcf90:	e3530002 	cmp	r3, #2	; 0x2
  5fcf94:	0a00001e 	beq	5fd014 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x12c>
  5fcf98:	e5953010 	ldr	r3, [r5, #16]
  5fcf9c:	e1a06004 	mov	r6, r4
  5fcfa0:	e1530004 	cmp	r3, r4
  5fcfa4:	9a000026 	bls	5fd044 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x15c>
  5fcfa8:	e5983000 	ldr	r3, [r8]
  5fcfac:	e2844001 	add	r4, r4, #1	; 0x1
  5fcfb0:	e3130001 	tst	r3, #1	; 0x1
  5fcfb4:	1affffef 	bne	5fcf78 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x90>
  5fcfb8:	e1a00008 	mov	r0, r8
  5fcfbc:	ebf5cfbd 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5fcfc0:	e3500000 	cmp	r0, #0	; 0x0
  5fcfc4:	0affffeb 	beq	5fcf78 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x90>
  5fcfc8:	e797300a 	ldr	r3, [r7, sl]
  5fcfcc:	e1a00003 	mov	r0, r3
  5fcfd0:	e58d3004 	str	r3, [sp, #4]
  5fcfd4:	ebfd5081 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5fcfd8:	e1a00008 	mov	r0, r8
  5fcfdc:	ebf5d063 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5fcfe0:	e59d3004 	ldr	r3, [sp, #4]
  5fcfe4:	e7971009 	ldr	r1, [r7, r9]
  5fcfe8:	e1a00003 	mov	r0, r3
  5fcfec:	e797200b 	ldr	r2, [r7, fp]
  5fcff0:	ebf5ce8a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5fcff4:	e5953014 	ldr	r3, [r5, #20]
  5fcff8:	e3a02000 	mov	r2, #0	; 0x0
  5fcffc:	e797000a 	ldr	r0, [r7, sl]
  5fd000:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fd004:	ebfd65bd 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fd008:	e590301c 	ldr	r3, [r0, #28]
  5fd00c:	e3530002 	cmp	r3, #2	; 0x2
  5fd010:	1affffe0 	bne	5fcf98 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0xb0>
  5fd014:	ebf64f01 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fd018:	e5953014 	ldr	r3, [r5, #20]
  5fd01c:	e3a02000 	mov	r2, #0	; 0x0
  5fd020:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fd024:	e1a06004 	mov	r6, r4
  5fd028:	ebfd65b4 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fd02c:	e3e01000 	mvn	r1, #0	; 0x0
  5fd030:	e3a02000 	mov	r2, #0	; 0x0
  5fd034:	ebfa1829 	bl	4830e0 <_ZN6Script6rewindEib>
  5fd038:	e5953010 	ldr	r3, [r5, #16]
  5fd03c:	e1530004 	cmp	r3, r4
  5fd040:	8affffd8 	bhi	5fcfa8 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0xc0>
  5fd044:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fd048:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5fd04c:	e1a0000a 	mov	r0, sl
  5fd050:	eb18f8f8 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5fd054:	e1a0000a 	mov	r0, sl
  5fd058:	e3a01000 	mov	r1, #0	; 0x0
  5fd05c:	ebf63cc7 	bl	38c380 <_Z10CustomFreePvi>
  5fd060:	eaffffb3 	b	5fcf34 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x4c>
  5fd064:	00888594 	.word	0x00888594
  5fd068:	00001684 	.word	0x00001684
  5fd06c:	00000e9c 	.word	0x00000e9c
  5fd070:	00004830 	.word	0x00004830
  5fd074:	00001838 	.word	0x00001838
