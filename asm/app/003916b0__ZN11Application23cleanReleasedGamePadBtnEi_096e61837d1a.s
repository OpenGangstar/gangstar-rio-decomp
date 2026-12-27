/* _ZN11Application23cleanReleasedGamePadBtnEi
 * Application::cleanReleasedGamePadBtn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17599
 * Address: 0x003916b0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 17599
 * Status: analysis listing
 */

003916b0 <_ZN11Application23cleanReleasedGamePadBtnEi>:
  3916b0:	e35100ff 	cmp	r1, #255	; 0xff
  3916b4:	90801001 	addls	r1, r0, r1
  3916b8:	93a03000 	movls	r3, #0	; 0x0
  3916bc:	92811b5f 	addls	r1, r1, #97280	; 0x17c00
  3916c0:	92811060 	addls	r1, r1, #96	; 0x60
  3916c4:	95c13004 	strbls	r3, [r1, #4]
  3916c8:	e12fff1e 	bx	lr
