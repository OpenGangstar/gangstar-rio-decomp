/* _ZN11FileManager16StringToBaseNameEPc
 * FileManager::StringToBaseName(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7105
 * Address: 0x00390364  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 7105
 * Status: analysis listing
 */

00390364 <_ZN11FileManager16StringToBaseNameEPc>:
  390364:	e92d4010 	push	{r4, lr}
  390368:	e1a04000 	mov	r4, r0
  39036c:	ebff807c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  390370:	e1a01000 	mov	r1, r0
  390374:	e1a00004 	mov	r0, r4
  390378:	e8bd4010 	pop	{r4, lr}
  39037c:	eaffffff 	b	390380 <_ZN11FileManager16StringToBaseNameEPci>
