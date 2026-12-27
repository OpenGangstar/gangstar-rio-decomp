/* _ZN13ScriptManager20resumeRunningScriptsEv
 * ScriptManager::resumeRunningScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13158
 * Address: 0x005571a0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 13158
 * Status: analysis listing
 */

005571a0 <_ZN13ScriptManager20resumeRunningScriptsEv>:
  5571a0:	e92d4070 	push	{r4, r5, r6, lr}
  5571a4:	e5902470 	ldr	r2, [r0, #1136]
  5571a8:	e1a05000 	mov	r5, r0
  5571ac:	e3520000 	cmp	r2, #0	; 0x0
  5571b0:	d8bd8070 	pople	{r4, r5, r6, pc}
  5571b4:	e3a04000 	mov	r4, #0	; 0x0
  5571b8:	ea000001 	b	5571c4 <_ZN13ScriptManager20resumeRunningScriptsEv+0x24>
  5571bc:	e1540002 	cmp	r4, r2
  5571c0:	aa00000b 	bge	5571f4 <_ZN13ScriptManager20resumeRunningScriptsEv+0x54>
  5571c4:	e5953458 	ldr	r3, [r5, #1112]
  5571c8:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5571cc:	e2844001 	add	r4, r4, #1	; 0x1
  5571d0:	e590301c 	ldr	r3, [r0, #28]
  5571d4:	e3530005 	cmp	r3, #5	; 0x5
  5571d8:	1afffff7 	bne	5571bc <_ZN13ScriptManager20resumeRunningScriptsEv+0x1c>
  5571dc:	e3e02000 	mvn	r2, #0	; 0x0
  5571e0:	e3a01002 	mov	r1, #2	; 0x2
  5571e4:	ebfcb0c1 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  5571e8:	e5952470 	ldr	r2, [r5, #1136]
  5571ec:	e1540002 	cmp	r4, r2
  5571f0:	bafffff3 	blt	5571c4 <_ZN13ScriptManager20resumeRunningScriptsEv+0x24>
  5571f4:	e8bd8070 	pop	{r4, r5, r6, pc}
