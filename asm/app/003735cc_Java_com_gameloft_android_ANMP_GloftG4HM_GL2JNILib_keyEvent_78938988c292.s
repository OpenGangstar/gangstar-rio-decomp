/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4626
 * Address: 0x003735cc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4626
 * Status: analysis listing
 */

003735cc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent>:
  3735cc:	e92d4070 	push	{r4, r5, r6, lr}
  3735d0:	e2534000 	subs	r4, r3, #0	; 0x0
  3735d4:	e1a05002 	mov	r5, r2
  3735d8:	1a000012 	bne	373628 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent+0x5c>
  3735dc:	e1a00002 	mov	r0, r2
  3735e0:	ebffffd1 	bl	37352c <_Z15onKeyUp_POWER_Ai>
  3735e4:	e3500000 	cmp	r0, #0	; 0x0
  3735e8:	18bd8070 	popne	{r4, r5, r6, pc}
  3735ec:	e3550004 	cmp	r5, #4	; 0x4
  3735f0:	03a05036 	moveq	r5, #54	; 0x36
  3735f4:	0a000002 	beq	373604 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent+0x38>
  3735f8:	e3550052 	cmp	r5, #82	; 0x52
  3735fc:	03a05050 	moveq	r5, #80	; 0x50
  373600:	13e05000 	mvnne	r5, #0	; 0x0
  373604:	eb00074c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  373608:	eb000752 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  37360c:	e3a01000 	mov	r1, #0	; 0x0
  373610:	eb1651b5 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  373614:	e1a01005 	mov	r1, r5
  373618:	e2542000 	subs	r2, r4, #0	; 0x0
  37361c:	13a02001 	movne	r2, #1	; 0x1
  373620:	e8bd4070 	pop	{r4, r5, r6, lr}
  373624:	ea164a50 	b	905f6c <_ZN3glf8Keyboard16RaiseButtonEventEib>
  373628:	e1a00002 	mov	r0, r2
  37362c:	ebffffd2 	bl	37357c <_Z17onKeyDown_POWER_Ai>
  373630:	e3500000 	cmp	r0, #0	; 0x0
  373634:	0affffec 	beq	3735ec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent+0x20>
  373638:	e8bd8070 	pop	{r4, r5, r6, pc}
