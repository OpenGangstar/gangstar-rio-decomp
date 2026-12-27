/* _ZNK13ScriptManager19getScriptFromSaveIDEii
 * ScriptManager::getScriptFromSaveID(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24231
 * Address: 0x00558530  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 24231
 * Status: analysis listing
 */

00558530 <_ZNK13ScriptManager19getScriptFromSaveIDEii>:
  558530:	e3520002 	cmp	r2, #2	; 0x2
  558534:	e1a03001 	mov	r3, r1
  558538:	0a000004 	beq	558550 <_ZNK13ScriptManager19getScriptFromSaveIDEii+0x20>
  55853c:	e59f1010 	ldr	r1, [pc, #16]	; 558554 <_ZNK13ScriptManager19getScriptFromSaveIDEii+0x24>
  558540:	e3a02000 	mov	r2, #0	; 0x0
  558544:	e79f1001 	ldr	r1, [pc, r1]
  558548:	e7911103 	ldr	r1, [r1, r3, lsl #2]
  55854c:	eafff878 	b	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  558550:	ea000009 	b	55857c <_ZNK13ScriptManager17getScriptFromHashEi>
  558554:	0092e39c 	.word	0x0092e39c
