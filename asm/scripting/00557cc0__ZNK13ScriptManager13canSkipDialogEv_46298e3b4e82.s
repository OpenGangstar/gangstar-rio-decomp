/* _ZNK13ScriptManager13canSkipDialogEv
 * ScriptManager::canSkipDialog() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36047
 * Address: 0x00557cc0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 36047
 * Status: analysis listing
 */

00557cc0 <_ZNK13ScriptManager13canSkipDialogEv>:
  557cc0:	e5903540 	ldr	r3, [r0, #1344]
  557cc4:	e3530000 	cmp	r3, #0	; 0x0
  557cc8:	13a00000 	movne	r0, #0	; 0x0
  557ccc:	05d004a0 	ldrbeq	r0, [r0, #1184]
  557cd0:	e12fff1e 	bx	lr
