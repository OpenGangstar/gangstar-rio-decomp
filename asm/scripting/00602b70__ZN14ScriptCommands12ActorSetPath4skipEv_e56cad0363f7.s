/* _ZN14ScriptCommands12ActorSetPath4skipEv
 * ScriptCommands::ActorSetPath::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2079
 * Address: 0x00602b70  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2079
 * Status: analysis listing
 */

00602b70 <_ZN14ScriptCommands12ActorSetPath4skipEv>:
  602b70:	e92d4010 	push	{r4, lr}
  602b74:	e280101c 	add	r1, r0, #28	; 0x1c
  602b78:	e5900004 	ldr	r0, [r0, #4]
  602b7c:	ebf9ffbe 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602b80:	e1a04000 	mov	r4, r0
  602b84:	ebfd9bf6 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  602b88:	e1a00004 	mov	r0, r4
  602b8c:	e3a01000 	mov	r1, #0	; 0x0
  602b90:	e8bd4010 	pop	{r4, lr}
  602b94:	eafdcbad 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
