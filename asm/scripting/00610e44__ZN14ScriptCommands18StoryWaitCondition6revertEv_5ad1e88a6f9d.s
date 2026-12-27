/* _ZN14ScriptCommands18StoryWaitCondition6revertEv
 * ScriptCommands::StoryWaitCondition::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11569
 * Address: 0x00610e44  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11569
 * Status: analysis listing
 */

00610e44 <_ZN14ScriptCommands18StoryWaitCondition6revertEv>:
  610e44:	e92d4010 	push	{r4, lr}
  610e48:	e1a04000 	mov	r4, r0
  610e4c:	e5901014 	ldr	r1, [r0, #20]
  610e50:	ebffffcf 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e54:	e1a00004 	mov	r0, r4
  610e58:	e594101c 	ldr	r1, [r4, #28]
  610e5c:	ebffffcc 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e60:	e1a00004 	mov	r0, r4
  610e64:	e5941020 	ldr	r1, [r4, #32]
  610e68:	ebffffc9 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e6c:	e1a00004 	mov	r0, r4
  610e70:	e5941024 	ldr	r1, [r4, #36]
  610e74:	ebffffc6 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e78:	e1a00004 	mov	r0, r4
  610e7c:	e5941028 	ldr	r1, [r4, #40]
  610e80:	ebffffc3 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e84:	e1a00004 	mov	r0, r4
  610e88:	e594102c 	ldr	r1, [r4, #44]
  610e8c:	ebffffc0 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e90:	e1a00004 	mov	r0, r4
  610e94:	e5941030 	ldr	r1, [r4, #48]
  610e98:	ebffffbd 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610e9c:	e1a00004 	mov	r0, r4
  610ea0:	e5941034 	ldr	r1, [r4, #52]
  610ea4:	ebffffba 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610ea8:	e1a00004 	mov	r0, r4
  610eac:	e5941038 	ldr	r1, [r4, #56]
  610eb0:	ebffffb7 	bl	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
  610eb4:	e1a00004 	mov	r0, r4
  610eb8:	e5941018 	ldr	r1, [r4, #24]
  610ebc:	e8bd4010 	pop	{r4, lr}
  610ec0:	eaffffb3 	b	610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>
