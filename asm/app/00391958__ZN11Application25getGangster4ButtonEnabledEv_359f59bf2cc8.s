/* _ZN11Application25getGangster4ButtonEnabledEv
 * Application::getGangster4ButtonEnabled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1876
 * Address: 0x00391958  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 1876
 * Status: analysis listing
 */

00391958 <_ZN11Application25getGangster4ButtonEnabledEv>:
  391958:	e3073b5c 	movw	r3, #31580	; 0x7b5c
  39195c:	e3403001 	movt	r3, #1	; 0x1
  391960:	e7d00003 	ldrb	r0, [r0, r3]
  391964:	e12fff1e 	bx	lr
