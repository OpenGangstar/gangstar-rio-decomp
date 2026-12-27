/* _ZN21DrivingControlHandlerD2Ev
 * DrivingControlHandler::~DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11743
 * Address: 0x0043e9e8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11743
 * Status: analysis listing
 */

0043e9e8 <_ZN21DrivingControlHandlerD2Ev>:
  43e9e8:	e59f302c 	ldr	r3, [pc, #44]	; 43ea1c <_ZN21DrivingControlHandlerD2Ev+0x34>
  43e9ec:	e3a01000 	mov	r1, #0	; 0x0
  43e9f0:	e59f2028 	ldr	r2, [pc, #40]	; 43ea20 <_ZN21DrivingControlHandlerD2Ev+0x38>
  43e9f4:	e08f3003 	add	r3, pc, r3
  43e9f8:	e92d4010 	push	{r4, lr}
  43e9fc:	e7932002 	ldr	r2, [r3, r2]
  43ea00:	e1a04000 	mov	r4, r0
  43ea04:	e5801004 	str	r1, [r0, #4]
  43ea08:	e2822008 	add	r2, r2, #8	; 0x8
  43ea0c:	e5802000 	str	r2, [r0]
  43ea10:	eb000090 	bl	43ec58 <_ZN21DrivingControlHandler10deactivateEv>
  43ea14:	e1a00004 	mov	r0, r4
  43ea18:	e8bd8010 	pop	{r4, pc}
  43ea1c:	00a46ab0 	.word	0x00a46ab0
  43ea20:	00003e1c 	.word	0x00003e1c
