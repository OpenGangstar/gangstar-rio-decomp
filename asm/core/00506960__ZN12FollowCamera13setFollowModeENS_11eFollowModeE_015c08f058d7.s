/* _ZN12FollowCamera13setFollowModeENS_11eFollowModeE
 * FollowCamera::setFollowMode(FollowCamera::eFollowMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3738
 * Address: 0x00506960  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 3738
 * Status: analysis listing
 */

00506960 <_ZN12FollowCamera13setFollowModeENS_11eFollowModeE>:
  506960:	e5801064 	str	r1, [r0, #100]
  506964:	e3a02000 	mov	r2, #0	; 0x0
  506968:	e5901004 	ldr	r1, [r0, #4]
  50696c:	eafffcff 	b	505d70 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE>
