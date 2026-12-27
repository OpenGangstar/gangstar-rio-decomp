/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeIsSlideChanged
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeIsSlideChanged
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8597
 * Address: 0x0037318c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8597
 * Status: analysis listing
 */

0037318c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeIsSlideChanged>:
  37318c:	e2520000 	subs	r0, r2, #0	; 0x0
  373190:	13a00001 	movne	r0, #1	; 0x1
  373194:	e92d4010 	push	{r4, lr}
  373198:	eb000443 	bl	3742ac <_ZN3glf18slideChange_XPERIAEb>
  37319c:	e3a00001 	mov	r0, #1	; 0x1
  3731a0:	e8bd8010 	pop	{r4, pc}
