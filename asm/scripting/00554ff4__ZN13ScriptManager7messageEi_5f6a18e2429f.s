/* _ZN13ScriptManager7messageEi
 * ScriptManager::message(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29638
 * Address: 0x00554ff4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 29638
 * Status: analysis listing
 */

00554ff4 <_ZN13ScriptManager7messageEi>:
  554ff4:	e92d4010 	push	{r4, lr}
  554ff8:	e1a04001 	mov	r4, r1
  554ffc:	ebfc2fa6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555000:	e1a01004 	mov	r1, r4
  555004:	e5900004 	ldr	r0, [r0, #4]
  555008:	e8bd4010 	pop	{r4, lr}
  55500c:	ea01da83 	b	5cba20 <_ZN7Mission7messageEi>
