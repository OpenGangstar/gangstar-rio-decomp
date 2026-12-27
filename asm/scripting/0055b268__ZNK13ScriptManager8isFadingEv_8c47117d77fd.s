/* _ZNK13ScriptManager8isFadingEv
 * ScriptManager::isFading() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34869
 * Address: 0x0055b268  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34869
 * Status: analysis listing
 */

0055b268 <_ZNK13ScriptManager8isFadingEv>:
  55b268:	e59f3010 	ldr	r3, [pc, #16]	; 55b280 <_ZNK13ScriptManager8isFadingEv+0x18>
  55b26c:	e79f3003 	ldr	r3, [pc, r3]
  55b270:	e5930000 	ldr	r0, [r3]
  55b274:	e2500000 	subs	r0, r0, #0	; 0x0
  55b278:	13a00001 	movne	r0, #1	; 0x1
  55b27c:	e12fff1e 	bx	lr
  55b280:	0092d608 	.word	0x0092d608
