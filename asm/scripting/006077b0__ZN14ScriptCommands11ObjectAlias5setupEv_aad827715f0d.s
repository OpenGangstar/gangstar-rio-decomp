/* _ZN14ScriptCommands11ObjectAlias5setupEv
 * ScriptCommands::ObjectAlias::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2338
 * Address: 0x006077b0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2338
 * Status: analysis listing
 */

006077b0 <_ZN14ScriptCommands11ObjectAlias5setupEv>:
  6077b0:	e92d4070 	push	{r4, r5, r6, lr}
  6077b4:	e2801014 	add	r1, r0, #20	; 0x14
  6077b8:	e1a04000 	mov	r4, r0
  6077bc:	e5900004 	ldr	r0, [r0, #4]
  6077c0:	ebf9ecad 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6077c4:	e59f3028 	ldr	r3, [pc, #40]	; 6077f4 <_ZN14ScriptCommands11ObjectAlias5setupEv+0x44>
  6077c8:	e5941010 	ldr	r1, [r4, #16]
  6077cc:	e79f6003 	ldr	r6, [pc, r3]
  6077d0:	e1a05000 	mov	r5, r0
  6077d4:	e1a02000 	mov	r2, r0
  6077d8:	e1a00006 	mov	r0, r6
  6077dc:	ebff5b52 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  6077e0:	e1a00006 	mov	r0, r6
  6077e4:	e1a01005 	mov	r1, r5
  6077e8:	e5942004 	ldr	r2, [r4, #4]
  6077ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  6077f0:	eaff5d00 	b	5debf8 <_ZN17GameObjectManager16RequestOwnershipEP11LevelObjectP16LevelObjectOwner>
  6077f4:	008812d8 	.word	0x008812d8
