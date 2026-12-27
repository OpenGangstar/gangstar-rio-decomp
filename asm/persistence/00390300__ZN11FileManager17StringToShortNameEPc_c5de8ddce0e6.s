/* _ZN11FileManager17StringToShortNameEPc
 * FileManager::StringToShortName(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8742
 * Address: 0x00390300  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 8742
 * Status: analysis listing
 */

00390300 <_ZN11FileManager17StringToShortNameEPc>:
  390300:	e92d4010 	push	{r4, lr}
  390304:	e1a04000 	mov	r4, r0
  390308:	ebff8095 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  39030c:	e1a01000 	mov	r1, r0
  390310:	e1a00004 	mov	r0, r4
  390314:	e8bd4010 	pop	{r4, lr}
  390318:	eaffffff 	b	39031c <_ZN11FileManager17StringToShortNameEPci>
