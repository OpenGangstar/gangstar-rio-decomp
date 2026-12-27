/* _ZN13ScriptManager13resumeScriptsEv
 * ScriptManager::resumeScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2873
 * Address: 0x005570ec  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 2873
 * Status: analysis listing
 */

005570ec <_ZN13ScriptManager13resumeScriptsEv>:
  5570ec:	e92d4070 	push	{r4, r5, r6, lr}
  5570f0:	e5902470 	ldr	r2, [r0, #1136]
  5570f4:	e1a05000 	mov	r5, r0
  5570f8:	e3520000 	cmp	r2, #0	; 0x0
  5570fc:	d8bd8070 	pople	{r4, r5, r6, pc}
  557100:	e3a04000 	mov	r4, #0	; 0x0
  557104:	ea000001 	b	557110 <_ZN13ScriptManager13resumeScriptsEv+0x24>
  557108:	e1540002 	cmp	r4, r2
  55710c:	aa000009 	bge	557138 <_ZN13ScriptManager13resumeScriptsEv+0x4c>
  557110:	e5953458 	ldr	r3, [r5, #1112]
  557114:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  557118:	e2844001 	add	r4, r4, #1	; 0x1
  55711c:	e590301c 	ldr	r3, [r0, #28]
  557120:	e3530004 	cmp	r3, #4	; 0x4
  557124:	1afffff7 	bne	557108 <_ZN13ScriptManager13resumeScriptsEv+0x1c>
  557128:	ebfcb118 	bl	483590 <_ZN6Script6resumeEv>
  55712c:	e5952470 	ldr	r2, [r5, #1136]
  557130:	e1540002 	cmp	r4, r2
  557134:	bafffff5 	blt	557110 <_ZN13ScriptManager13resumeScriptsEv+0x24>
  557138:	e8bd8070 	pop	{r4, r5, r6, pc}
