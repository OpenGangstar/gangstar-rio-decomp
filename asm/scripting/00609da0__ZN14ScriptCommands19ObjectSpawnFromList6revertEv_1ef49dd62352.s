/* _ZN14ScriptCommands19ObjectSpawnFromList6revertEv
 * ScriptCommands::ObjectSpawnFromList::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 704
 * Address: 0x00609da0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 704
 * Status: analysis listing
 */

00609da0 <_ZN14ScriptCommands19ObjectSpawnFromList6revertEv>:
  609da0:	e92d4070 	push	{r4, r5, r6, lr}
  609da4:	e1a04000 	mov	r4, r0
  609da8:	e5900020 	ldr	r0, [r0, #32]
  609dac:	e3500000 	cmp	r0, #0	; 0x0
  609db0:	08bd8070 	popeq	{r4, r5, r6, pc}
  609db4:	ebf7090e 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  609db8:	e3500000 	cmp	r0, #0	; 0x0
  609dbc:	08bd8070 	popeq	{r4, r5, r6, pc}
  609dc0:	e59f3048 	ldr	r3, [pc, #72]	; 609e10 <_ZN14ScriptCommands19ObjectSpawnFromList6revertEv+0x70>
  609dc4:	e5941020 	ldr	r1, [r4, #32]
  609dc8:	e79f5003 	ldr	r5, [pc, r3]
  609dcc:	e1a00005 	mov	r0, r5
  609dd0:	ebff52d5 	bl	5de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>
  609dd4:	e1a00005 	mov	r0, r5
  609dd8:	e5941020 	ldr	r1, [r4, #32]
  609ddc:	e3a02000 	mov	r2, #0	; 0x0
  609de0:	ebff5384 	bl	5debf8 <_ZN17GameObjectManager16RequestOwnershipEP11LevelObjectP16LevelObjectOwner>
  609de4:	e5943020 	ldr	r3, [r4, #32]
  609de8:	e1a00005 	mov	r0, r5
  609dec:	e3a02000 	mov	r2, #0	; 0x0
  609df0:	e5931008 	ldr	r1, [r3, #8]
  609df4:	e3811b02 	orr	r1, r1, #2048	; 0x800
  609df8:	e5831008 	str	r1, [r3, #8]
  609dfc:	e5941020 	ldr	r1, [r4, #32]
  609e00:	ebff548b 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  609e04:	e3a03000 	mov	r3, #0	; 0x0
  609e08:	e5843020 	str	r3, [r4, #32]
  609e0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  609e10:	0087ecdc 	.word	0x0087ecdc
