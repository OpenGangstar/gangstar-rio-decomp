/* _ZNK12EventManager10raiseAsyncEPK6IEvent
 * EventManager::raiseAsync(IEvent const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14767
 * Address: 0x005c8f78  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14767
 * Status: analysis listing
 */

005c8f78 <_ZNK12EventManager10raiseAsyncEPK6IEvent>:
  5c8f78:	e92d4070 	push	{r4, r5, r6, lr}
  5c8f7c:	e280401c 	add	r4, r0, #28	; 0x1c
  5c8f80:	e3a0000c 	mov	r0, #12	; 0xc
  5c8f84:	e1a05001 	mov	r5, r1
  5c8f88:	ebf70cf6 	bl	38c368 <_Z11CustomAllocj>
  5c8f8c:	e1a01004 	mov	r1, r4
  5c8f90:	e3700008 	cmn	r0, #8	; 0x8
  5c8f94:	15805008 	strne	r5, [r0, #8]
  5c8f98:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c8f9c:	ea19c91f 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
