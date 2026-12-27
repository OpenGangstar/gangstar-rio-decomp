/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetGangster4ButtonSwitch
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetGangster4ButtonSwitch
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1291
 * Address: 0x00547d68  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1291
 * Status: analysis listing
 */

00547d68 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetGangster4ButtonSwitch>:
  547d68:	e59f3014 	ldr	r3, [pc, #20]	; 547d84 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetGangster4ButtonSwitch+0x1c>
  547d6c:	e79f3003 	ldr	r3, [pc, r3]
  547d70:	e5930000 	ldr	r0, [r3]
  547d74:	e3500000 	cmp	r0, #0	; 0x0
  547d78:	012fff1e 	bxeq	lr
  547d7c:	e1a01002 	mov	r1, r2
  547d80:	eaf926ee 	b	391940 <_ZN11Application25setGangster4ButtonEnabledEi>
  547d84:	00941f18 	.word	0x00941f18
