/* _ZN11Application19isGamePadBtnPressedEi
 * Application::isGamePadBtnPressed(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6605
 * Address: 0x003916cc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 6605
 * Status: analysis listing
 */

003916cc <_ZN11Application19isGamePadBtnPressedEi>:
  3916cc:	e35100ff 	cmp	r1, #255	; 0xff
  3916d0:	90801001 	addls	r1, r0, r1
  3916d4:	83a00000 	movhi	r0, #0	; 0x0
  3916d8:	92811b5e 	addls	r1, r1, #96256	; 0x17800
  3916dc:	92811e36 	addls	r1, r1, #864	; 0x360
  3916e0:	95d10004 	ldrbls	r0, [r1, #4]
  3916e4:	e12fff1e 	bx	lr
