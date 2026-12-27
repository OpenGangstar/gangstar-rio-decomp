/* _ZN20SniperControlHandlerC2Ev
 * SniperControlHandler::SniperControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15049
 * Address: 0x00442178  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15049
 * Status: analysis listing
 */

00442178 <_ZN20SniperControlHandlerC2Ev>:
  442178:	e59f3014 	ldr	r3, [pc, #20]	; 442194 <_ZN20SniperControlHandlerC2Ev+0x1c>
  44217c:	e59f2014 	ldr	r2, [pc, #20]	; 442198 <_ZN20SniperControlHandlerC2Ev+0x20>
  442180:	e08f3003 	add	r3, pc, r3
  442184:	e7932002 	ldr	r2, [r3, r2]
  442188:	e2822008 	add	r2, r2, #8	; 0x8
  44218c:	e5802000 	str	r2, [r0]
  442190:	e12fff1e 	bx	lr
  442194:	00a43324 	.word	0x00a43324
  442198:	00002288 	.word	0x00002288
