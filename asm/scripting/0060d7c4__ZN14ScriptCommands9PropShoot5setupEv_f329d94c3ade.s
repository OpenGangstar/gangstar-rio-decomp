/* _ZN14ScriptCommands9PropShoot5setupEv
 * ScriptCommands::PropShoot::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2058
 * Address: 0x0060d7c4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2058
 * Status: analysis listing
 */

0060d7c4 <_ZN14ScriptCommands9PropShoot5setupEv>:
  60d7c4:	e92d4010 	push	{r4, lr}
  60d7c8:	e2801010 	add	r1, r0, #16	; 0x10
  60d7cc:	e5900004 	ldr	r0, [r0, #4]
  60d7d0:	ebf9d4a9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60d7d4:	e5903000 	ldr	r3, [r0]
  60d7d8:	e1a04000 	mov	r4, r0
  60d7dc:	e1a0e00f 	mov	lr, pc
  60d7e0:	e593f164 	ldr	pc, [r3, #356]
  60d7e4:	e1a01004 	mov	r1, r4
  60d7e8:	e8bd4010 	pop	{r4, lr}
  60d7ec:	eaf8ee2c 	b	4490a4 <_ZN6Weapon5shootEP9Character>
