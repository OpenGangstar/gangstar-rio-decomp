/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28103
 * Address: 0x003731bc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28103
 * Status: analysis listing
 */

003731bc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp>:
  3731bc:	e92d4010 	push	{r4, lr}
  3731c0:	e1a03002 	mov	r3, r2
  3731c4:	e1a04002 	mov	r4, r2
  3731c8:	e59f1020 	ldr	r1, [pc, #32]	; 3731f0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp+0x34>
  3731cc:	e59f2020 	ldr	r2, [pc, #32]	; 3731f4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp+0x38>
  3731d0:	e3a00004 	mov	r0, #4	; 0x4
  3731d4:	e08f1001 	add	r1, pc, r1
  3731d8:	e08f2002 	add	r2, pc, r2
  3731dc:	ebfff5b2 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  3731e0:	e1a00004 	mov	r0, r4
  3731e4:	eb0003fa 	bl	3741d4 <_ZN3glf14onKeyUp_XPERIAEi>
  3731e8:	e3a00001 	mov	r0, #1	; 0x1
  3731ec:	e8bd8010 	pop	{r4, pc}
  3731f0:	0091c960 	.word	0x0091c960
  3731f4:	0091c978 	.word	0x0091c978
