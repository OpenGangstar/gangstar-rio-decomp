/* _ZN14ScriptCommands15ActorGetInCover5setupEv
 * ScriptCommands::ActorGetInCover::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14206
 * Address: 0x006033c0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14206
 * Status: analysis listing
 */

006033c0 <_ZN14ScriptCommands15ActorGetInCover5setupEv>:
  6033c0:	e92d4070 	push	{r4, r5, r6, lr}
  6033c4:	e2801014 	add	r1, r0, #20	; 0x14
  6033c8:	e1a04000 	mov	r4, r0
  6033cc:	e5900004 	ldr	r0, [r0, #4]
  6033d0:	ebf9fda9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6033d4:	e3a01093 	mov	r1, #147	; 0x93
  6033d8:	e5d42010 	ldrb	r2, [r4, #16]
  6033dc:	e5903000 	ldr	r3, [r0]
  6033e0:	e1a05000 	mov	r5, r0
  6033e4:	e1a0e00f 	mov	lr, pc
  6033e8:	e593f028 	ldr	pc, [r3, #40]
  6033ec:	e1a00005 	mov	r0, r5
  6033f0:	ebfd9e3d 	bl	56acec <_ZNK9Character8isPlayerEv>
  6033f4:	e3500000 	cmp	r0, #0	; 0x0
  6033f8:	18bd8070 	popne	{r4, r5, r6, pc}
  6033fc:	e1a00005 	mov	r0, r5
  603400:	e5d42010 	ldrb	r2, [r4, #16]
  603404:	e5953000 	ldr	r3, [r5]
  603408:	e3a01060 	mov	r1, #96	; 0x60
  60340c:	e1a0e00f 	mov	lr, pc
  603410:	e593f028 	ldr	pc, [r3, #40]
  603414:	e8bd8070 	pop	{r4, r5, r6, pc}
