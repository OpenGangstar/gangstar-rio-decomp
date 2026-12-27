/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerAConnected
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerAConnected
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27742
 * Address: 0x00547d48  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27742
 * Status: analysis listing
 */

00547d48 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerAConnected>:
  547d48:	e59f3014 	ldr	r3, [pc, #20]	; 547d64 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerAConnected+0x1c>
  547d4c:	e79f3003 	ldr	r3, [pc, r3]
  547d50:	e5930000 	ldr	r0, [r3]
  547d54:	e3500000 	cmp	r0, #0	; 0x0
  547d58:	012fff1e 	bxeq	lr
  547d5c:	e1a01002 	mov	r1, r2
  547d60:	eaf926ee 	b	391920 <_ZN11Application18setPowerAConnectedEi>
  547d64:	00941f38 	.word	0x00941f38
