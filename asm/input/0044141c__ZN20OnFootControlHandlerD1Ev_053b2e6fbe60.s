/* _ZN20OnFootControlHandlerD1Ev
 * OnFootControlHandler::~OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19002
 * Address: 0x0044141c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19002
 * Status: analysis listing
 */

0044141c <_ZN20OnFootControlHandlerD1Ev>:
  44141c:	e59f302c 	ldr	r3, [pc, #44]	; 441450 <_ZN20OnFootControlHandlerD1Ev+0x34>
  441420:	e3a01000 	mov	r1, #0	; 0x0
  441424:	e59f2028 	ldr	r2, [pc, #40]	; 441454 <_ZN20OnFootControlHandlerD1Ev+0x38>
  441428:	e08f3003 	add	r3, pc, r3
  44142c:	e92d4010 	push	{r4, lr}
  441430:	e7932002 	ldr	r2, [r3, r2]
  441434:	e1a04000 	mov	r4, r0
  441438:	e5801004 	str	r1, [r0, #4]
  44143c:	e2822008 	add	r2, r2, #8	; 0x8
  441440:	e5802000 	str	r2, [r0]
  441444:	eb00009b 	bl	4416b8 <_ZN20OnFootControlHandler10deactivateEv>
  441448:	e1a00004 	mov	r0, r4
  44144c:	e8bd8010 	pop	{r4, pc}
  441450:	00a4407c 	.word	0x00a4407c
  441454:	00000c20 	.word	0x00000c20
