/* _ZN21DrivingControlHandlerD1Ev
 * DrivingControlHandler::~DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5173
 * Address: 0x0043ea24  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5173
 * Status: analysis listing
 */

0043ea24 <_ZN21DrivingControlHandlerD1Ev>:
  43ea24:	e59f302c 	ldr	r3, [pc, #44]	; 43ea58 <_ZN21DrivingControlHandlerD1Ev+0x34>
  43ea28:	e3a01000 	mov	r1, #0	; 0x0
  43ea2c:	e59f2028 	ldr	r2, [pc, #40]	; 43ea5c <_ZN21DrivingControlHandlerD1Ev+0x38>
  43ea30:	e08f3003 	add	r3, pc, r3
  43ea34:	e92d4010 	push	{r4, lr}
  43ea38:	e7932002 	ldr	r2, [r3, r2]
  43ea3c:	e1a04000 	mov	r4, r0
  43ea40:	e5801004 	str	r1, [r0, #4]
  43ea44:	e2822008 	add	r2, r2, #8	; 0x8
  43ea48:	e5802000 	str	r2, [r0]
  43ea4c:	eb000081 	bl	43ec58 <_ZN21DrivingControlHandler10deactivateEv>
  43ea50:	e1a00004 	mov	r0, r4
  43ea54:	e8bd8010 	pop	{r4, pc}
  43ea58:	00a46a74 	.word	0x00a46a74
  43ea5c:	00003e1c 	.word	0x00003e1c
