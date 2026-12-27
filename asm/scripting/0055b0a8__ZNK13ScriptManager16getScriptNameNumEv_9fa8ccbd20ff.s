/* _ZNK13ScriptManager16getScriptNameNumEv
 * ScriptManager::getScriptNameNum() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23911
 * Address: 0x0055b0a8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 23911
 * Status: analysis listing
 */

0055b0a8 <_ZNK13ScriptManager16getScriptNameNumEv>:
  55b0a8:	e5903584 	ldr	r3, [r0, #1412]
  55b0ac:	e5900588 	ldr	r0, [r0, #1416]
  55b0b0:	e0630000 	rsb	r0, r3, r0
  55b0b4:	e1a00140 	asr	r0, r0, #2
  55b0b8:	e12fff1e 	bx	lr
