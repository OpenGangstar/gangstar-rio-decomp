/* _ZN14ScriptCommands9PropThrow5setupEv
 * ScriptCommands::PropThrow::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9328
 * Address: 0x0060d870  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9328
 * Status: analysis listing
 */

0060d870 <_ZN14ScriptCommands9PropThrow5setupEv>:
  60d870:	e92d4010 	push	{r4, lr}
  60d874:	e2801010 	add	r1, r0, #16	; 0x10
  60d878:	e5900004 	ldr	r0, [r0, #4]
  60d87c:	ebf9d47e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60d880:	e1a04000 	mov	r4, r0
  60d884:	ebfd751e 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  60d888:	e3500000 	cmp	r0, #0	; 0x0
  60d88c:	0a000009 	beq	60d8b8 <_ZN14ScriptCommands9PropThrow5setupEv+0x48>
  60d890:	ebf60d63 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  60d894:	e1a01004 	mov	r1, r4
  60d898:	e3a02004 	mov	r2, #4	; 0x4
  60d89c:	ebf8ff9c 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  60d8a0:	e2503000 	subs	r3, r0, #0	; 0x0
  60d8a4:	08bd8010 	popeq	{r4, pc}
  60d8a8:	e5933100 	ldr	r3, [r3, #256]
  60d8ac:	e3530000 	cmp	r3, #0	; 0x0
  60d8b0:	1a000004 	bne	60d8c8 <_ZN14ScriptCommands9PropThrow5setupEv+0x58>
  60d8b4:	e8bd8010 	pop	{r4, pc}
  60d8b8:	e5943000 	ldr	r3, [r4]
  60d8bc:	e1a00004 	mov	r0, r4
  60d8c0:	e1a0e00f 	mov	lr, pc
  60d8c4:	e593f164 	ldr	pc, [r3, #356]
  60d8c8:	e1a01004 	mov	r1, r4
  60d8cc:	e8bd4010 	pop	{r4, lr}
  60d8d0:	eaf8edf3 	b	4490a4 <_ZN6Weapon5shootEP9Character>
