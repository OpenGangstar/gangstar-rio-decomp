/* _ZN11Application22cleanPressedGamePadBtnEi
 * Application::cleanPressedGamePadBtn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14395
 * Address: 0x00391694  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 14395
 * Status: analysis listing
 */

00391694 <_ZN11Application22cleanPressedGamePadBtnEi>:
  391694:	e35100ff 	cmp	r1, #255	; 0xff
  391698:	90801001 	addls	r1, r0, r1
  39169c:	93a03000 	movls	r3, #0	; 0x0
  3916a0:	92811b5e 	addls	r1, r1, #96256	; 0x17800
  3916a4:	92811e36 	addls	r1, r1, #864	; 0x360
  3916a8:	95c13004 	strbls	r3, [r1, #4]
  3916ac:	e12fff1e 	bx	lr
