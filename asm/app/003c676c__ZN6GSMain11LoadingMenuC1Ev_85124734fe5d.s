/* _ZN6GSMain11LoadingMenuC1Ev
 * GSMain::LoadingMenu::LoadingMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23320
 * Address: 0x003c676c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23320
 * Status: analysis listing
 */

003c676c <_ZN6GSMain11LoadingMenuC1Ev>:
  3c676c:	e92d4070 	push	{r4, r5, r6, lr}
  3c6770:	e59f4074 	ldr	r4, [pc, #116]	; 3c67ec <_ZN6GSMain11LoadingMenuC1Ev+0x80>
  3c6774:	e59f1074 	ldr	r1, [pc, #116]	; 3c67f0 <_ZN6GSMain11LoadingMenuC1Ev+0x84>
  3c6778:	e3a03000 	mov	r3, #0	; 0x0
  3c677c:	e08f4004 	add	r4, pc, r4
  3c6780:	e59f206c 	ldr	r2, [pc, #108]	; 3c67f4 <_ZN6GSMain11LoadingMenuC1Ev+0x88>
  3c6784:	e5c0300c 	strb	r3, [r0, #12]
  3c6788:	e1a05000 	mov	r5, r0
  3c678c:	e7941001 	ldr	r1, [r4, r1]
  3c6790:	e7942002 	ldr	r2, [r4, r2]
  3c6794:	e5803004 	str	r3, [r0, #4]
  3c6798:	e2822008 	add	r2, r2, #8	; 0x8
  3c679c:	e5803008 	str	r3, [r0, #8]
  3c67a0:	e5802000 	str	r2, [r0]
  3c67a4:	e3a03001 	mov	r3, #1	; 0x1
  3c67a8:	e5c13000 	strb	r3, [r1]
  3c67ac:	ebff10d1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c67b0:	eb0171aa 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c67b4:	ebff10cf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c67b8:	eb017186 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c67bc:	ebff2b79 	bl	3915a8 <_Z9GetDevicev>
  3c67c0:	e590301c 	ldr	r3, [r0, #28]
  3c67c4:	e1a00003 	mov	r0, r3
  3c67c8:	e5933000 	ldr	r3, [r3]
  3c67cc:	e1a0e00f 	mov	lr, pc
  3c67d0:	e593f00c 	ldr	pc, [r3, #12]
  3c67d4:	e59f301c 	ldr	r3, [pc, #28]	; 3c67f8 <_ZN6GSMain11LoadingMenuC1Ev+0x8c>
  3c67d8:	e7943003 	ldr	r3, [r4, r3]
  3c67dc:	e5830000 	str	r0, [r3]
  3c67e0:	ebfeaeca 	bl	372310 <_ZN3glf23AndroidSendGameTrackingEv>
  3c67e4:	e1a00005 	mov	r0, r5
  3c67e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c67ec:	00abed28 	.word	0x00abed28
  3c67f0:	000029b0 	.word	0x000029b0
  3c67f4:	00001eb4 	.word	0x00001eb4
  3c67f8:	000005f4 	.word	0x000005f4
