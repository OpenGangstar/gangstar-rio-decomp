/* _ZN11Application18setPowerAConnectedEi
 * Application::setPowerAConnected(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18937
 * Address: 0x00391920  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 18937
 * Status: analysis listing
 */

00391920 <_ZN11Application18setPowerAConnectedEi>:
  391920:	e3073b60 	movw	r3, #31584	; 0x7b60
  391924:	e3403001 	movt	r3, #1	; 0x1
  391928:	e7801003 	str	r1, [r0, r3]
  39192c:	e12fff1e 	bx	lr
