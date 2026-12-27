/* _ZN14ScriptCommands13ActorWaitStop4skipEv
 * ScriptCommands::ActorWaitStop::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18053
 * Address: 0x00601f10  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18053
 * Status: analysis listing
 */

00601f10 <_ZN14ScriptCommands13ActorWaitStop4skipEv>:
  601f10:	e92d4010 	push	{r4, lr}
  601f14:	e5903004 	ldr	r3, [r0, #4]
  601f18:	e5934018 	ldr	r4, [r3, #24]
  601f1c:	e5941838 	ldr	r1, [r4, #2104]
  601f20:	e3510000 	cmp	r1, #0	; 0x0
  601f24:	08bd8010 	popeq	{r4, pc}
  601f28:	e1a00004 	mov	r0, r4
  601f2c:	e5943000 	ldr	r3, [r4]
  601f30:	e1a0e00f 	mov	lr, pc
  601f34:	e593f088 	ldr	pc, [r3, #136]
  601f38:	e1a00004 	mov	r0, r4
  601f3c:	e3a01000 	mov	r1, #0	; 0x0
  601f40:	e8bd4010 	pop	{r4, lr}
  601f44:	eafdcec1 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
