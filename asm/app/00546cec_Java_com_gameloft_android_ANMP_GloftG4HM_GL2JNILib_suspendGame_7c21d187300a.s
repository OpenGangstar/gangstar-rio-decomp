/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29543
 * Address: 0x00546cec  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29543
 * Status: analysis listing
 */

00546cec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame>:
  546cec:	e59f001c 	ldr	r0, [pc, #28]	; 546d10 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame+0x24>
  546cf0:	e92d4010 	push	{r4, lr}
  546cf4:	e08f0000 	add	r0, pc, r0
  546cf8:	eb0ef882 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546cfc:	e59f3010 	ldr	r3, [pc, #16]	; 546d14 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame+0x28>
  546d00:	e79f3003 	ldr	r3, [pc, r3]
  546d04:	e5930000 	ldr	r0, [r3]
  546d08:	e8bd4010 	pop	{r4, lr}
  546d0c:	eaf95058 	b	39ae74 <_ZN11Application11suspendGameEv>
  546d10:	00800038 	.word	0x00800038
  546d14:	00942f84 	.word	0x00942f84
