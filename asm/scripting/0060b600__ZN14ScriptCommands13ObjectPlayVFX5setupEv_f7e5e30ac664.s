/* _ZN14ScriptCommands13ObjectPlayVFX5setupEv
 * ScriptCommands::ObjectPlayVFX::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24558
 * Address: 0x0060b600  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24558
 * Status: analysis listing
 */

0060b600 <_ZN14ScriptCommands13ObjectPlayVFX5setupEv>:
  60b600:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  60b604:	e2801014 	add	r1, r0, #20	; 0x14
  60b608:	e1a04000 	mov	r4, r0
  60b60c:	e5900004 	ldr	r0, [r0, #4]
  60b610:	ebf9dd19 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b614:	e3a06002 	mov	r6, #2	; 0x2
  60b618:	e3a07000 	mov	r7, #0	; 0x0
  60b61c:	e590304c 	ldr	r3, [r0, #76]
  60b620:	e1c381d8 	ldrd	r8, [r3, #24]
  60b624:	e0082006 	and	r2, r8, r6
  60b628:	e0093007 	and	r3, r9, r7
  60b62c:	e192c003 	orrs	ip, r2, r3
  60b630:	1a000004 	bne	60b648 <_ZN14ScriptCommands13ObjectPlayVFX5setupEv+0x48>
  60b634:	e5903000 	ldr	r3, [r0]
  60b638:	e5941010 	ldr	r1, [r4, #16]
  60b63c:	e1a0e00f 	mov	lr, pc
  60b640:	e593f0d8 	ldr	pc, [r3, #216]
  60b644:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  60b648:	e5941010 	ldr	r1, [r4, #16]
  60b64c:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b650:	eafdd549 	b	580b7c <_ZN9Character5shoutEi>
