/* _ZN14ScriptCommands15ActorGetInCover6revertEv
 * ScriptCommands::ActorGetInCover::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15695
 * Address: 0x00603418  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15695
 * Status: analysis listing
 */

00603418 <_ZN14ScriptCommands15ActorGetInCover6revertEv>:
  603418:	e5d02010 	ldrb	r2, [r0, #16]
  60341c:	e92d4010 	push	{r4, lr}
  603420:	e1a04000 	mov	r4, r0
  603424:	e5903000 	ldr	r3, [r0]
  603428:	e2222001 	eor	r2, r2, #1	; 0x1
  60342c:	e5c02010 	strb	r2, [r0, #16]
  603430:	e1a0e00f 	mov	lr, pc
  603434:	e593f000 	ldr	pc, [r3]
  603438:	e5d43010 	ldrb	r3, [r4, #16]
  60343c:	e2233001 	eor	r3, r3, #1	; 0x1
  603440:	e5c43010 	strb	r3, [r4, #16]
  603444:	e8bd8010 	pop	{r4, pc}
