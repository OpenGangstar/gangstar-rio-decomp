/* _ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleMiniSaveButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33404
 * Address: 0x00442070  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33404
 * Status: analysis listing
 */

00442070 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>:
  442070:	e92d4070 	push	{r4, r5, r6, lr}
  442074:	e5913008 	ldr	r3, [r1, #8]
  442078:	e3530002 	cmp	r3, #2	; 0x2
  44207c:	18bd8070 	popne	{r4, r5, r6, pc}
  442080:	ebfd3b95 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  442084:	e59f102c 	ldr	r1, [pc, #44]	; 4420b8 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0x48>
  442088:	e3a0205f 	mov	r2, #95	; 0x5f
  44208c:	e3a03001 	mov	r3, #1	; 0x1
  442090:	e08f1001 	add	r1, pc, r1
  442094:	e1a04000 	mov	r4, r0
  442098:	e3a00004 	mov	r0, #4	; 0x4
  44209c:	ebfd2882 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4420a0:	e1a05000 	mov	r5, r0
  4420a4:	ebfe04af 	bl	3c3368 <_ZN10GSMinisaveC1Ev>
  4420a8:	e1a00004 	mov	r0, r4
  4420ac:	e1a01005 	mov	r1, r5
  4420b0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4420b4:	eafd9052 	b	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  4420b8:	008e83c0 	.word	0x008e83c0
