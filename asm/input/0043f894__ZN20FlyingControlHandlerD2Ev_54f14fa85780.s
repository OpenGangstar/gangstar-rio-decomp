/* _ZN20FlyingControlHandlerD2Ev
 * FlyingControlHandler::~FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29443
 * Address: 0x0043f894  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29443
 * Status: analysis listing
 */

0043f894 <_ZN20FlyingControlHandlerD2Ev>:
  43f894:	e59f302c 	ldr	r3, [pc, #44]	; 43f8c8 <_ZN20FlyingControlHandlerD2Ev+0x34>
  43f898:	e3a01000 	mov	r1, #0	; 0x0
  43f89c:	e59f2028 	ldr	r2, [pc, #40]	; 43f8cc <_ZN20FlyingControlHandlerD2Ev+0x38>
  43f8a0:	e08f3003 	add	r3, pc, r3
  43f8a4:	e92d4010 	push	{r4, lr}
  43f8a8:	e7932002 	ldr	r2, [r3, r2]
  43f8ac:	e1a04000 	mov	r4, r0
  43f8b0:	e5801004 	str	r1, [r0, #4]
  43f8b4:	e2822008 	add	r2, r2, #8	; 0x8
  43f8b8:	e5802000 	str	r2, [r0]
  43f8bc:	eb0000b7 	bl	43fba0 <_ZN20FlyingControlHandler10deactivateEv>
  43f8c0:	e1a00004 	mov	r0, r4
  43f8c4:	e8bd8010 	pop	{r4, pc}
  43f8c8:	00a45c04 	.word	0x00a45c04
  43f8cc:	00001970 	.word	0x00001970
