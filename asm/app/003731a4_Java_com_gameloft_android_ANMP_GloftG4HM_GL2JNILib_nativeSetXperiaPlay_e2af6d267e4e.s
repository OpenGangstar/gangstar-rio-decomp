/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetXperiaPlay
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetXperiaPlay
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16496
 * Address: 0x003731a4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16496
 * Status: analysis listing
 */

003731a4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetXperiaPlay>:
  3731a4:	e2520000 	subs	r0, r2, #0	; 0x0
  3731a8:	13a00001 	movne	r0, #1	; 0x1
  3731ac:	e92d4010 	push	{r4, lr}
  3731b0:	eb00044b 	bl	3742e4 <_ZN3glf13setXperiaPlayEb>
  3731b4:	e3a00001 	mov	r0, #1	; 0x1
  3731b8:	e8bd8010 	pop	{r4, pc}
