/* _ZN11Application25setGangster4ButtonEnabledEi
 * Application::setGangster4ButtonEnabled(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30231
 * Address: 0x00391940  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 30231
 * Status: analysis listing
 */

00391940 <_ZN11Application25setGangster4ButtonEnabledEi>:
  391940:	e3073b5c 	movw	r3, #31580	; 0x7b5c
  391944:	e2511000 	subs	r1, r1, #0	; 0x0
  391948:	13a01001 	movne	r1, #1	; 0x1
  39194c:	e3403001 	movt	r3, #1	; 0x1
  391950:	e7c01003 	strb	r1, [r0, r3]
  391954:	e12fff1e 	bx	lr
