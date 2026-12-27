/* _ZN14ScriptCommands10ActorRunTo4skipEv
 * ScriptCommands::ActorRunTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18746
 * Address: 0x005fe6cc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18746
 * Status: analysis listing
 */

005fe6cc <_ZN14ScriptCommands10ActorRunTo4skipEv>:
  5fe6cc:	e92d4070 	push	{r4, r5, r6, lr}
  5fe6d0:	e2801014 	add	r1, r0, #20	; 0x14
  5fe6d4:	e1a04000 	mov	r4, r0
  5fe6d8:	e5900004 	ldr	r0, [r0, #4]
  5fe6dc:	ebfa10e6 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe6e0:	e2841010 	add	r1, r4, #16	; 0x10
  5fe6e4:	e1a05000 	mov	r5, r0
  5fe6e8:	e5940004 	ldr	r0, [r4, #4]
  5fe6ec:	ebfa10e2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe6f0:	e5953000 	ldr	r3, [r5]
  5fe6f4:	e1a01000 	mov	r1, r0
  5fe6f8:	e1a00005 	mov	r0, r5
  5fe6fc:	e1a0e00f 	mov	lr, pc
  5fe700:	e593f088 	ldr	pc, [r3, #136]
  5fe704:	e8bd8070 	pop	{r4, r5, r6, pc}
