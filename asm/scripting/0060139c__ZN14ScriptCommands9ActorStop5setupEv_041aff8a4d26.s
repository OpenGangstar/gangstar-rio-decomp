/* _ZN14ScriptCommands9ActorStop5setupEv
 * ScriptCommands::ActorStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35784
 * Address: 0x0060139c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35784
 * Status: analysis listing
 */

0060139c <_ZN14ScriptCommands9ActorStop5setupEv>:
  60139c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6013a0:	e2801010 	add	r1, r0, #16	; 0x10
  6013a4:	e5900004 	ldr	r0, [r0, #4]
  6013a8:	e3e0671e 	mvn	r6, #7864320	; 0x780000
  6013ac:	ebfa05b2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6013b0:	e30038b8 	movw	r3, #2232	; 0x8b8
  6013b4:	e3e07000 	mvn	r7, #0	; 0x0
  6013b8:	e18080d3 	ldrd	r8, [r0, r3]
  6013bc:	e0084006 	and	r4, r8, r6
  6013c0:	e0095007 	and	r5, r9, r7
  6013c4:	e18040f3 	strd	r4, [r0, r3]
  6013c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
