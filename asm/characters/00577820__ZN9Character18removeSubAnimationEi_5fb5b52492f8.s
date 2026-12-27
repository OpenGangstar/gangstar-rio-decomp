/* _ZN9Character18removeSubAnimationEi
 * Character::removeSubAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32551
 * Address: 0x00577820  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32551
 * Status: analysis listing
 */

00577820 <_ZN9Character18removeSubAnimationEi>:
  577820:	eef77a00 	fconsts	s15, #112
  577824:	e1a03000 	mov	r3, r0
  577828:	e1a02001 	mov	r2, r1
  57782c:	e2801e45 	add	r1, r0, #1104	; 0x450
  577830:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  577834:	e3a0c000 	mov	ip, #0	; 0x0
  577838:	e5802464 	str	r2, [r0, #1124]
  57783c:	e3e04001 	mvn	r4, #1	; 0x1
  577840:	e580c470 	str	ip, [r0, #1136]
  577844:	e2811004 	add	r1, r1, #4	; 0x4
  577848:	e5804460 	str	r4, [r0, #1120]
  57784c:	e3a00006 	mov	r0, #6	; 0x6
  577850:	e583445c 	str	r4, [r3, #1116]
  577854:	e5830458 	str	r0, [r3, #1112]
  577858:	e283006c 	add	r0, r3, #108	; 0x6c
  57785c:	e5c3c454 	strb	ip, [r3, #1108]
  577860:	ee174a90 	fmrs	r4, s15
  577864:	e5c3c455 	strb	ip, [r3, #1109]
  577868:	e5834468 	str	r4, [r3, #1128]
  57786c:	e5c3c456 	strb	ip, [r3, #1110]
  577870:	e8bd0010 	pop	{r4}
  577874:	eafd5717 	b	4cd4d8 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>
