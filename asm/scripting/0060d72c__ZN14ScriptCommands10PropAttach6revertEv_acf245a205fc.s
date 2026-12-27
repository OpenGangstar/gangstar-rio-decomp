/* _ZN14ScriptCommands10PropAttach6revertEv
 * ScriptCommands::PropAttach::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31716
 * Address: 0x0060d72c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31716
 * Status: analysis listing
 */

0060d72c <_ZN14ScriptCommands10PropAttach6revertEv>:
  60d72c:	e92d4010 	push	{r4, lr}
  60d730:	e2801014 	add	r1, r0, #20	; 0x14
  60d734:	e5900004 	ldr	r0, [r0, #4]
  60d738:	ebf9d4cf 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60d73c:	e8bd4010 	pop	{r4, lr}
  60d740:	eafdc31d 	b	57e3bc <_ZN9Character10detachPropEv>
