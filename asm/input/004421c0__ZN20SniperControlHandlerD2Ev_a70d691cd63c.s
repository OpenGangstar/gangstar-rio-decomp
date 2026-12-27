/* _ZN20SniperControlHandlerD2Ev
 * SniperControlHandler::~SniperControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19151
 * Address: 0x004421c0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19151
 * Status: analysis listing
 */

004421c0 <_ZN20SniperControlHandlerD2Ev>:
  4421c0:	e59f302c 	ldr	r3, [pc, #44]	; 4421f4 <_ZN20SniperControlHandlerD2Ev+0x34>
  4421c4:	e3a01000 	mov	r1, #0	; 0x0
  4421c8:	e59f2028 	ldr	r2, [pc, #40]	; 4421f8 <_ZN20SniperControlHandlerD2Ev+0x38>
  4421cc:	e08f3003 	add	r3, pc, r3
  4421d0:	e92d4010 	push	{r4, lr}
  4421d4:	e7932002 	ldr	r2, [r3, r2]
  4421d8:	e1a04000 	mov	r4, r0
  4421dc:	e5801004 	str	r1, [r0, #4]
  4421e0:	e2822008 	add	r2, r2, #8	; 0x8
  4421e4:	e5802000 	str	r2, [r0]
  4421e8:	eb0000ec 	bl	4425a0 <_ZN20SniperControlHandler10deactivateEv>
  4421ec:	e1a00004 	mov	r0, r4
  4421f0:	e8bd8010 	pop	{r4, pc}
  4421f4:	00a432d8 	.word	0x00a432d8
  4421f8:	00002288 	.word	0x00002288
