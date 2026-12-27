/* _ZN14ScriptCommands27ObjectFindClosestCheckpoint6createEP6Script
 * ScriptCommands::ObjectFindClosestCheckpoint::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30561
 * Address: 0x006087ac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30561
 * Status: analysis listing
 */

006087ac <_ZN14ScriptCommands27ObjectFindClosestCheckpoint6createEP6Script>:
  6087ac:	e59f102c 	ldr	r1, [pc, #44]	; 6087e0 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint6createEP6Script+0x34>
  6087b0:	e3012122 	movw	r2, #4386	; 0x1122
  6087b4:	e92d4070 	push	{r4, r5, r6, lr}
  6087b8:	e3a03001 	mov	r3, #1	; 0x1
  6087bc:	e1a04000 	mov	r4, r0
  6087c0:	e08f1001 	add	r1, pc, r1
  6087c4:	e3a0001c 	mov	r0, #28	; 0x1c
  6087c8:	ebf60eb7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6087cc:	e1a01004 	mov	r1, r4
  6087d0:	e1a05000 	mov	r5, r0
  6087d4:	eb00001d 	bl	608850 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script>
  6087d8:	e1a00005 	mov	r0, r5
  6087dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6087e0:	0074ac24 	.word	0x0074ac24
