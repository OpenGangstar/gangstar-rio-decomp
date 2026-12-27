/* _ZN14ScriptCommands11ActorWalkTo4skipEv
 * ScriptCommands::ActorWalkTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8843
 * Address: 0x005fe538  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8843
 * Status: analysis listing
 */

005fe538 <_ZN14ScriptCommands11ActorWalkTo4skipEv>:
  5fe538:	e92d4070 	push	{r4, r5, r6, lr}
  5fe53c:	e2801014 	add	r1, r0, #20	; 0x14
  5fe540:	e5900004 	ldr	r0, [r0, #4]
  5fe544:	ebfa114c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe548:	e3a01000 	mov	r1, #0	; 0x0
  5fe54c:	e1a04000 	mov	r4, r0
  5fe550:	e5905838 	ldr	r5, [r0, #2104]
  5fe554:	ebfddd3d 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fe558:	e1a00004 	mov	r0, r4
  5fe55c:	e5943000 	ldr	r3, [r4]
  5fe560:	e1a01005 	mov	r1, r5
  5fe564:	e1a0e00f 	mov	lr, pc
  5fe568:	e593f088 	ldr	pc, [r3, #136]
  5fe56c:	e8bd8070 	pop	{r4, r5, r6, pc}
