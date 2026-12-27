/* _ZN9HUDDebugs10onSetValueERKSs
 * HUDDebugs::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26314
 * Address: 0x003a45c4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HUDDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26314
 * Status: analysis listing
 */

003a45c4 <_ZN9HUDDebugs10onSetValueERKSs>:
  3a45c4:	e92d4010 	push	{r4, lr}
  3a45c8:	e1a00001 	mov	r0, r1
  3a45cc:	e1a04001 	mov	r4, r1
  3a45d0:	e59f1074 	ldr	r1, [pc, #116]	; 3a464c <_ZN9HUDDebugs10onSetValueERKSs+0x88>
  3a45d4:	e08f1001 	add	r1, pc, r1
  3a45d8:	eb23282a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a45dc:	e3500000 	cmp	r0, #0	; 0x0
  3a45e0:	1a000006 	bne	3a4600 <_ZN9HUDDebugs10onSetValueERKSs+0x3c>
  3a45e4:	ebff9943 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a45e8:	eb01fa15 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  3a45ec:	e3500000 	cmp	r0, #0	; 0x0
  3a45f0:	0a00000f 	beq	3a4634 <_ZN9HUDDebugs10onSetValueERKSs+0x70>
  3a45f4:	ebff993f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a45f8:	e8bd4010 	pop	{r4, lr}
  3a45fc:	ea01f9f5 	b	422dd8 <_ZN11CHudManager4hideEv>
  3a4600:	e59f1048 	ldr	r1, [pc, #72]	; 3a4650 <_ZN9HUDDebugs10onSetValueERKSs+0x8c>
  3a4604:	e1a00004 	mov	r0, r4
  3a4608:	e08f1001 	add	r1, pc, r1
  3a460c:	eb23281d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a4610:	e3500000 	cmp	r0, #0	; 0x0
  3a4614:	18bd8010 	popne	{r4, pc}
  3a4618:	ebff9936 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a461c:	eb02005b 	bl	424790 <_ZNK11CHudManager14isScreenActiveEv>
  3a4620:	e3500000 	cmp	r0, #0	; 0x0
  3a4624:	1a000005 	bne	3a4640 <_ZN9HUDDebugs10onSetValueERKSs+0x7c>
  3a4628:	ebff9932 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a462c:	e8bd4010 	pop	{r4, lr}
  3a4630:	ea02004e 	b	424770 <_ZN11CHudManager14activateScreenEv>
  3a4634:	ebff992f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a4638:	e8bd4010 	pop	{r4, lr}
  3a463c:	ea01f8e0 	b	4229c4 <_ZN11CHudManager4showEv>
  3a4640:	ebff992c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3a4644:	e8bd4010 	pop	{r4, lr}
  3a4648:	ea02004c 	b	424780 <_ZN11CHudManager16deactivateScreenEv>
  3a464c:	00987a50 	.word	0x00987a50
  3a4650:	00987a28 	.word	0x00987a28
