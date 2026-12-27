/* _ZN14ScriptCommands16ActorStopDriving5setupEv
 * ScriptCommands::ActorStopDriving::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22447
 * Address: 0x005fbed0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22447
 * Status: analysis listing
 */

005fbed0 <_ZN14ScriptCommands16ActorStopDriving5setupEv>:
  5fbed0:	e92d4070 	push	{r4, r5, r6, lr}
  5fbed4:	e5903004 	ldr	r3, [r0, #4]
  5fbed8:	e5934018 	ldr	r4, [r3, #24]
  5fbedc:	e1a00004 	mov	r0, r4
  5fbee0:	e5943000 	ldr	r3, [r4]
  5fbee4:	e1a0e00f 	mov	lr, pc
  5fbee8:	e593f140 	ldr	pc, [r3, #320]
  5fbeec:	e2505000 	subs	r5, r0, #0	; 0x0
  5fbef0:	08bd8070 	popeq	{r4, r5, r6, pc}
  5fbef4:	e1a00004 	mov	r0, r4
  5fbef8:	e3a01000 	mov	r1, #0	; 0x0
  5fbefc:	ebfde6d3 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fbf00:	e59537d0 	ldr	r3, [r5, #2000]
  5fbf04:	e3530000 	cmp	r3, #0	; 0x0
  5fbf08:	da000005 	ble	5fbf24 <_ZN14ScriptCommands16ActorStopDriving5setupEv+0x54>
  5fbf0c:	e59537dc 	ldr	r3, [r5, #2012]
  5fbf10:	e5933000 	ldr	r3, [r3]
  5fbf14:	e3530000 	cmp	r3, #0	; 0x0
  5fbf18:	0a000001 	beq	5fbf24 <_ZN14ScriptCommands16ActorStopDriving5setupEv+0x54>
  5fbf1c:	e1540003 	cmp	r4, r3
  5fbf20:	18bd8070 	popne	{r4, r5, r6, pc}
  5fbf24:	e1a00005 	mov	r0, r5
  5fbf28:	e5953000 	ldr	r3, [r5]
  5fbf2c:	e1a0e00f 	mov	lr, pc
  5fbf30:	e593f11c 	ldr	pc, [r3, #284]
  5fbf34:	e8bd8070 	pop	{r4, r5, r6, pc}
