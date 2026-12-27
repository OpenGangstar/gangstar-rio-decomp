/* _ZN14ScriptCommands17ObjectRemoveAlias5setupEv
 * ScriptCommands::ObjectRemoveAlias::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19384
 * Address: 0x00608bbc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19384
 * Status: analysis listing
 */

00608bbc <_ZN14ScriptCommands17ObjectRemoveAlias5setupEv>:
  608bbc:	e92d4010 	push	{r4, lr}
  608bc0:	e2801010 	add	r1, r0, #16	; 0x10
  608bc4:	e5900004 	ldr	r0, [r0, #4]
  608bc8:	ebf9e7ab 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  608bcc:	e59f300c 	ldr	r3, [pc, #12]	; 608be0 <_ZN14ScriptCommands17ObjectRemoveAlias5setupEv+0x24>
  608bd0:	e1a01000 	mov	r1, r0
  608bd4:	e79f0003 	ldr	r0, [pc, r3]
  608bd8:	e8bd4010 	pop	{r4, lr}
  608bdc:	eaff5752 	b	5de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>
  608be0:	0087fed0 	.word	0x0087fed0
