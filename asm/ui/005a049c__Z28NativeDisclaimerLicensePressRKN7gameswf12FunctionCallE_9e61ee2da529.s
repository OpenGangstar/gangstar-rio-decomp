/* _Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE
 * NativeDisclaimerLicensePress(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28399
 * Address: 0x005a049c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28399
 * Status: analysis listing
 */

005a049c <_Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE>:
  5a049c:	e59f1058 	ldr	r1, [pc, #88]	; 5a04fc <_Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE+0x60>
  5a04a0:	e3a00004 	mov	r0, #4	; 0x4
  5a04a4:	e59f2054 	ldr	r2, [pc, #84]	; 5a0500 <_Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE+0x64>
  5a04a8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5a04ac:	e08f1001 	add	r1, pc, r1
  5a04b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5a04b4:	e08f2002 	add	r2, pc, r2
  5a04b8:	ebf740fb 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a04bc:	e59f1040 	ldr	r1, [pc, #64]	; 5a0504 <_Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE+0x68>
  5a04c0:	e28d200c 	add	r2, sp, #12	; 0xc
  5a04c4:	e28d0004 	add	r0, sp, #4	; 0x4
  5a04c8:	e08f1001 	add	r1, pc, r1
  5a04cc:	eb1b3912 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a04d0:	e59d0004 	ldr	r0, [sp, #4]
  5a04d4:	ebf74674 	bl	371eac <_ZN3glf17AndroidSetBaseUrlEPKc>
  5a04d8:	e59f0028 	ldr	r0, [pc, #40]	; 5a0508 <_Z28NativeDisclaimerLicensePressRKN7gameswf12FunctionCallE+0x6c>
  5a04dc:	e08f0000 	add	r0, pc, r0
  5a04e0:	ebf74691 	bl	371f2c <_ZN3glf14AndroidOpenUrlEPKc>
  5a04e4:	e59d0004 	ldr	r0, [sp, #4]
  5a04e8:	e28d1008 	add	r1, sp, #8	; 0x8
  5a04ec:	e240000c 	sub	r0, r0, #12	; 0xc
  5a04f0:	eb1b36a0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5a04f4:	e28dd014 	add	sp, sp, #20	; 0x14
  5a04f8:	e8bd8000 	pop	{pc}
  5a04fc:	006ef354 	.word	0x006ef354
  5a0500:	007af874 	.word	0x007af874
  5a0504:	007d401c 	.word	0x007d401c
  5a0508:	007af864 	.word	0x007af864
