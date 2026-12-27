/* _ZN14ScriptCommands10ActorDrive5setupEv
 * ScriptCommands::ActorDrive::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9408
 * Address: 0x005fbda0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9408
 * Status: analysis listing
 */

005fbda0 <_ZN14ScriptCommands10ActorDrive5setupEv>:
  5fbda0:	e92d4010 	push	{r4, lr}
  5fbda4:	e2801010 	add	r1, r0, #16	; 0x10
  5fbda8:	e5900004 	ldr	r0, [r0, #4]
  5fbdac:	ebfa1b32 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fbdb0:	e1a04000 	mov	r4, r0
  5fbdb4:	ebfdd619 	bl	571620 <_ZN9Character16checkDestinationEv>
  5fbdb8:	e1a00004 	mov	r0, r4
  5fbdbc:	e8bd4010 	pop	{r4, lr}
  5fbdc0:	eafde898 	b	576028 <_ZN9Character5driveEv>
