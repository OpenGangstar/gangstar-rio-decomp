/* _ZN12FollowCamera4initEP11LevelObjecti
 * FollowCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7463
 * Address: 0x00506204  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 7463
 * Status: analysis listing
 */

00506204 <_ZN12FollowCamera4initEP11LevelObjecti>:
  506204:	e92d4010 	push	{r4, lr}
  506208:	e1a04000 	mov	r4, r0
  50620c:	ebfffed7 	bl	505d70 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  506210:	e3a03000 	mov	r3, #0	; 0x0
  506214:	e5c43020 	strb	r3, [r4, #32]
  506218:	e5c43048 	strb	r3, [r4, #72]
  50621c:	e8bd8010 	pop	{r4, pc}
