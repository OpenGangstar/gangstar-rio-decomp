/* _ZN14ScriptCommands22SystemWaitForStreaming7cleanUpEP11LevelObject
 * ScriptCommands::SystemWaitForStreaming::cleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9069
 * Address: 0x00613330  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9069
 * Status: analysis listing
 */

00613330 <_ZN14ScriptCommands22SystemWaitForStreaming7cleanUpEP11LevelObject>:
  613330:	e92d40d0 	push	{r4, r6, r7, lr}
  613334:	e590304c 	ldr	r3, [r0, #76]
  613338:	e3a01000 	mov	r1, #0	; 0x0
  61333c:	e1a04000 	mov	r4, r0
  613340:	e3a00002 	mov	r0, #2	; 0x2
  613344:	e1c361d8 	ldrd	r6, [r3, #24]
  613348:	e0062000 	and	r2, r6, r0
  61334c:	e0073001 	and	r3, r7, r1
  613350:	e1921003 	orrs	r1, r2, r3
  613354:	08bd80d0 	popeq	{r4, r6, r7, pc}
  613358:	e2840e55 	add	r0, r4, #1360	; 0x550
  61335c:	e2800004 	add	r0, r0, #4	; 0x4
  613360:	eb001295 	bl	617dbc <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x20c>
  613364:	e3a03000 	mov	r3, #0	; 0x0
  613368:	e5c436b0 	strb	r3, [r4, #1712]
  61336c:	e8bd80d0 	pop	{r4, r6, r7, pc}
