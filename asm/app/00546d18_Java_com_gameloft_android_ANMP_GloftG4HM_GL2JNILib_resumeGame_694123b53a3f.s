/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28929
 * Address: 0x00546d18  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28929
 * Status: analysis listing
 */

00546d18 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame>:
  546d18:	e59f001c 	ldr	r0, [pc, #28]	; 546d3c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame+0x24>
  546d1c:	e92d4010 	push	{r4, lr}
  546d20:	e08f0000 	add	r0, pc, r0
  546d24:	eb0ef877 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546d28:	e59f3010 	ldr	r3, [pc, #16]	; 546d40 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame+0x28>
  546d2c:	e79f3003 	ldr	r3, [pc, r3]
  546d30:	e5930000 	ldr	r0, [r3]
  546d34:	e8bd4010 	pop	{r4, lr}
  546d38:	eaf9542e 	b	39bdf8 <_ZN11Application10resumeGameEv>
  546d3c:	00800024 	.word	0x00800024
  546d40:	00942f58 	.word	0x00942f58
