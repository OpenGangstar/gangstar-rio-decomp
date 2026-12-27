/* _ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE
 * ScriptManager::addScript(Script*, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31098
 * Address: 0x0055658c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 31098
 * Status: analysis listing
 */

0055658c <_ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE>:
  55658c:	e282cf47 	add	ip, r2, #284	; 0x11c
  556590:	e1a03000 	mov	r3, r0
  556594:	e0800102 	add	r0, r0, r2, lsl #2
  556598:	e92d0030 	push	{r4, r5}
  55659c:	e5900464 	ldr	r0, [r0, #1124]
  5565a0:	e793410c 	ldr	r4, [r3, ip, lsl #2]
  5565a4:	e1540000 	cmp	r4, r0
  5565a8:	b2822f45 	addlt	r2, r2, #276	; 0x114
  5565ac:	b3a00001 	movlt	r0, #1	; 0x1
  5565b0:	b2822002 	addlt	r2, r2, #2	; 0x2
  5565b4:	b0845000 	addlt	r5, r4, r0
  5565b8:	a3a00000 	movge	r0, #0	; 0x0
  5565bc:	b7932102 	ldrlt	r2, [r3, r2, lsl #2]
  5565c0:	b7821104 	strlt	r1, [r2, r4, lsl #2]
  5565c4:	b783510c 	strlt	r5, [r3, ip, lsl #2]
  5565c8:	e8bd0030 	pop	{r4, r5}
  5565cc:	e12fff1e 	bx	lr
