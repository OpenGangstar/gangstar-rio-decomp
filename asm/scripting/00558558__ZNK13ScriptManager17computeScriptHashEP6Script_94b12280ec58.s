/* _ZNK13ScriptManager17computeScriptHashEP6Script
 * ScriptManager::computeScriptHash(Script*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34657
 * Address: 0x00558558  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34657
 * Status: analysis listing
 */

00558558 <_ZNK13ScriptManager17computeScriptHashEP6Script>:
  558558:	e92d4010 	push	{r4, lr}
  55855c:	eb000ab7 	bl	55b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>
  558560:	e1a04000 	mov	r4, r0
  558564:	ebf85ffe 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  558568:	e1a01004 	mov	r1, r4
  55856c:	e1a02000 	mov	r2, r0
  558570:	e3a00000 	mov	r0, #0	; 0x0
  558574:	e8bd4010 	pop	{r4, lr}
  558578:	eaf863bf 	b	37147c <_ZN3glf11GlobalsBaseD1Ev-0xcc>
