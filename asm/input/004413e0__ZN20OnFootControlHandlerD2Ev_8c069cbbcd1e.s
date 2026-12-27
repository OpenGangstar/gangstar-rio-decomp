/* _ZN20OnFootControlHandlerD2Ev
 * OnFootControlHandler::~OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31051
 * Address: 0x004413e0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31051
 * Status: analysis listing
 */

004413e0 <_ZN20OnFootControlHandlerD2Ev>:
  4413e0:	e59f302c 	ldr	r3, [pc, #44]	; 441414 <_ZN20OnFootControlHandlerD2Ev+0x34>
  4413e4:	e3a01000 	mov	r1, #0	; 0x0
  4413e8:	e59f2028 	ldr	r2, [pc, #40]	; 441418 <_ZN20OnFootControlHandlerD2Ev+0x38>
  4413ec:	e08f3003 	add	r3, pc, r3
  4413f0:	e92d4010 	push	{r4, lr}
  4413f4:	e7932002 	ldr	r2, [r3, r2]
  4413f8:	e1a04000 	mov	r4, r0
  4413fc:	e5801004 	str	r1, [r0, #4]
  441400:	e2822008 	add	r2, r2, #8	; 0x8
  441404:	e5802000 	str	r2, [r0]
  441408:	eb0000aa 	bl	4416b8 <_ZN20OnFootControlHandler10deactivateEv>
  44140c:	e1a00004 	mov	r0, r4
  441410:	e8bd8010 	pop	{r4, pc}
  441414:	00a440b8 	.word	0x00a440b8
  441418:	00000c20 	.word	0x00000c20
