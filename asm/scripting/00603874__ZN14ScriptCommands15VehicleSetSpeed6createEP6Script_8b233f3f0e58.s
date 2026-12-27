/* _ZN14ScriptCommands15VehicleSetSpeed6createEP6Script
 * ScriptCommands::VehicleSetSpeed::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30979
 * Address: 0x00603874  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30979
 * Status: analysis listing
 */

00603874 <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script>:
  603874:	e59f102c 	ldr	r1, [pc, #44]	; 6038a8 <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script+0x34>
  603878:	e3002add 	movw	r2, #2781	; 0xadd
  60387c:	e92d4070 	push	{r4, r5, r6, lr}
  603880:	e3a03001 	mov	r3, #1	; 0x1
  603884:	e1a04000 	mov	r4, r0
  603888:	e08f1001 	add	r1, pc, r1
  60388c:	e3a00018 	mov	r0, #24	; 0x18
  603890:	ebf62285 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603894:	e1a01004 	mov	r1, r4
  603898:	e1a05000 	mov	r5, r0
  60389c:	eb00001c 	bl	603914 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script>
  6038a0:	e1a00005 	mov	r0, r5
  6038a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6038a8:	0074fb5c 	.word	0x0074fb5c
