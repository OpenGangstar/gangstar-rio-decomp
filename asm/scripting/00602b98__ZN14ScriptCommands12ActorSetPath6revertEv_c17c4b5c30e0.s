/* _ZN14ScriptCommands12ActorSetPath6revertEv
 * ScriptCommands::ActorSetPath::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20708
 * Address: 0x00602b98  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20708
 * Status: analysis listing
 */

00602b98 <_ZN14ScriptCommands12ActorSetPath6revertEv>:
  602b98:	e92d4010 	push	{r4, lr}
  602b9c:	e280101c 	add	r1, r0, #28	; 0x1c
  602ba0:	e5900004 	ldr	r0, [r0, #4]
  602ba4:	ebf9ffb4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602ba8:	e1a04000 	mov	r4, r0
  602bac:	ebfd9bec 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  602bb0:	e1a00004 	mov	r0, r4
  602bb4:	e3a01000 	mov	r1, #0	; 0x0
  602bb8:	e8bd4010 	pop	{r4, lr}
  602bbc:	eafdcba3 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
