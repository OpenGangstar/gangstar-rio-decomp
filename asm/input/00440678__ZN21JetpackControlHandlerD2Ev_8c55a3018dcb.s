/* _ZN21JetpackControlHandlerD2Ev
 * JetpackControlHandler::~JetpackControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20132
 * Address: 0x00440678  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20132
 * Status: analysis listing
 */

00440678 <_ZN21JetpackControlHandlerD2Ev>:
  440678:	e59f302c 	ldr	r3, [pc, #44]	; 4406ac <_ZN21JetpackControlHandlerD2Ev+0x34>
  44067c:	e3a01000 	mov	r1, #0	; 0x0
  440680:	e59f2028 	ldr	r2, [pc, #40]	; 4406b0 <_ZN21JetpackControlHandlerD2Ev+0x38>
  440684:	e08f3003 	add	r3, pc, r3
  440688:	e92d4010 	push	{r4, lr}
  44068c:	e7932002 	ldr	r2, [r3, r2]
  440690:	e1a04000 	mov	r4, r0
  440694:	e5801004 	str	r1, [r0, #4]
  440698:	e2822008 	add	r2, r2, #8	; 0x8
  44069c:	e5802000 	str	r2, [r0]
  4406a0:	eb00009d 	bl	44091c <_ZN21JetpackControlHandler10deactivateEv>
  4406a4:	e1a00004 	mov	r0, r4
  4406a8:	e8bd8010 	pop	{r4, pc}
  4406ac:	00a44e20 	.word	0x00a44e20
  4406b0:	00001024 	.word	0x00001024
