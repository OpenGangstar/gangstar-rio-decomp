/* _ZN14ScriptCommands13ObjectDisable6revertEv
 * ScriptCommands::ObjectDisable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35792
 * Address: 0x00607bb4  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35792
 * Status: analysis listing
 */

00607bb4 <_ZN14ScriptCommands13ObjectDisable6revertEv>:
  607bb4:	e92d4010 	push	{r4, lr}
  607bb8:	e2801010 	add	r1, r0, #16	; 0x10
  607bbc:	e1a04000 	mov	r4, r0
  607bc0:	e5900004 	ldr	r0, [r0, #4]
  607bc4:	ebf9ebac 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607bc8:	e2501000 	subs	r1, r0, #0	; 0x0
  607bcc:	0a000009 	beq	607bf8 <_ZN14ScriptCommands13ObjectDisable6revertEv+0x44>
  607bd0:	e591304c 	ldr	r3, [r1, #76]
  607bd4:	e5933010 	ldr	r3, [r3, #16]
  607bd8:	e353000f 	cmp	r3, #15	; 0xf
  607bdc:	03a03001 	moveq	r3, #1	; 0x1
  607be0:	05c130e4 	strbeq	r3, [r1, #228]
  607be4:	08bd8010 	popeq	{r4, pc}
  607be8:	e59f3028 	ldr	r3, [pc, #40]	; 607c18 <_ZN14ScriptCommands13ObjectDisable6revertEv+0x64>
  607bec:	e79f0003 	ldr	r0, [pc, r3]
  607bf0:	e8bd4010 	pop	{r4, lr}
  607bf4:	eaff5ce5 	b	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  607bf8:	e5940014 	ldr	r0, [r4, #20]
  607bfc:	eb00083d 	bl	609cf8 <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi>
  607c00:	e59f3014 	ldr	r3, [pc, #20]	; 607c1c <_ZN14ScriptCommands13ObjectDisable6revertEv+0x68>
  607c04:	e5941010 	ldr	r1, [r4, #16]
  607c08:	e1a02000 	mov	r2, r0
  607c0c:	e79f0003 	ldr	r0, [pc, r3]
  607c10:	e8bd4010 	pop	{r4, lr}
  607c14:	eaff5a44 	b	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  607c18:	00880eb8 	.word	0x00880eb8
  607c1c:	00880e98 	.word	0x00880e98
