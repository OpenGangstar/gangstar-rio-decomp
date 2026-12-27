/* _ZN13ScriptManager14suspendScriptsEv
 * ScriptManager::suspendScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7772
 * Address: 0x0055709c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 7772
 * Status: analysis listing
 */

0055709c <_ZN13ScriptManager14suspendScriptsEv>:
  55709c:	e92d4070 	push	{r4, r5, r6, lr}
  5570a0:	e5902470 	ldr	r2, [r0, #1136]
  5570a4:	e1a05000 	mov	r5, r0
  5570a8:	e3520000 	cmp	r2, #0	; 0x0
  5570ac:	d8bd8070 	pople	{r4, r5, r6, pc}
  5570b0:	e3a04000 	mov	r4, #0	; 0x0
  5570b4:	ea000001 	b	5570c0 <_ZN13ScriptManager14suspendScriptsEv+0x24>
  5570b8:	e1540002 	cmp	r4, r2
  5570bc:	aa000009 	bge	5570e8 <_ZN13ScriptManager14suspendScriptsEv+0x4c>
  5570c0:	e5953458 	ldr	r3, [r5, #1112]
  5570c4:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5570c8:	e2844001 	add	r4, r4, #1	; 0x1
  5570cc:	e590301c 	ldr	r3, [r0, #28]
  5570d0:	e3530002 	cmp	r3, #2	; 0x2
  5570d4:	1afffff7 	bne	5570b8 <_ZN13ScriptManager14suspendScriptsEv+0x1c>
  5570d8:	ebfcb11c 	bl	483550 <_ZN6Script7suspendEv>
  5570dc:	e5952470 	ldr	r2, [r5, #1136]
  5570e0:	e1540002 	cmp	r4, r2
  5570e4:	bafffff5 	blt	5570c0 <_ZN13ScriptManager14suspendScriptsEv+0x24>
  5570e8:	e8bd8070 	pop	{r4, r5, r6, pc}
