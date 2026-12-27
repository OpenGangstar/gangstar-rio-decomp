/* _ZN14ScriptCommands9ActorWalk5setupEv
 * ScriptCommands::ActorWalk::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33851
 * Address: 0x00601268  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33851
 * Status: analysis listing
 */

00601268 <_ZN14ScriptCommands9ActorWalk5setupEv>:
  601268:	e92d4010 	push	{r4, lr}
  60126c:	e2801010 	add	r1, r0, #16	; 0x10
  601270:	e5900004 	ldr	r0, [r0, #4]
  601274:	ebfa0600 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601278:	e3a01099 	mov	r1, #153	; 0x99
  60127c:	e3a02000 	mov	r2, #0	; 0x0
  601280:	e1a04000 	mov	r4, r0
  601284:	e5903000 	ldr	r3, [r0]
  601288:	e1a0e00f 	mov	lr, pc
  60128c:	e593f028 	ldr	pc, [r3, #40]
  601290:	e1a00004 	mov	r0, r4
  601294:	e5943000 	ldr	r3, [r4]
  601298:	e3a0109a 	mov	r1, #154	; 0x9a
  60129c:	e3a02001 	mov	r2, #1	; 0x1
  6012a0:	e1a0e00f 	mov	lr, pc
  6012a4:	e593f028 	ldr	pc, [r3, #40]
  6012a8:	e8bd8010 	pop	{r4, pc}
