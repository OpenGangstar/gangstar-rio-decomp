/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeVox
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeVox
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16022
 * Address: 0x00546d64  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16022
 * Status: analysis listing
 */

00546d64 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeVox>:
  546d64:	e59f0014 	ldr	r0, [pc, #20]	; 546d80 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeVox+0x1c>
  546d68:	e92d4010 	push	{r4, lr}
  546d6c:	e08f0000 	add	r0, pc, r0
  546d70:	eb0ef864 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546d74:	ebf927ed 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  546d78:	e8bd4010 	pop	{r4, lr}
  546d7c:	eaffe991 	b	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  546d80:	00800000 	.word	0x00800000
