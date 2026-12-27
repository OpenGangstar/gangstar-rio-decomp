/* _Z22NativeSetWheelieStopieRKN7gameswf12FunctionCallE
 * NativeSetWheelieStopie(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16803
 * Address: 0x005b0fd0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16803
 * Status: analysis listing
 */

005b0fd0 <_Z22NativeSetWheelieStopieRKN7gameswf12FunctionCallE>:
  5b0fd0:	e92d4010 	push	{r4, lr}
  5b0fd4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5b0fd8:	e1a0000d 	mov	r0, sp
  5b0fdc:	e1a0400d 	mov	r4, sp
  5b0fe0:	ebfa928e 	bl	455a20 <_ZN11PreferencesC1Ev>
  5b0fe4:	ebf77e88 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0fe8:	e5d030ca 	ldrb	r3, [r0, #202]
  5b0fec:	e2233001 	eor	r3, r3, #1	; 0x1
  5b0ff0:	e5c030ca 	strb	r3, [r0, #202]
  5b0ff4:	ebfa98b3 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5b0ff8:	e1a01000 	mov	r1, r0
  5b0ffc:	e1a0000d 	mov	r0, sp
  5b1000:	ebfa92b4 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5b1004:	e1a0000d 	mov	r0, sp
  5b1008:	ebfa929e 	bl	455a88 <_ZN11PreferencesD1Ev>
  5b100c:	e28dd008 	add	sp, sp, #8	; 0x8
  5b1010:	e8bd8010 	pop	{r4, pc}
