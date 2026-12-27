/* _ZN20SniperControlHandlerD1Ev
 * SniperControlHandler::~SniperControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7506
 * Address: 0x004421fc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7506
 * Status: analysis listing
 */

004421fc <_ZN20SniperControlHandlerD1Ev>:
  4421fc:	e59f302c 	ldr	r3, [pc, #44]	; 442230 <_ZN20SniperControlHandlerD1Ev+0x34>
  442200:	e3a01000 	mov	r1, #0	; 0x0
  442204:	e59f2028 	ldr	r2, [pc, #40]	; 442234 <_ZN20SniperControlHandlerD1Ev+0x38>
  442208:	e08f3003 	add	r3, pc, r3
  44220c:	e92d4010 	push	{r4, lr}
  442210:	e7932002 	ldr	r2, [r3, r2]
  442214:	e1a04000 	mov	r4, r0
  442218:	e5801004 	str	r1, [r0, #4]
  44221c:	e2822008 	add	r2, r2, #8	; 0x8
  442220:	e5802000 	str	r2, [r0]
  442224:	eb0000dd 	bl	4425a0 <_ZN20SniperControlHandler10deactivateEv>
  442228:	e1a00004 	mov	r0, r4
  44222c:	e8bd8010 	pop	{r4, pc}
  442230:	00a4329c 	.word	0x00a4329c
  442234:	00002288 	.word	0x00002288
