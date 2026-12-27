/* _ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleRadioToggleButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10510
 * Address: 0x0043f710  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10510
 * Status: analysis listing
 */

0043f710 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>:
  43f710:	e92d4070 	push	{r4, r5, r6, lr}
  43f714:	e5913008 	ldr	r3, [r1, #8]
  43f718:	e59f4090 	ldr	r4, [pc, #144]	; 43f7b0 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa0>
  43f71c:	e2433001 	sub	r3, r3, #1	; 0x1
  43f720:	e3530002 	cmp	r3, #2	; 0x2
  43f724:	e08f4004 	add	r4, pc, r4
  43f728:	98bd8070 	popls	{r4, r5, r6, pc}
  43f72c:	ebfd2cf1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43f730:	e59030a4 	ldr	r3, [r0, #164]
  43f734:	e59350c0 	ldr	r5, [r3, #192]
  43f738:	e2155001 	ands	r5, r5, #1	; 0x1
  43f73c:	0a00000e 	beq	43f77c <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x6c>
  43f740:	ebfd457a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43f744:	e3e01000 	mvn	r1, #0	; 0x0
  43f748:	eb040f9b 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  43f74c:	e59f3060 	ldr	r3, [pc, #96]	; 43f7b4 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  43f750:	e7943003 	ldr	r3, [r4, r3]
  43f754:	e5933000 	ldr	r3, [r3]
  43f758:	e1a00003 	mov	r0, r3
  43f75c:	e5933000 	ldr	r3, [r3]
  43f760:	e1a0e00f 	mov	lr, pc
  43f764:	e593f140 	ldr	pc, [r3, #320]
  43f768:	e59f3048 	ldr	r3, [pc, #72]	; 43f7b8 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  43f76c:	e3a02001 	mov	r2, #1	; 0x1
  43f770:	e7943003 	ldr	r3, [r4, r3]
  43f774:	e5c32000 	strb	r2, [r3]
  43f778:	e8bd8070 	pop	{r4, r5, r6, pc}
  43f77c:	ebfd456b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43f780:	eb040fc8 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  43f784:	e59f3028 	ldr	r3, [pc, #40]	; 43f7b4 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  43f788:	e7943003 	ldr	r3, [r4, r3]
  43f78c:	e5933000 	ldr	r3, [r3]
  43f790:	e1a00003 	mov	r0, r3
  43f794:	e5933000 	ldr	r3, [r3]
  43f798:	e1a0e00f 	mov	lr, pc
  43f79c:	e593f140 	ldr	pc, [r3, #320]
  43f7a0:	e59f3010 	ldr	r3, [pc, #16]	; 43f7b8 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  43f7a4:	e7943003 	ldr	r3, [r4, r3]
  43f7a8:	e5c35000 	strb	r5, [r3]
  43f7ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  43f7b0:	00a45d80 	.word	0x00a45d80
  43f7b4:	00003748 	.word	0x00003748
  43f7b8:	000005b8 	.word	0x000005b8
