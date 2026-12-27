/* _Z20NativeSetCalibrationRKN7gameswf12FunctionCallE
 * NativeSetCalibration(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10400
 * Address: 0x005b0058  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10400
 * Status: analysis listing
 */

005b0058 <_Z20NativeSetCalibrationRKN7gameswf12FunctionCallE>:
  5b0058:	e92d4010 	push	{r4, lr}
  5b005c:	e5903014 	ldr	r3, [r0, #20]
  5b0060:	e590200c 	ldr	r2, [r0, #12]
  5b0064:	e24dd008 	sub	sp, sp, #8	; 0x8
  5b0068:	e1a0400d 	mov	r4, sp
  5b006c:	e0833083 	add	r3, r3, r3, lsl #1
  5b0070:	e5922000 	ldr	r2, [r2]
  5b0074:	e0820103 	add	r0, r2, r3, lsl #2
  5b0078:	eb11a08e 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b007c:	e59f3044 	ldr	r3, [pc, #68]	; 5b00c8 <_Z20NativeSetCalibrationRKN7gameswf12FunctionCallE+0x70>
  5b0080:	e79f3003 	ldr	r3, [pc, r3]
  5b0084:	ec410b16 	vmov	d6, r0, r1
  5b0088:	eefd7bc6 	ftosizd	s15, d6
  5b008c:	e1a0000d 	mov	r0, sp
  5b0090:	edc37a00 	fsts	s15, [r3]
  5b0094:	ebfa9661 	bl	455a20 <_ZN11PreferencesC1Ev>
  5b0098:	ebfa9c8a 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5b009c:	e1a01000 	mov	r1, r0
  5b00a0:	e1a0000d 	mov	r0, sp
  5b00a4:	ebfa968b 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5b00a8:	e59f301c 	ldr	r3, [pc, #28]	; 5b00cc <_Z20NativeSetCalibrationRKN7gameswf12FunctionCallE+0x74>
  5b00ac:	e3a02000 	mov	r2, #0	; 0x0
  5b00b0:	e1a0000d 	mov	r0, sp
  5b00b4:	e79f3003 	ldr	r3, [pc, r3]
  5b00b8:	e5c32000 	strb	r2, [r3]
  5b00bc:	ebfa9671 	bl	455a88 <_ZN11PreferencesD1Ev>
  5b00c0:	e28dd008 	add	sp, sp, #8	; 0x8
  5b00c4:	e8bd8010 	pop	{r4, pc}
  5b00c8:	008d8b74 	.word	0x008d8b74
  5b00cc:	008d95f0 	.word	0x008d95f0
