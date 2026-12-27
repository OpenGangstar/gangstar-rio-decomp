/* _ZN14ScriptCommands9ItemPlace5setupEv
 * ScriptCommands::ItemPlace::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3179
 * Address: 0x00606ab0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3179
 * Status: analysis listing
 */

00606ab0 <_ZN14ScriptCommands9ItemPlace5setupEv>:
  606ab0:	e92d4030 	push	{r4, r5, lr}
  606ab4:	e2801010 	add	r1, r0, #16	; 0x10
  606ab8:	e24dd014 	sub	sp, sp, #20	; 0x14
  606abc:	e1a04000 	mov	r4, r0
  606ac0:	e5900004 	ldr	r0, [r0, #4]
  606ac4:	e28d5004 	add	r5, sp, #4	; 0x4
  606ac8:	ebf9efeb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  606acc:	e5944014 	ldr	r4, [r4, #20]
  606ad0:	e1a01000 	mov	r1, r0
  606ad4:	e5903000 	ldr	r3, [r0]
  606ad8:	e1a00005 	mov	r0, r5
  606adc:	e1a0e00f 	mov	lr, pc
  606ae0:	e593f06c 	ldr	pc, [r3, #108]
  606ae4:	e1a00004 	mov	r0, r4
  606ae8:	e1a01005 	mov	r1, r5
  606aec:	ebfa1003 	bl	48ab00 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE>
  606af0:	e28dd014 	add	sp, sp, #20	; 0x14
  606af4:	e8bd8030 	pop	{r4, r5, pc}
