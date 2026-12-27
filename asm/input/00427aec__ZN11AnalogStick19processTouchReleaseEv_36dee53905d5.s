/* _ZN11AnalogStick19processTouchReleaseEv
 * AnalogStick::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22754
 * Address: 0x00427aec  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22754
 * Status: analysis listing
 */

00427aec <_ZN11AnalogStick19processTouchReleaseEv>:
  427aec:	e92d4030 	push	{r4, r5, lr}
  427af0:	e5903024 	ldr	r3, [r0, #36]
  427af4:	e59f5168 	ldr	r5, [pc, #360]	; 427c64 <_ZN11AnalogStick19processTouchReleaseEv+0x178>
  427af8:	e24dd034 	sub	sp, sp, #52	; 0x34
  427afc:	e3130001 	tst	r3, #1	; 0x1
  427b00:	e1a04000 	mov	r4, r0
  427b04:	e08f5005 	add	r5, pc, r5
  427b08:	0a000004 	beq	427b20 <_ZN11AnalogStick19processTouchReleaseEv+0x34>
  427b0c:	e3130002 	tst	r3, #2	; 0x2
  427b10:	1a00000a 	bne	427b40 <_ZN11AnalogStick19processTouchReleaseEv+0x54>
  427b14:	eddf7a51 	flds	s15, [pc, #324]
  427b18:	edc47a20 	fsts	s15, [r4, #128]
  427b1c:	edc47a1f 	fsts	s15, [r4, #124]
  427b20:	e5943000 	ldr	r3, [r4]
  427b24:	e1a00004 	mov	r0, r4
  427b28:	e1a0e00f 	mov	lr, pc
  427b2c:	e593f018 	ldr	pc, [r3, #24]
  427b30:	e3500000 	cmp	r0, #0	; 0x0
  427b34:	1a000018 	bne	427b9c <_ZN11AnalogStick19processTouchReleaseEv+0xb0>
  427b38:	e28dd034 	add	sp, sp, #52	; 0x34
  427b3c:	e8bd8030 	pop	{r4, r5, pc}
  427b40:	e5903094 	ldr	r3, [r0, #148]
  427b44:	e3530000 	cmp	r3, #0	; 0x0
  427b48:	0a000032 	beq	427c18 <_ZN11AnalogStick19processTouchReleaseEv+0x12c>
  427b4c:	e3530001 	cmp	r3, #1	; 0x1
  427b50:	0a00001e 	beq	427bd0 <_ZN11AnalogStick19processTouchReleaseEv+0xe4>
  427b54:	ebfda3d4 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427b58:	e59f3108 	ldr	r3, [pc, #264]	; 427c68 <_ZN11AnalogStick19processTouchReleaseEv+0x17c>
  427b5c:	e3a02008 	mov	r2, #8	; 0x8
  427b60:	e1a0100d 	mov	r1, sp
  427b64:	edd47a1c 	flds	s15, [r4, #112]
  427b68:	edcd7a02 	fsts	s15, [sp, #8]
  427b6c:	e7953003 	ldr	r3, [r5, r3]
  427b70:	edd47a1e 	flds	s15, [r4, #120]
  427b74:	e58d2004 	str	r2, [sp, #4]
  427b78:	edcd7a03 	fsts	s15, [sp, #12]
  427b7c:	e0833002 	add	r3, r3, r2
  427b80:	e58d3000 	str	r3, [sp]
  427b84:	eb0684cb 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427b88:	e59f30dc 	ldr	r3, [pc, #220]	; 427c6c <_ZN11AnalogStick19processTouchReleaseEv+0x180>
  427b8c:	e7953003 	ldr	r3, [r5, r3]
  427b90:	e2833008 	add	r3, r3, #8	; 0x8
  427b94:	e58d3000 	str	r3, [sp]
  427b98:	eaffffdd 	b	427b14 <_ZN11AnalogStick19processTouchReleaseEv+0x28>
  427b9c:	e5943000 	ldr	r3, [r4]
  427ba0:	e1a00004 	mov	r0, r4
  427ba4:	e1a0e00f 	mov	lr, pc
  427ba8:	e593f020 	ldr	pc, [r3, #32]
  427bac:	e3500000 	cmp	r0, #0	; 0x0
  427bb0:	1affffe0 	bne	427b38 <_ZN11AnalogStick19processTouchReleaseEv+0x4c>
  427bb4:	e5943024 	ldr	r3, [r4, #36]
  427bb8:	e3a020ff 	mov	r2, #255	; 0xff
  427bbc:	e5840040 	str	r0, [r4, #64]
  427bc0:	e3c33002 	bic	r3, r3, #2	; 0x2
  427bc4:	e5842054 	str	r2, [r4, #84]
  427bc8:	e5843024 	str	r3, [r4, #36]
  427bcc:	eaffffd9 	b	427b38 <_ZN11AnalogStick19processTouchReleaseEv+0x4c>
  427bd0:	ebfda3b5 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427bd4:	e59f3094 	ldr	r3, [pc, #148]	; 427c70 <_ZN11AnalogStick19processTouchReleaseEv+0x184>
  427bd8:	e5d42075 	ldrb	r2, [r4, #117]
  427bdc:	e28d1010 	add	r1, sp, #16	; 0x10
  427be0:	edd47a1e 	flds	s15, [r4, #120]
  427be4:	edcd7a07 	fsts	s15, [sp, #28]
  427be8:	e7953003 	ldr	r3, [r5, r3]
  427bec:	e5cd2018 	strb	r2, [sp, #24]
  427bf0:	e3a0200c 	mov	r2, #12	; 0xc
  427bf4:	e2833008 	add	r3, r3, #8	; 0x8
  427bf8:	e58d2014 	str	r2, [sp, #20]
  427bfc:	e58d3010 	str	r3, [sp, #16]
  427c00:	eb0684ac 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427c04:	e59f3060 	ldr	r3, [pc, #96]	; 427c6c <_ZN11AnalogStick19processTouchReleaseEv+0x180>
  427c08:	e7953003 	ldr	r3, [r5, r3]
  427c0c:	e2833008 	add	r3, r3, #8	; 0x8
  427c10:	e58d3010 	str	r3, [sp, #16]
  427c14:	eaffffbe 	b	427b14 <_ZN11AnalogStick19processTouchReleaseEv+0x28>
  427c18:	ebfda3a3 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427c1c:	e59f3050 	ldr	r3, [pc, #80]	; 427c74 <_ZN11AnalogStick19processTouchReleaseEv+0x188>
  427c20:	e5d42074 	ldrb	r2, [r4, #116]
  427c24:	e28d1020 	add	r1, sp, #32	; 0x20
  427c28:	edd47a1e 	flds	s15, [r4, #120]
  427c2c:	edcd7a0b 	fsts	s15, [sp, #44]
  427c30:	e7953003 	ldr	r3, [r5, r3]
  427c34:	e5cd2028 	strb	r2, [sp, #40]
  427c38:	e3a0200a 	mov	r2, #10	; 0xa
  427c3c:	e2833008 	add	r3, r3, #8	; 0x8
  427c40:	e58d2024 	str	r2, [sp, #36]
  427c44:	e58d3020 	str	r3, [sp, #32]
  427c48:	eb06849a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427c4c:	e59f3018 	ldr	r3, [pc, #24]	; 427c6c <_ZN11AnalogStick19processTouchReleaseEv+0x180>
  427c50:	e7953003 	ldr	r3, [r5, r3]
  427c54:	e2833008 	add	r3, r3, #8	; 0x8
  427c58:	e58d3020 	str	r3, [sp, #32]
  427c5c:	eaffffac 	b	427b14 <_ZN11AnalogStick19processTouchReleaseEv+0x28>
  427c60:	00000000 	.word	0x00000000
  427c64:	00a5d9a0 	.word	0x00a5d9a0
  427c68:	000011b8 	.word	0x000011b8
  427c6c:	00000b74 	.word	0x00000b74
  427c70:	00002114 	.word	0x00002114
  427c74:	000024a8 	.word	0x000024a8
