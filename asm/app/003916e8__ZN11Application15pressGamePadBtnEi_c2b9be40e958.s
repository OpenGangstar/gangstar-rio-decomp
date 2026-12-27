/* _ZN11Application15pressGamePadBtnEi
 * Application::pressGamePadBtn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34193
 * Address: 0x003916e8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 34193
 * Status: analysis listing
 */

003916e8 <_ZN11Application15pressGamePadBtnEi>:
  3916e8:	e35100ff 	cmp	r1, #255	; 0xff
  3916ec:	90801001 	addls	r1, r0, r1
  3916f0:	93a03001 	movls	r3, #1	; 0x1
  3916f4:	92811b5e 	addls	r1, r1, #96256	; 0x17800
  3916f8:	92811e36 	addls	r1, r1, #864	; 0x360
  3916fc:	95c13004 	strbls	r3, [r1, #4]
  391700:	e12fff1e 	bx	lr
