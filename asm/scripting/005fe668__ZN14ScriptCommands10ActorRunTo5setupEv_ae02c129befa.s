/* _ZN14ScriptCommands10ActorRunTo5setupEv
 * ScriptCommands::ActorRunTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28418
 * Address: 0x005fe668  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28418
 * Status: analysis listing
 */

005fe668 <_ZN14ScriptCommands10ActorRunTo5setupEv>:
  5fe668:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fe66c:	e2801014 	add	r1, r0, #20	; 0x14
  5fe670:	e1a04000 	mov	r4, r0
  5fe674:	e5900004 	ldr	r0, [r0, #4]
  5fe678:	ebfa10ff 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe67c:	e2841010 	add	r1, r4, #16	; 0x10
  5fe680:	e1a05000 	mov	r5, r0
  5fe684:	e5940004 	ldr	r0, [r4, #4]
  5fe688:	ebfa10fb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe68c:	e2501000 	subs	r1, r0, #0	; 0x0
  5fe690:	0a000001 	beq	5fe69c <_ZN14ScriptCommands10ActorRunTo5setupEv+0x34>
  5fe694:	e1a00005 	mov	r0, r5
  5fe698:	ebfddcec 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fe69c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fe6a0:	e3e00722 	mvn	r0, #8912896	; 0x880000
  5fe6a4:	e3e01000 	mvn	r1, #0	; 0x0
  5fe6a8:	e18560d3 	ldrd	r6, [r5, r3]
  5fe6ac:	e0068000 	and	r8, r6, r0
  5fe6b0:	e0079001 	and	r9, r7, r1
  5fe6b4:	e3a06601 	mov	r6, #1048576	; 0x100000
  5fe6b8:	e3a07000 	mov	r7, #0	; 0x0
  5fe6bc:	e1880006 	orr	r0, r8, r6
  5fe6c0:	e1891007 	orr	r1, r9, r7
  5fe6c4:	e18500f3 	strd	r0, [r5, r3]
  5fe6c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
