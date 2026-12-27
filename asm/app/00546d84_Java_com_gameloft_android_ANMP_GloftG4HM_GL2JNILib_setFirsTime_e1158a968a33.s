/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1824
 * Address: 0x00546d84  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1824
 * Status: analysis listing
 */

00546d84 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime>:
  546d84:	e59f0028 	ldr	r0, [pc, #40]	; 546db4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime+0x30>
  546d88:	e92d4010 	push	{r4, lr}
  546d8c:	e08f0000 	add	r0, pc, r0
  546d90:	e1a04002 	mov	r4, r2
  546d94:	eb0ef85b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546d98:	e59f3018 	ldr	r3, [pc, #24]	; 546db8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime+0x34>
  546d9c:	e3540001 	cmp	r4, #1	; 0x1
  546da0:	13a04000 	movne	r4, #0	; 0x0
  546da4:	03a04001 	moveq	r4, #1	; 0x1
  546da8:	e79f3003 	ldr	r3, [pc, r3]
  546dac:	e5c34000 	strb	r4, [r3]
  546db0:	e8bd8010 	pop	{r4, pc}
  546db4:	007ffff4 	.word	0x007ffff4
  546db8:	00942300 	.word	0x00942300
