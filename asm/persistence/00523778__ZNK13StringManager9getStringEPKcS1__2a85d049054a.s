/* _ZNK13StringManager9getStringEPKcS1_
 * StringManager::getString(char const*, char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6161
 * Address: 0x00523778  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6161
 * Status: analysis listing
 */

00523778 <_ZNK13StringManager9getStringEPKcS1_>:
  523778:	e92d4010 	push	{r4, lr}
  52377c:	e1a04000 	mov	r4, r0
  523780:	ebffffb7 	bl	523664 <_ZNK13StringManager11getStringIdEPKcS1_>
  523784:	e1a01000 	mov	r1, r0
  523788:	e1a00004 	mov	r0, r4
  52378c:	e8bd4010 	pop	{r4, lr}
  523790:	ea00036c 	b	524548 <_ZNK13StringManager9getStringEi>
