/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_initGL
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_initGL
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24238
 * Address: 0x00373050  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24238
 * Status: analysis listing
 */

00373050 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_initGL>:
  373050:	e92d4010 	push	{r4, lr}
  373054:	e1a04000 	mov	r4, r0
  373058:	e59f000c 	ldr	r0, [pc, #12]	; 37306c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_initGL+0x1c>
  37305c:	e08f0000 	add	r0, pc, r0
  373060:	eb00579c 	bl	388ed8 <__emutls_get_address>
  373064:	e5804000 	str	r4, [r0]
  373068:	e8bd8010 	pop	{r4, pc}
  37306c:	00b16fb0 	.word	0x00b16fb0
