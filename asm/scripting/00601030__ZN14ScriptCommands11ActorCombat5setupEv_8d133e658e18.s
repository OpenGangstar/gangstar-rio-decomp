/* _ZN14ScriptCommands11ActorCombat5setupEv
 * ScriptCommands::ActorCombat::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5635
 * Address: 0x00601030  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5635
 * Status: analysis listing
 */

00601030 <_ZN14ScriptCommands11ActorCombat5setupEv>:
  601030:	e92d4010 	push	{r4, lr}
  601034:	e2801010 	add	r1, r0, #16	; 0x10
  601038:	e5900004 	ldr	r0, [r0, #4]
  60103c:	ebfa068e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601040:	e5902960 	ldr	r2, [r0, #2400]
  601044:	e3520000 	cmp	r2, #0	; 0x0
  601048:	18bd8010 	popne	{r4, pc}
  60104c:	e5903000 	ldr	r3, [r0]
  601050:	e3a01005 	mov	r1, #5	; 0x5
  601054:	e1a0e00f 	mov	lr, pc
  601058:	e593f028 	ldr	pc, [r3, #40]
  60105c:	e8bd8010 	pop	{r4, pc}
