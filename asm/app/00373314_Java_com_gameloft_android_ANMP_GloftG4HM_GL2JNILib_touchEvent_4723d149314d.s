/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14707
 * Address: 0x00373314  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14707
 * Status: analysis listing
 */

00373314 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent>:
  373314:	e3520002 	cmp	r2, #2	; 0x2
  373318:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  37331c:	e59d6018 	ldr	r6, [sp, #24]
  373320:	e1a04002 	mov	r4, r2
  373324:	e1a08003 	mov	r8, r3
  373328:	e59d501c 	ldr	r5, [sp, #28]
  37332c:	da000010 	ble	373374 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent+0x60>
  373330:	e300325d 	movw	r3, #605	; 0x25d
  373334:	e1580003 	cmp	r8, r3
  373338:	ca000013 	bgt	37338c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent+0x78>
  37333c:	e3580f5a 	cmp	r8, #360	; 0x168
  373340:	c8bd81f0 	popgt	{r4, r5, r6, r7, r8, pc}
  373344:	e1a00008 	mov	r0, r8
  373348:	ebfffc0e 	bl	372388 <_ZN3glf2txEi>
  37334c:	e1a01006 	mov	r1, r6
  373350:	e1a07000 	mov	r7, r0
  373354:	e1a00008 	mov	r0, r8
  373358:	ebfffc2c 	bl	372410 <_ZN3glf2tyEii>
  37335c:	e1a01007 	mov	r1, r7
  373360:	e1a03005 	mov	r3, r5
  373364:	e1a02000 	mov	r2, r0
  373368:	e1a00004 	mov	r0, r4
  37336c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  373370:	ea0003e3 	b	374304 <_ZN3glf20AndroidAddTouchEventEiiii>
  373374:	e1a00002 	mov	r0, r2
  373378:	e1a01003 	mov	r1, r3
  37337c:	e1a02006 	mov	r2, r6
  373380:	e1a03005 	mov	r3, r5
  373384:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  373388:	ea0003dd 	b	374304 <_ZN3glf20AndroidAddTouchEventEiiii>
  37338c:	e1a00008 	mov	r0, r8
  373390:	ebfffbfc 	bl	372388 <_ZN3glf2txEi>
  373394:	e1a01006 	mov	r1, r6
  373398:	e1a07000 	mov	r7, r0
  37339c:	e1a00008 	mov	r0, r8
  3733a0:	ebfffc1a 	bl	372410 <_ZN3glf2tyEii>
  3733a4:	e1a01007 	mov	r1, r7
  3733a8:	e1a03005 	mov	r3, r5
  3733ac:	e1a02000 	mov	r2, r0
  3733b0:	e2840003 	add	r0, r4, #3	; 0x3
  3733b4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3733b8:	ea0003d1 	b	374304 <_ZN3glf20AndroidAddTouchEventEiiii>
