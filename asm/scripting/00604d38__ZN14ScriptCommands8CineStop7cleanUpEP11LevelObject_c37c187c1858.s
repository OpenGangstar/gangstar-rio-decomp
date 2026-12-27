/* _ZN14ScriptCommands8CineStop7cleanUpEP11LevelObject
 * ScriptCommands::CineStop::cleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31759
 * Address: 0x00604d38  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31759
 * Status: analysis listing
 */

00604d38 <_ZN14ScriptCommands8CineStop7cleanUpEP11LevelObject>:
  604d38:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  604d3c:	e590304c 	ldr	r3, [r0, #76]
  604d40:	e3a06002 	mov	r6, #2	; 0x2
  604d44:	e3a07000 	mov	r7, #0	; 0x0
  604d48:	e1a04000 	mov	r4, r0
  604d4c:	e1c381d8 	ldrd	r8, [r3, #24]
  604d50:	e0082006 	and	r2, r8, r6
  604d54:	e0093007 	and	r3, r9, r7
  604d58:	e1921003 	orrs	r1, r2, r3
  604d5c:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  604d60:	e59f203c 	ldr	r2, [pc, #60]	; 604da4 <_ZN14ScriptCommands8CineStop7cleanUpEP11LevelObject+0x6c>
  604d64:	e5903850 	ldr	r3, [r0, #2128]
  604d68:	e79f2002 	ldr	r2, [pc, r2]
  604d6c:	e5922000 	ldr	r2, [r2]
  604d70:	e1520003 	cmp	r2, r3
  604d74:	18bd83d0 	popne	{r4, r6, r7, r8, r9, pc}
  604d78:	ebf71b27 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  604d7c:	e2501000 	subs	r1, r0, #0	; 0x0
  604d80:	18bd83d0 	popne	{r4, r6, r7, r8, r9, pc}
  604d84:	e5942008 	ldr	r2, [r4, #8]
  604d88:	e1a00004 	mov	r0, r4
  604d8c:	e5943000 	ldr	r3, [r4]
  604d90:	e3822080 	orr	r2, r2, #128	; 0x80
  604d94:	e5842008 	str	r2, [r4, #8]
  604d98:	e1a0e00f 	mov	lr, pc
  604d9c:	e593f0e0 	ldr	pc, [r3, #224]
  604da0:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  604da4:	00883e84 	.word	0x00883e84
