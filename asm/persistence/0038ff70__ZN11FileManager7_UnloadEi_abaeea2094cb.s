/* _ZN11FileManager7_UnloadEi
 * FileManager::_Unload(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25841
 * Address: 0x0038ff70  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 25841
 * Status: analysis listing
 */

0038ff70 <_ZN11FileManager7_UnloadEi>:
  38ff70:	e92d4070 	push	{r4, r5, r6, lr}
  38ff74:	e5903008 	ldr	r3, [r0, #8]
  38ff78:	e0835201 	add	r5, r3, r1, lsl #4
  38ff7c:	e7934201 	ldr	r4, [r3, r1, lsl #4]
  38ff80:	e2444001 	sub	r4, r4, #1	; 0x1
  38ff84:	e7834201 	str	r4, [r3, r1, lsl #4]
  38ff88:	e3540000 	cmp	r4, #0	; 0x0
  38ff8c:	18bd8070 	popne	{r4, r5, r6, pc}
  38ff90:	e5950004 	ldr	r0, [r5, #4]
  38ff94:	eb069851 	bl	5360e0 <_ZN10FileStream6UnloadEPv>
  38ff98:	e5854004 	str	r4, [r5, #4]
  38ff9c:	e8bd8070 	pop	{r4, r5, r6, pc}
