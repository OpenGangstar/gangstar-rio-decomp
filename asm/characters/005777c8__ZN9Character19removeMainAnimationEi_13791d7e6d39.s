/* _ZN9Character19removeMainAnimationEi
 * Character::removeMainAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4902
 * Address: 0x005777c8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4902
 * Status: analysis listing
 */

005777c8 <_ZN9Character19removeMainAnimationEi>:
  5777c8:	eef77a00 	fconsts	s15, #112
  5777cc:	e1a03000 	mov	r3, r0
  5777d0:	e1a02001 	mov	r2, r1
  5777d4:	e2801e45 	add	r1, r0, #1104	; 0x450
  5777d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5777dc:	e3a0c000 	mov	ip, #0	; 0x0
  5777e0:	e5802464 	str	r2, [r0, #1124]
  5777e4:	e3e04000 	mvn	r4, #0	; 0x0
  5777e8:	e580c470 	str	ip, [r0, #1136]
  5777ec:	e2811004 	add	r1, r1, #4	; 0x4
  5777f0:	e5804460 	str	r4, [r0, #1120]
  5777f4:	e3a00006 	mov	r0, #6	; 0x6
  5777f8:	e583445c 	str	r4, [r3, #1116]
  5777fc:	e5830458 	str	r0, [r3, #1112]
  577800:	e283006c 	add	r0, r3, #108	; 0x6c
  577804:	e5c3c454 	strb	ip, [r3, #1108]
  577808:	ee174a90 	fmrs	r4, s15
  57780c:	e5c3c455 	strb	ip, [r3, #1109]
  577810:	e5834468 	str	r4, [r3, #1128]
  577814:	e5c3c456 	strb	ip, [r3, #1110]
  577818:	e8bd0010 	pop	{r4}
  57781c:	eafd572d 	b	4cd4d8 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>
