/* _ZN21JetpackControlHandler5enterEf
 * JetpackControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3043
 * Address: 0x0044070c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3043
 * Status: analysis listing
 */

0044070c <_ZN21JetpackControlHandler5enterEf>:
  44070c:	e92d4030 	push	{r4, r5, lr}
  440710:	e24dd00c 	sub	sp, sp, #12	; 0xc
  440714:	e1a04001 	mov	r4, r1
  440718:	e1a05000 	mov	r5, r0
  44071c:	eb0303a0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  440720:	e3a01000 	mov	r1, #0	; 0x0
  440724:	eb0306e3 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  440728:	e59f2040 	ldr	r2, [pc, #64]	; 440770 <_ZN21JetpackControlHandler5enterEf+0x64>
  44072c:	e3073af4 	movw	r3, #31476	; 0x7af4
  440730:	e79f2002 	ldr	r2, [pc, r2]
  440734:	e3403001 	movt	r3, #1	; 0x1
  440738:	e5922000 	ldr	r2, [r2]
  44073c:	e7923003 	ldr	r3, [r2, r3]
  440740:	e5d33022 	ldrb	r3, [r3, #34]
  440744:	e3530000 	cmp	r3, #0	; 0x0
  440748:	0a000006 	beq	440768 <_ZN21JetpackControlHandler5enterEf+0x5c>
  44074c:	eb030394 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  440750:	e5952004 	ldr	r2, [r5, #4]
  440754:	e1a03004 	mov	r3, r4
  440758:	e3a01007 	mov	r1, #7	; 0x7
  44075c:	e3a0c000 	mov	ip, #0	; 0x0
  440760:	e58dc000 	str	ip, [sp]
  440764:	eb0306d5 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  440768:	e28dd00c 	add	sp, sp, #12	; 0xc
  44076c:	e8bd8030 	pop	{r4, r5, pc}
  440770:	00a49554 	.word	0x00a49554
