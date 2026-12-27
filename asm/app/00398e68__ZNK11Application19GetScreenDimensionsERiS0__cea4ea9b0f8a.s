/* _ZNK11Application19GetScreenDimensionsERiS0_
 * Application::GetScreenDimensions(int&, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35388
 * Address: 0x00398e68  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 35388
 * Status: analysis listing
 */

00398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>:
  398e68:	e59f301c 	ldr	r3, [pc, #28]	; 398e8c <_ZNK11Application19GetScreenDimensionsERiS0_+0x24>
  398e6c:	e79f3003 	ldr	r3, [pc, r3]
  398e70:	e5933000 	ldr	r3, [r3]
  398e74:	e5813000 	str	r3, [r1]
  398e78:	e59f3010 	ldr	r3, [pc, #16]	; 398e90 <_ZNK11Application19GetScreenDimensionsERiS0_+0x28>
  398e7c:	e79f3003 	ldr	r3, [pc, r3]
  398e80:	e5933000 	ldr	r3, [r3]
  398e84:	e5823000 	str	r3, [r2]
  398e88:	e12fff1e 	bx	lr
  398e8c:	00aed79c 	.word	0x00aed79c
  398e90:	00aee1d8 	.word	0x00aee1d8
