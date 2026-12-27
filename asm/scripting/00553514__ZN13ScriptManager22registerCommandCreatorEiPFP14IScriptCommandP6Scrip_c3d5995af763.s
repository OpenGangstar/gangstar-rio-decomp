/* _ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE
 * ScriptManager::registerCommandCreator(int, IScriptCommand* (*)(Script*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21270
 * Address: 0x00553514  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 21270
 * Status: analysis listing
 */

00553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>:
  553514:	e3003109 	movw	r3, #265	; 0x109
  553518:	e1510003 	cmp	r1, r3
  55351c:	8a000005 	bhi	553538 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE+0x24>
  553520:	e281100c 	add	r1, r1, #12	; 0xc
  553524:	e7903101 	ldr	r3, [r0, r1, lsl #2]
  553528:	e3530000 	cmp	r3, #0	; 0x0
  55352c:	07802101 	streq	r2, [r0, r1, lsl #2]
  553530:	03a00001 	moveq	r0, #1	; 0x1
  553534:	012fff1e 	bxeq	lr
  553538:	e3a00000 	mov	r0, #0	; 0x0
  55353c:	e12fff1e 	bx	lr
