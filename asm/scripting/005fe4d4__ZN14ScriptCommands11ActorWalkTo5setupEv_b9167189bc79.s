/* _ZN14ScriptCommands11ActorWalkTo5setupEv
 * ScriptCommands::ActorWalkTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32526
 * Address: 0x005fe4d4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32526
 * Status: analysis listing
 */

005fe4d4 <_ZN14ScriptCommands11ActorWalkTo5setupEv>:
  5fe4d4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fe4d8:	e2801014 	add	r1, r0, #20	; 0x14
  5fe4dc:	e1a04000 	mov	r4, r0
  5fe4e0:	e5900004 	ldr	r0, [r0, #4]
  5fe4e4:	ebfa1164 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe4e8:	e2841010 	add	r1, r4, #16	; 0x10
  5fe4ec:	e1a05000 	mov	r5, r0
  5fe4f0:	e5940004 	ldr	r0, [r4, #4]
  5fe4f4:	ebfa1160 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe4f8:	e2501000 	subs	r1, r0, #0	; 0x0
  5fe4fc:	0a000001 	beq	5fe508 <_ZN14ScriptCommands11ActorWalkTo5setupEv+0x34>
  5fe500:	e1a00005 	mov	r0, r5
  5fe504:	ebfddd51 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fe508:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fe50c:	e3e00609 	mvn	r0, #9437184	; 0x900000
  5fe510:	e3e01000 	mvn	r1, #0	; 0x0
  5fe514:	e18560d3 	ldrd	r6, [r5, r3]
  5fe518:	e0068000 	and	r8, r6, r0
  5fe51c:	e0079001 	and	r9, r7, r1
  5fe520:	e3a06702 	mov	r6, #524288	; 0x80000
  5fe524:	e3a07000 	mov	r7, #0	; 0x0
  5fe528:	e1880006 	orr	r0, r8, r6
  5fe52c:	e1891007 	orr	r1, r9, r7
  5fe530:	e18500f3 	strd	r0, [r5, r3]
  5fe534:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
