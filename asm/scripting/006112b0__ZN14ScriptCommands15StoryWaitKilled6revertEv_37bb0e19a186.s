/* _ZN14ScriptCommands15StoryWaitKilled6revertEv
 * ScriptCommands::StoryWaitKilled::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16966
 * Address: 0x006112b0  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16966
 * Status: analysis listing
 */

006112b0 <_ZN14ScriptCommands15StoryWaitKilled6revertEv>:
  6112b0:	e92d4010 	push	{r4, lr}
  6112b4:	e1a04000 	mov	r4, r0
  6112b8:	e5901014 	ldr	r1, [r0, #20]
  6112bc:	ebffffbe 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112c0:	e1a00004 	mov	r0, r4
  6112c4:	e594101c 	ldr	r1, [r4, #28]
  6112c8:	ebffffbb 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112cc:	e1a00004 	mov	r0, r4
  6112d0:	e5941020 	ldr	r1, [r4, #32]
  6112d4:	ebffffb8 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112d8:	e1a00004 	mov	r0, r4
  6112dc:	e5941024 	ldr	r1, [r4, #36]
  6112e0:	ebffffb5 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112e4:	e1a00004 	mov	r0, r4
  6112e8:	e5941028 	ldr	r1, [r4, #40]
  6112ec:	ebffffb2 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112f0:	e1a00004 	mov	r0, r4
  6112f4:	e594102c 	ldr	r1, [r4, #44]
  6112f8:	ebffffaf 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  6112fc:	e1a00004 	mov	r0, r4
  611300:	e5941030 	ldr	r1, [r4, #48]
  611304:	ebffffac 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  611308:	e1a00004 	mov	r0, r4
  61130c:	e5941034 	ldr	r1, [r4, #52]
  611310:	ebffffa9 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  611314:	e1a00004 	mov	r0, r4
  611318:	e5941038 	ldr	r1, [r4, #56]
  61131c:	ebffffa6 	bl	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  611320:	e1a00004 	mov	r0, r4
  611324:	e5941018 	ldr	r1, [r4, #24]
  611328:	e8bd4010 	pop	{r4, lr}
  61132c:	eaffffa2 	b	6111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
