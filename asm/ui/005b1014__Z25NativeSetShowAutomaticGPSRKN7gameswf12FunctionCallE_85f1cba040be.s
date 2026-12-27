/* _Z25NativeSetShowAutomaticGPSRKN7gameswf12FunctionCallE
 * NativeSetShowAutomaticGPS(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11085
 * Address: 0x005b1014  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11085
 * Status: analysis listing
 */

005b1014 <_Z25NativeSetShowAutomaticGPSRKN7gameswf12FunctionCallE>:
  5b1014:	e92d4010 	push	{r4, lr}
  5b1018:	e24dd008 	sub	sp, sp, #8	; 0x8
  5b101c:	e1a0000d 	mov	r0, sp
  5b1020:	e1a0400d 	mov	r4, sp
  5b1024:	ebfa927d 	bl	455a20 <_ZN11PreferencesC1Ev>
  5b1028:	ebf77e77 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b102c:	e5d030cb 	ldrb	r3, [r0, #203]
  5b1030:	e2233001 	eor	r3, r3, #1	; 0x1
  5b1034:	e5c030cb 	strb	r3, [r0, #203]
  5b1038:	e3530000 	cmp	r3, #0	; 0x0
  5b103c:	1a00000a 	bne	5b106c <_Z25NativeSetShowAutomaticGPSRKN7gameswf12FunctionCallE+0x58>
  5b1040:	ebfa009f 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  5b1044:	e3a01001 	mov	r1, #1	; 0x1
  5b1048:	ebfa012a 	bl	4314f8 <_ZN10GPSManager14hideMissionGPSEb>
  5b104c:	ebfa989d 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5b1050:	e1a01000 	mov	r1, r0
  5b1054:	e1a0000d 	mov	r0, sp
  5b1058:	ebfa929e 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5b105c:	e1a0000d 	mov	r0, sp
  5b1060:	ebfa9288 	bl	455a88 <_ZN11PreferencesD1Ev>
  5b1064:	e28dd008 	add	sp, sp, #8	; 0x8
  5b1068:	e8bd8010 	pop	{r4, pc}
  5b106c:	ebfa0094 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  5b1070:	e3a01001 	mov	r1, #1	; 0x1
  5b1074:	ebfa0121 	bl	431500 <_ZN10GPSManager14showMissionGPSEb>
  5b1078:	eafffff3 	b	5b104c <_Z25NativeSetShowAutomaticGPSRKN7gameswf12FunctionCallE+0x38>
