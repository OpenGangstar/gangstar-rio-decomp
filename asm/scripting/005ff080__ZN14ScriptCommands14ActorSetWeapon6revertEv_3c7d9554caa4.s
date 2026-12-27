/* _ZN14ScriptCommands14ActorSetWeapon6revertEv
 * ScriptCommands::ActorSetWeapon::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 788
 * Address: 0x005ff080  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 788
 * Status: analysis listing
 */

005ff080 <_ZN14ScriptCommands14ActorSetWeapon6revertEv>:
  5ff080:	e92d4070 	push	{r4, r5, r6, lr}
  5ff084:	e2801014 	add	r1, r0, #20	; 0x14
  5ff088:	e1a04000 	mov	r4, r0
  5ff08c:	e5900004 	ldr	r0, [r0, #4]
  5ff090:	ebfa0e79 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff094:	e2505000 	subs	r5, r0, #0	; 0x0
  5ff098:	08bd8070 	popeq	{r4, r5, r6, pc}
  5ff09c:	ebf64760 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5ff0a0:	e594101c 	ldr	r1, [r4, #28]
  5ff0a4:	ebf937e3 	bl	44d038 <_ZN13WeaponManager14getWeaponClassEi>
  5ff0a8:	e1a06000 	mov	r6, r0
  5ff0ac:	ebf6475c 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5ff0b0:	e1a01006 	mov	r1, r6
  5ff0b4:	ebf93795 	bl	44cf10 <_ZN13WeaponManager26getCurrentlyEquippedWeaponEi>
  5ff0b8:	e3500000 	cmp	r0, #0	; 0x0
  5ff0bc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5ff0c0:	e1a00005 	mov	r0, r5
  5ff0c4:	e594101c 	ldr	r1, [r4, #28]
  5ff0c8:	e5953000 	ldr	r3, [r5]
  5ff0cc:	e1a0e00f 	mov	lr, pc
  5ff0d0:	e593f120 	ldr	pc, [r3, #288]
  5ff0d4:	e8bd8070 	pop	{r4, r5, r6, pc}
