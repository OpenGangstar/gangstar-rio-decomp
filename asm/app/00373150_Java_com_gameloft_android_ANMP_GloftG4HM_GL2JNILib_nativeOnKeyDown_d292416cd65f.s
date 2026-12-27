/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2816
 * Address: 0x00373150  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2816
 * Status: analysis listing
 */

00373150 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown>:
  373150:	e92d4010 	push	{r4, lr}
  373154:	e1a03002 	mov	r3, r2
  373158:	e1a04002 	mov	r4, r2
  37315c:	e59f1020 	ldr	r1, [pc, #32]	; 373184 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown+0x34>
  373160:	e59f2020 	ldr	r2, [pc, #32]	; 373188 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown+0x38>
  373164:	e3a00004 	mov	r0, #4	; 0x4
  373168:	e08f1001 	add	r1, pc, r1
  37316c:	e08f2002 	add	r2, pc, r2
  373170:	ebfff5cd 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  373174:	e1a00004 	mov	r0, r4
  373178:	eb000430 	bl	374240 <_ZN3glf16onKeyDown_XPERIAEi>
  37317c:	e3a00001 	mov	r0, #1	; 0x1
  373180:	e8bd8010 	pop	{r4, pc}
  373184:	0091c9cc 	.word	0x0091c9cc
  373188:	0091c9d0 	.word	0x0091c9d0
