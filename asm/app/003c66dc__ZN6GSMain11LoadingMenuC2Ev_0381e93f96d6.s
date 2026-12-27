/* _ZN6GSMain11LoadingMenuC2Ev
 * GSMain::LoadingMenu::LoadingMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19820
 * Address: 0x003c66dc  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19820
 * Status: analysis listing
 */

003c66dc <_ZN6GSMain11LoadingMenuC2Ev>:
  3c66dc:	e92d4070 	push	{r4, r5, r6, lr}
  3c66e0:	e59f4074 	ldr	r4, [pc, #116]	; 3c675c <_ZN6GSMain11LoadingMenuC2Ev+0x80>
  3c66e4:	e59f1074 	ldr	r1, [pc, #116]	; 3c6760 <_ZN6GSMain11LoadingMenuC2Ev+0x84>
  3c66e8:	e3a03000 	mov	r3, #0	; 0x0
  3c66ec:	e08f4004 	add	r4, pc, r4
  3c66f0:	e59f206c 	ldr	r2, [pc, #108]	; 3c6764 <_ZN6GSMain11LoadingMenuC2Ev+0x88>
  3c66f4:	e5c0300c 	strb	r3, [r0, #12]
  3c66f8:	e1a05000 	mov	r5, r0
  3c66fc:	e7941001 	ldr	r1, [r4, r1]
  3c6700:	e7942002 	ldr	r2, [r4, r2]
  3c6704:	e5803004 	str	r3, [r0, #4]
  3c6708:	e2822008 	add	r2, r2, #8	; 0x8
  3c670c:	e5803008 	str	r3, [r0, #8]
  3c6710:	e5802000 	str	r2, [r0]
  3c6714:	e3a03001 	mov	r3, #1	; 0x1
  3c6718:	e5c13000 	strb	r3, [r1]
  3c671c:	ebff10f5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6720:	eb0171ce 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c6724:	ebff10f3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c6728:	eb0171aa 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c672c:	ebff2b9d 	bl	3915a8 <_Z9GetDevicev>
  3c6730:	e590301c 	ldr	r3, [r0, #28]
  3c6734:	e1a00003 	mov	r0, r3
  3c6738:	e5933000 	ldr	r3, [r3]
  3c673c:	e1a0e00f 	mov	lr, pc
  3c6740:	e593f00c 	ldr	pc, [r3, #12]
  3c6744:	e59f301c 	ldr	r3, [pc, #28]	; 3c6768 <_ZN6GSMain11LoadingMenuC2Ev+0x8c>
  3c6748:	e7943003 	ldr	r3, [r4, r3]
  3c674c:	e5830000 	str	r0, [r3]
  3c6750:	ebfeaeee 	bl	372310 <_ZN3glf23AndroidSendGameTrackingEv>
  3c6754:	e1a00005 	mov	r0, r5
  3c6758:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c675c:	00abedb8 	.word	0x00abedb8
  3c6760:	000029b0 	.word	0x000029b0
  3c6764:	00001eb4 	.word	0x00001eb4
  3c6768:	000005f4 	.word	0x000005f4
