/* _ZN14ScriptCommands11ObjectAlias6revertEv
 * ScriptCommands::ObjectAlias::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30695
 * Address: 0x006077f8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30695
 * Status: analysis listing
 */

006077f8 <_ZN14ScriptCommands11ObjectAlias6revertEv>:
  6077f8:	e92d4010 	push	{r4, lr}
  6077fc:	e2801014 	add	r1, r0, #20	; 0x14
  607800:	e5900004 	ldr	r0, [r0, #4]
  607804:	ebf9ec9c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607808:	e59f300c 	ldr	r3, [pc, #12]	; 60781c <_ZN14ScriptCommands11ObjectAlias6revertEv+0x24>
  60780c:	e1a01000 	mov	r1, r0
  607810:	e79f0003 	ldr	r0, [pc, r3]
  607814:	e8bd4010 	pop	{r4, lr}
  607818:	eaff5c43 	b	5de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>
  60781c:	00881294 	.word	0x00881294
