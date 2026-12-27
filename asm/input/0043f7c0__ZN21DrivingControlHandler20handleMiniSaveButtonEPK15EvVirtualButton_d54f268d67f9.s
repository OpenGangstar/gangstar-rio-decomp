/* _ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleMiniSaveButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35667
 * Address: 0x0043f7c0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35667
 * Status: analysis listing
 */

0043f7c0 <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>:
  43f7c0:	e92d4070 	push	{r4, r5, r6, lr}
  43f7c4:	e5913008 	ldr	r3, [r1, #8]
  43f7c8:	e3530002 	cmp	r3, #2	; 0x2
  43f7cc:	18bd8070 	popne	{r4, r5, r6, pc}
  43f7d0:	ebfd45c1 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  43f7d4:	e59f102c 	ldr	r1, [pc, #44]	; 43f808 <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0x48>
  43f7d8:	e3a0205f 	mov	r2, #95	; 0x5f
  43f7dc:	e3a03001 	mov	r3, #1	; 0x1
  43f7e0:	e08f1001 	add	r1, pc, r1
  43f7e4:	e1a04000 	mov	r4, r0
  43f7e8:	e3a00004 	mov	r0, #4	; 0x4
  43f7ec:	ebfd32ae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43f7f0:	e1a05000 	mov	r5, r0
  43f7f4:	ebfe0edb 	bl	3c3368 <_ZN10GSMinisaveC1Ev>
  43f7f8:	e1a00004 	mov	r0, r4
  43f7fc:	e1a01005 	mov	r1, r5
  43f800:	e8bd4070 	pop	{r4, r5, r6, lr}
  43f804:	eafd9a7e 	b	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  43f808:	008eac70 	.word	0x008eac70
