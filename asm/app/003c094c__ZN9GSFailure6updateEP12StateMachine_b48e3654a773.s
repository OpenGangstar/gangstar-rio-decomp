/* _ZN9GSFailure6updateEP12StateMachine
 * GSFailure::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7543
 * Address: 0x003c094c  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7543
 * Status: analysis listing
 */

003c094c <_ZN9GSFailure6updateEP12StateMachine>:
  3c094c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c0950:	e590300c 	ldr	r3, [r0, #12]
  3c0954:	e59f41b0 	ldr	r4, [pc, #432]	; 3c0b0c <_ZN9GSFailure6updateEP12StateMachine+0x1c0>
  3c0958:	e1a05000 	mov	r5, r0
  3c095c:	e3530000 	cmp	r3, #0	; 0x0
  3c0960:	e1a07001 	mov	r7, r1
  3c0964:	e08f4004 	add	r4, pc, r4
  3c0968:	0a000003 	beq	3c097c <_ZN9GSFailure6updateEP12StateMachine+0x30>
  3c096c:	e1a00003 	mov	r0, r3
  3c0970:	e5933000 	ldr	r3, [r3]
  3c0974:	e1a0e00f 	mov	lr, pc
  3c0978:	e593f104 	ldr	pc, [r3, #260]
  3c097c:	ebff4022 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c0980:	e5906020 	ldr	r6, [r0, #32]
  3c0984:	e1a00007 	mov	r0, r7
  3c0988:	e5963000 	ldr	r3, [r6]
  3c098c:	e5937008 	ldr	r7, [r3, #8]
  3c0990:	ebff96be 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c0994:	ec410b16 	vmov	d6, r0, r1
  3c0998:	eefd7bc6 	ftosizd	s15, d6
  3c099c:	e1a00006 	mov	r0, r6
  3c09a0:	ee171a90 	fmrs	r1, s15
  3c09a4:	e12fff37 	blx	r7
  3c09a8:	eb065c78 	bl	557b90 <_ZN13ScriptManager15getFailureCauseEv>
  3c09ac:	e3100002 	tst	r0, #2	; 0x2
  3c09b0:	1a000020 	bne	3c0a38 <_ZN9GSFailure6updateEP12StateMachine+0xec>
  3c09b4:	e5d53012 	ldrb	r3, [r5, #18]
  3c09b8:	e3530000 	cmp	r3, #0	; 0x0
  3c09bc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c09c0:	e59f3148 	ldr	r3, [pc, #328]	; 3c0b10 <_ZN9GSFailure6updateEP12StateMachine+0x1c4>
  3c09c4:	e7943003 	ldr	r3, [r4, r3]
  3c09c8:	e5d33000 	ldrb	r3, [r3]
  3c09cc:	e3530000 	cmp	r3, #0	; 0x0
  3c09d0:	0a000009 	beq	3c09fc <_ZN9GSFailure6updateEP12StateMachine+0xb0>
  3c09d4:	e59f3138 	ldr	r3, [pc, #312]	; 3c0b14 <_ZN9GSFailure6updateEP12StateMachine+0x1c8>
  3c09d8:	e7942003 	ldr	r2, [r4, r3]
  3c09dc:	e5d22000 	ldrb	r2, [r2]
  3c09e0:	e3520000 	cmp	r2, #0	; 0x0
  3c09e4:	0a000004 	beq	3c09fc <_ZN9GSFailure6updateEP12StateMachine+0xb0>
  3c09e8:	e59f2128 	ldr	r2, [pc, #296]	; 3c0b18 <_ZN9GSFailure6updateEP12StateMachine+0x1cc>
  3c09ec:	e7942002 	ldr	r2, [r4, r2]
  3c09f0:	e5d22000 	ldrb	r2, [r2]
  3c09f4:	e3520000 	cmp	r2, #0	; 0x0
  3c09f8:	1a000003 	bne	3c0a0c <_ZN9GSFailure6updateEP12StateMachine+0xc0>
  3c09fc:	e5d53011 	ldrb	r3, [r5, #17]
  3c0a00:	e3530000 	cmp	r3, #0	; 0x0
  3c0a04:	0a000032 	beq	3c0ad4 <_ZN9GSFailure6updateEP12StateMachine+0x188>
  3c0a08:	e59f3104 	ldr	r3, [pc, #260]	; 3c0b14 <_ZN9GSFailure6updateEP12StateMachine+0x1c8>
  3c0a0c:	e59f2108 	ldr	r2, [pc, #264]	; 3c0b1c <_ZN9GSFailure6updateEP12StateMachine+0x1d0>
  3c0a10:	e1a00005 	mov	r0, r5
  3c0a14:	e7941003 	ldr	r1, [r4, r3]
  3c0a18:	e3a03000 	mov	r3, #0	; 0x0
  3c0a1c:	e7942002 	ldr	r2, [r4, r2]
  3c0a20:	e5c13000 	strb	r3, [r1]
  3c0a24:	e5c23000 	strb	r3, [r2]
  3c0a28:	eb00003e 	bl	3c0b28 <_ZN9GSFailure3RunEv>
  3c0a2c:	ebff412a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c0a30:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3c0a34:	eaff9671 	b	3a6400 <_ZN12StateMachine8popStateEv>
  3c0a38:	e59f20e0 	ldr	r2, [pc, #224]	; 3c0b20 <_ZN9GSFailure6updateEP12StateMachine+0x1d4>
  3c0a3c:	e3073abc 	movw	r3, #31420	; 0x7abc
  3c0a40:	e3403001 	movt	r3, #1	; 0x1
  3c0a44:	e7942002 	ldr	r2, [r4, r2]
  3c0a48:	e5922000 	ldr	r2, [r2]
  3c0a4c:	e7923003 	ldr	r3, [r2, r3]
  3c0a50:	e593301c 	ldr	r3, [r3, #28]
  3c0a54:	e1a00003 	mov	r0, r3
  3c0a58:	e5933000 	ldr	r3, [r3]
  3c0a5c:	e1a0e00f 	mov	lr, pc
  3c0a60:	e593f010 	ldr	pc, [r3, #16]
  3c0a64:	e5953014 	ldr	r3, [r5, #20]
  3c0a68:	e1530000 	cmp	r3, r0
  3c0a6c:	3affffe5 	bcc	3c0a08 <_ZN9GSFailure6updateEP12StateMachine+0xbc>
  3c0a70:	e59f30ac 	ldr	r3, [pc, #172]	; 3c0b24 <_ZN9GSFailure6updateEP12StateMachine+0x1d8>
  3c0a74:	e7943003 	ldr	r3, [r4, r3]
  3c0a78:	e5933000 	ldr	r3, [r3]
  3c0a7c:	e5d33af2 	ldrb	r3, [r3, #2802]
  3c0a80:	e3530000 	cmp	r3, #0	; 0x0
  3c0a84:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c0a88:	e59f3080 	ldr	r3, [pc, #128]	; 3c0b10 <_ZN9GSFailure6updateEP12StateMachine+0x1c4>
  3c0a8c:	e7943003 	ldr	r3, [r4, r3]
  3c0a90:	e5d33000 	ldrb	r3, [r3]
  3c0a94:	e3530000 	cmp	r3, #0	; 0x0
  3c0a98:	0a000009 	beq	3c0ac4 <_ZN9GSFailure6updateEP12StateMachine+0x178>
  3c0a9c:	e59f3070 	ldr	r3, [pc, #112]	; 3c0b14 <_ZN9GSFailure6updateEP12StateMachine+0x1c8>
  3c0aa0:	e7942003 	ldr	r2, [r4, r3]
  3c0aa4:	e5d22000 	ldrb	r2, [r2]
  3c0aa8:	e3520000 	cmp	r2, #0	; 0x0
  3c0aac:	0a000004 	beq	3c0ac4 <_ZN9GSFailure6updateEP12StateMachine+0x178>
  3c0ab0:	e59f2060 	ldr	r2, [pc, #96]	; 3c0b18 <_ZN9GSFailure6updateEP12StateMachine+0x1cc>
  3c0ab4:	e7942002 	ldr	r2, [r4, r2]
  3c0ab8:	e5d22000 	ldrb	r2, [r2]
  3c0abc:	e3520000 	cmp	r2, #0	; 0x0
  3c0ac0:	1affffd1 	bne	3c0a0c <_ZN9GSFailure6updateEP12StateMachine+0xc0>
  3c0ac4:	e5d53011 	ldrb	r3, [r5, #17]
  3c0ac8:	e3530000 	cmp	r3, #0	; 0x0
  3c0acc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c0ad0:	eaffffcc 	b	3c0a08 <_ZN9GSFailure6updateEP12StateMachine+0xbc>
  3c0ad4:	e59f3048 	ldr	r3, [pc, #72]	; 3c0b24 <_ZN9GSFailure6updateEP12StateMachine+0x1d8>
  3c0ad8:	e7943003 	ldr	r3, [r4, r3]
  3c0adc:	e5933000 	ldr	r3, [r3]
  3c0ae0:	e5d328fa 	ldrb	r2, [r3, #2298]
  3c0ae4:	e3520000 	cmp	r2, #0	; 0x0
  3c0ae8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c0aec:	e5d33af0 	ldrb	r3, [r3, #2800]
  3c0af0:	e3530000 	cmp	r3, #0	; 0x0
  3c0af4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c0af8:	ebff3fc3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c0afc:	e5d030bc 	ldrb	r3, [r0, #188]
  3c0b00:	e3530000 	cmp	r3, #0	; 0x0
  3c0b04:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3c0b08:	eaffffbe 	b	3c0a08 <_ZN9GSFailure6updateEP12StateMachine+0xbc>
  3c0b0c:	00ac4b40 	.word	0x00ac4b40
  3c0b10:	000009c0 	.word	0x000009c0
  3c0b14:	000013ac 	.word	0x000013ac
  3c0b18:	00000e10 	.word	0x00000e10
  3c0b1c:	00000bcc 	.word	0x00000bcc
  3c0b20:	000047e0 	.word	0x000047e0
  3c0b24:	00003748 	.word	0x00003748
