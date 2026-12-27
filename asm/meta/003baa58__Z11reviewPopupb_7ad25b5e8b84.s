/* _Z11reviewPopupb
 * reviewPopup(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31282
 * Address: 0x003baa58  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:reviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31282
 * Status: analysis listing
 */

003baa58 <_Z11reviewPopupb>:
  3baa58:	e92d4010 	push	{r4, lr}
  3baa5c:	ebff57ea 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3baa60:	e3a04001 	mov	r4, #1	; 0x1
  3baa64:	e5c040df 	strb	r4, [r0, #223]
  3baa68:	ebff57e7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3baa6c:	e5c040de 	strb	r4, [r0, #222]
  3baa70:	e8bd8010 	pop	{r4, pc}
