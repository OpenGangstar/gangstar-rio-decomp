/* _ZN14ScriptCommands19ObjectSpawnFromList5setupEv
 * ScriptCommands::ObjectSpawnFromList::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27648
 * Address: 0x00609c40  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27648
 * Status: analysis listing
 */

00609c40 <_ZN14ScriptCommands19ObjectSpawnFromList5setupEv>:
  609c40:	e92d4070 	push	{r4, r5, r6, lr}
  609c44:	e1a04000 	mov	r4, r0
  609c48:	e5905018 	ldr	r5, [r0, #24]
  609c4c:	ebf59e25 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  609c50:	e5941014 	ldr	r1, [r4, #20]
  609c54:	ebf5de2f 	bl	381518 <__aeabi_uidivmod>
  609c58:	e5940004 	ldr	r0, [r4, #4]
  609c5c:	e7955101 	ldr	r5, [r5, r1, lsl #2]
  609c60:	e2841010 	add	r1, r4, #16	; 0x10
  609c64:	ebf9e384 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609c68:	e1a06000 	mov	r6, r0
  609c6c:	e1a00005 	mov	r0, r5
  609c70:	eb000020 	bl	609cf8 <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi>
  609c74:	e59f3074 	ldr	r3, [pc, #116]	; 609cf0 <_ZN14ScriptCommands19ObjectSpawnFromList5setupEv+0xb0>
  609c78:	e79f5003 	ldr	r5, [pc, r3]
  609c7c:	e1a01000 	mov	r1, r0
  609c80:	e5840020 	str	r0, [r4, #32]
  609c84:	e1a00005 	mov	r0, r5
  609c88:	ebff54c0 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  609c8c:	e1a00005 	mov	r0, r5
  609c90:	e594101c 	ldr	r1, [r4, #28]
  609c94:	e5942020 	ldr	r2, [r4, #32]
  609c98:	ebff5223 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  609c9c:	e1a00005 	mov	r0, r5
  609ca0:	e5941020 	ldr	r1, [r4, #32]
  609ca4:	e5942004 	ldr	r2, [r4, #4]
  609ca8:	ebff53d2 	bl	5debf8 <_ZN17GameObjectManager16RequestOwnershipEP11LevelObjectP16LevelObjectOwner>
  609cac:	e59f3040 	ldr	r3, [pc, #64]	; 609cf4 <_ZN14ScriptCommands19ObjectSpawnFromList5setupEv+0xb4>
  609cb0:	e79f3003 	ldr	r3, [pc, r3]
  609cb4:	e5d33000 	ldrb	r3, [r3]
  609cb8:	e3530000 	cmp	r3, #0	; 0x0
  609cbc:	0a000004 	beq	609cd4 <_ZN14ScriptCommands19ObjectSpawnFromList5setupEv+0x94>
  609cc0:	e5943020 	ldr	r3, [r4, #32]
  609cc4:	e1a00003 	mov	r0, r3
  609cc8:	e5933000 	ldr	r3, [r3]
  609ccc:	e1a0e00f 	mov	lr, pc
  609cd0:	e593f0fc 	ldr	pc, [r3, #252]
  609cd4:	e5943020 	ldr	r3, [r4, #32]
  609cd8:	e1a01006 	mov	r1, r6
  609cdc:	e1a00003 	mov	r0, r3
  609ce0:	e5933000 	ldr	r3, [r3]
  609ce4:	e1a0e00f 	mov	lr, pc
  609ce8:	e593f088 	ldr	pc, [r3, #136]
  609cec:	e8bd8070 	pop	{r4, r5, r6, pc}
  609cf0:	0087ee2c 	.word	0x0087ee2c
  609cf4:	0087f370 	.word	0x0087f370
