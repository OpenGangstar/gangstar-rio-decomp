/* _Z17NativeCallPrivacyRKN7gameswf12FunctionCallE
 * NativeCallPrivacy(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12920
 * Address: 0x005af760  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12920
 * Status: analysis listing
 */

005af760 <_Z17NativeCallPrivacyRKN7gameswf12FunctionCallE>:
  5af760:	e59f004c 	ldr	r0, [pc, #76]	; 5af7b4 <_Z17NativeCallPrivacyRKN7gameswf12FunctionCallE+0x54>
  5af764:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5af768:	e08f0000 	add	r0, pc, r0
  5af76c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5af770:	ebf70414 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5af774:	e59f103c 	ldr	r1, [pc, #60]	; 5af7b8 <_Z17NativeCallPrivacyRKN7gameswf12FunctionCallE+0x58>
  5af778:	e28d200c 	add	r2, sp, #12	; 0xc
  5af77c:	e28d0004 	add	r0, sp, #4	; 0x4
  5af780:	e08f1001 	add	r1, pc, r1
  5af784:	eb1afc64 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5af788:	e59d0004 	ldr	r0, [sp, #4]
  5af78c:	ebf709c6 	bl	371eac <_ZN3glf17AndroidSetBaseUrlEPKc>
  5af790:	e59f0024 	ldr	r0, [pc, #36]	; 5af7bc <_Z17NativeCallPrivacyRKN7gameswf12FunctionCallE+0x5c>
  5af794:	e08f0000 	add	r0, pc, r0
  5af798:	ebf709e3 	bl	371f2c <_ZN3glf14AndroidOpenUrlEPKc>
  5af79c:	e59d0004 	ldr	r0, [sp, #4]
  5af7a0:	e28d1008 	add	r1, sp, #8	; 0x8
  5af7a4:	e240000c 	sub	r0, r0, #12	; 0xc
  5af7a8:	eb1af9f2 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5af7ac:	e28dd014 	add	sp, sp, #20	; 0x14
  5af7b0:	e8bd8000 	pop	{pc}
  5af7b4:	007a0c2c 	.word	0x007a0c2c
  5af7b8:	007c4d64 	.word	0x007c4d64
  5af7bc:	00807830 	.word	0x00807830
