/* _ZNK13ScriptManager9getScriptEiN6Script5eTypeE
 * ScriptManager::getScript(int, Script::eType) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29990
 * Address: 0x00556700  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 29990
 * Status: analysis listing
 */

00556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>:
  556700:	e3510000 	cmp	r1, #0	; 0x0
  556704:	aa000001 	bge	556710 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE+0x10>
  556708:	e3a00000 	mov	r0, #0	; 0x0
  55670c:	e12fff1e 	bx	lr
  556710:	e2823f47 	add	r3, r2, #284	; 0x11c
  556714:	e7903103 	ldr	r3, [r0, r3, lsl #2]
  556718:	e1510003 	cmp	r1, r3
  55671c:	aafffff9 	bge	556708 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE+0x8>
  556720:	e2822f45 	add	r2, r2, #276	; 0x114
  556724:	e2822002 	add	r2, r2, #2	; 0x2
  556728:	e7903102 	ldr	r3, [r0, r2, lsl #2]
  55672c:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  556730:	e12fff1e 	bx	lr
