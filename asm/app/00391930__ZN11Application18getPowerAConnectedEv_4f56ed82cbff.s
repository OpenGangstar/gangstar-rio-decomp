/* _ZN11Application18getPowerAConnectedEv
 * Application::getPowerAConnected()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35341
 * Address: 0x00391930  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 35341
 * Status: analysis listing
 */

00391930 <_ZN11Application18getPowerAConnectedEv>:
  391930:	e3073b60 	movw	r3, #31584	; 0x7b60
  391934:	e3403001 	movt	r3, #1	; 0x1
  391938:	e7900003 	ldr	r0, [r0, r3]
  39193c:	e12fff1e 	bx	lr
