/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendVox
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendVox
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11943
 * Address: 0x00546d44  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11943
 * Status: analysis listing
 */

00546d44 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendVox>:
  546d44:	e59f0014 	ldr	r0, [pc, #20]	; 546d60 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendVox+0x1c>
  546d48:	e92d4010 	push	{r4, lr}
  546d4c:	e08f0000 	add	r0, pc, r0
  546d50:	eb0ef86c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546d54:	ebf927f5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  546d58:	e8bd4010 	pop	{r4, lr}
  546d5c:	eaffe95c 	b	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  546d60:	0080000c 	.word	0x0080000c
