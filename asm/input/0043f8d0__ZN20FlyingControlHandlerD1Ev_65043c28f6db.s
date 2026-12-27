/* _ZN20FlyingControlHandlerD1Ev
 * FlyingControlHandler::~FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3237
 * Address: 0x0043f8d0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3237
 * Status: analysis listing
 */

0043f8d0 <_ZN20FlyingControlHandlerD1Ev>:
  43f8d0:	e59f302c 	ldr	r3, [pc, #44]	; 43f904 <_ZN20FlyingControlHandlerD1Ev+0x34>
  43f8d4:	e3a01000 	mov	r1, #0	; 0x0
  43f8d8:	e59f2028 	ldr	r2, [pc, #40]	; 43f908 <_ZN20FlyingControlHandlerD1Ev+0x38>
  43f8dc:	e08f3003 	add	r3, pc, r3
  43f8e0:	e92d4010 	push	{r4, lr}
  43f8e4:	e7932002 	ldr	r2, [r3, r2]
  43f8e8:	e1a04000 	mov	r4, r0
  43f8ec:	e5801004 	str	r1, [r0, #4]
  43f8f0:	e2822008 	add	r2, r2, #8	; 0x8
  43f8f4:	e5802000 	str	r2, [r0]
  43f8f8:	eb0000a8 	bl	43fba0 <_ZN20FlyingControlHandler10deactivateEv>
  43f8fc:	e1a00004 	mov	r0, r4
  43f900:	e8bd8010 	pop	{r4, pc}
  43f904:	00a45bc8 	.word	0x00a45bc8
  43f908:	00001970 	.word	0x00001970
