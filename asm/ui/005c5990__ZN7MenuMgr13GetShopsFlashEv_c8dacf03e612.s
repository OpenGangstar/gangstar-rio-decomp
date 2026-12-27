/* _ZN7MenuMgr13GetShopsFlashEv
 * MenuMgr::GetShopsFlash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34530
 * Address: 0x005c5990  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34530
 * Status: analysis listing
 */

005c5990 <_ZN7MenuMgr13GetShopsFlashEv>:
  5c5990:	e92d4010 	push	{r4, lr}
  5c5994:	e59030b0 	ldr	r3, [r0, #176]
  5c5998:	e1a04000 	mov	r4, r0
  5c599c:	e3530000 	cmp	r3, #0	; 0x0
  5c59a0:	0a000001 	beq	5c59ac <_ZN7MenuMgr13GetShopsFlashEv+0x1c>
  5c59a4:	e1a00003 	mov	r0, r3
  5c59a8:	e8bd8010 	pop	{r4, pc}
  5c59ac:	eb000002 	bl	5c59bc <_ZN7MenuMgr14LoadShopsFlashEv>
  5c59b0:	e59430b0 	ldr	r3, [r4, #176]
  5c59b4:	e1a00003 	mov	r0, r3
  5c59b8:	e8bd8010 	pop	{r4, pc}
