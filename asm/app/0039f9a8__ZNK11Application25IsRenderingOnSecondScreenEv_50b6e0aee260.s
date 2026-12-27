/* _ZNK11Application25IsRenderingOnSecondScreenEv
 * Application::IsRenderingOnSecondScreen() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11447
 * Address: 0x0039f9a8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 11447
 * Status: analysis listing
 */

0039f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>:
  39f9a8:	e3073b3c 	movw	r3, #31548	; 0x7b3c
  39f9ac:	e3403001 	movt	r3, #1	; 0x1
  39f9b0:	e7d00003 	ldrb	r0, [r0, r3]
  39f9b4:	e12fff1e 	bx	lr
