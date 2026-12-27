/* _ZN14ScriptCommands14VehicleSetLock5setupEv
 * ScriptCommands::VehicleSetLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11674
 * Address: 0x00603cd4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11674
 * Status: analysis listing
 */

00603cd4 <_ZN14ScriptCommands14VehicleSetLock5setupEv>:
  603cd4:	e92d4010 	push	{r4, lr}
  603cd8:	e5d04010 	ldrb	r4, [r0, #16]
  603cdc:	e3540000 	cmp	r4, #0	; 0x0
  603ce0:	1a000003 	bne	603cf4 <_ZN14ScriptCommands14VehicleSetLock5setupEv+0x20>
  603ce4:	ebf633cd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  603ce8:	e1a01004 	mov	r1, r4
  603cec:	e8bd4010 	pop	{r4, lr}
  603cf0:	eafd4ffd 	b	557cec <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  603cf4:	e2801014 	add	r1, r0, #20	; 0x14
  603cf8:	e5900004 	ldr	r0, [r0, #4]
  603cfc:	ebf9fb5e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603d00:	e1a04000 	mov	r4, r0
  603d04:	ebf633c5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  603d08:	e1a01004 	mov	r1, r4
  603d0c:	e8bd4010 	pop	{r4, lr}
  603d10:	eafd4ff5 	b	557cec <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
