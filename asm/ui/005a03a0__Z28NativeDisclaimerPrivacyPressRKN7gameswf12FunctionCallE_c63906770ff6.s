/* _Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE
 * NativeDisclaimerPrivacyPress(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23299
 * Address: 0x005a03a0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23299
 * Status: analysis listing
 */

005a03a0 <_Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE>:
  5a03a0:	e59f1058 	ldr	r1, [pc, #88]	; 5a0400 <_Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE+0x60>
  5a03a4:	e3a00004 	mov	r0, #4	; 0x4
  5a03a8:	e59f2054 	ldr	r2, [pc, #84]	; 5a0404 <_Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE+0x64>
  5a03ac:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5a03b0:	e08f1001 	add	r1, pc, r1
  5a03b4:	e24dd014 	sub	sp, sp, #20	; 0x14
  5a03b8:	e08f2002 	add	r2, pc, r2
  5a03bc:	ebf7413a 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a03c0:	e59f1040 	ldr	r1, [pc, #64]	; 5a0408 <_Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE+0x68>
  5a03c4:	e28d200c 	add	r2, sp, #12	; 0xc
  5a03c8:	e28d0004 	add	r0, sp, #4	; 0x4
  5a03cc:	e08f1001 	add	r1, pc, r1
  5a03d0:	eb1b3951 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a03d4:	e59d0004 	ldr	r0, [sp, #4]
  5a03d8:	ebf746b3 	bl	371eac <_ZN3glf17AndroidSetBaseUrlEPKc>
  5a03dc:	e59f0028 	ldr	r0, [pc, #40]	; 5a040c <_Z28NativeDisclaimerPrivacyPressRKN7gameswf12FunctionCallE+0x6c>
  5a03e0:	e08f0000 	add	r0, pc, r0
  5a03e4:	ebf746d0 	bl	371f2c <_ZN3glf14AndroidOpenUrlEPKc>
  5a03e8:	e59d0004 	ldr	r0, [sp, #4]
  5a03ec:	e28d1008 	add	r1, sp, #8	; 0x8
  5a03f0:	e240000c 	sub	r0, r0, #12	; 0xc
  5a03f4:	eb1b36df 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5a03f8:	e28dd014 	add	sp, sp, #20	; 0x14
  5a03fc:	e8bd8000 	pop	{pc}
  5a0400:	006ef450 	.word	0x006ef450
  5a0404:	007af928 	.word	0x007af928
  5a0408:	007d4118 	.word	0x007d4118
  5a040c:	00816be4 	.word	0x00816be4
