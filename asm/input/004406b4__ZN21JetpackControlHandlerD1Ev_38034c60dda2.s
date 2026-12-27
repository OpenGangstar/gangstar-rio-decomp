/* _ZN21JetpackControlHandlerD1Ev
 * JetpackControlHandler::~JetpackControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8508
 * Address: 0x004406b4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8508
 * Status: analysis listing
 */

004406b4 <_ZN21JetpackControlHandlerD1Ev>:
  4406b4:	e59f302c 	ldr	r3, [pc, #44]	; 4406e8 <_ZN21JetpackControlHandlerD1Ev+0x34>
  4406b8:	e3a01000 	mov	r1, #0	; 0x0
  4406bc:	e59f2028 	ldr	r2, [pc, #40]	; 4406ec <_ZN21JetpackControlHandlerD1Ev+0x38>
  4406c0:	e08f3003 	add	r3, pc, r3
  4406c4:	e92d4010 	push	{r4, lr}
  4406c8:	e7932002 	ldr	r2, [r3, r2]
  4406cc:	e1a04000 	mov	r4, r0
  4406d0:	e5801004 	str	r1, [r0, #4]
  4406d4:	e2822008 	add	r2, r2, #8	; 0x8
  4406d8:	e5802000 	str	r2, [r0]
  4406dc:	eb00008e 	bl	44091c <_ZN21JetpackControlHandler10deactivateEv>
  4406e0:	e1a00004 	mov	r0, r4
  4406e4:	e8bd8010 	pop	{r4, pc}
  4406e8:	00a44de4 	.word	0x00a44de4
  4406ec:	00001024 	.word	0x00001024
