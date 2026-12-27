/* _Z17NativeSetPlaylistRKN7gameswf12FunctionCallE
 * NativeSetPlaylist(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24885
 * Address: 0x005a00e4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24885
 * Status: analysis listing
 */

005a00e4 <_Z17NativeSetPlaylistRKN7gameswf12FunctionCallE>:
  5a00e4:	e92d4010 	push	{r4, lr}
  5a00e8:	ed2d8b02 	vstmdb	sp!, {d8}
  5a00ec:	e5903014 	ldr	r3, [r0, #20]
  5a00f0:	e590200c 	ldr	r2, [r0, #12]
  5a00f4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5a00f8:	e0833083 	add	r3, r3, r3, lsl #1
  5a00fc:	e5922000 	ldr	r2, [r2]
  5a0100:	e0820103 	add	r0, r2, r3, lsl #2
  5a0104:	eb11e06b 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a0108:	ec410b18 	vmov	d8, r0, r1
  5a010c:	ebf7c307 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a0110:	eeb07b00 	fconstd	d7, #0
  5a0114:	ee388b47 	fsubd	d8, d8, d7
  5a0118:	eefd7bc8 	ftosizd	s15, d8
  5a011c:	ee171a90 	fmrs	r1, s15
  5a0120:	ebfe86ad 	bl	541bdc <_ZN12SoundManager11setPlaylistEi>
  5a0124:	e59f308c 	ldr	r3, [pc, #140]	; 5a01b8 <_Z17NativeSetPlaylistRKN7gameswf12FunctionCallE+0xd4>
  5a0128:	e79f4003 	ldr	r4, [pc, r3]
  5a012c:	e5943000 	ldr	r3, [r4]
  5a0130:	e3530000 	cmp	r3, #0	; 0x0
  5a0134:	0a000013 	beq	5a0188 <_Z17NativeSetPlaylistRKN7gameswf12FunctionCallE+0xa4>
  5a0138:	e1a00003 	mov	r0, r3
  5a013c:	e5933000 	ldr	r3, [r3]
  5a0140:	e1a0e00f 	mov	lr, pc
  5a0144:	e593f140 	ldr	pc, [r3, #320]
  5a0148:	e3500000 	cmp	r0, #0	; 0x0
  5a014c:	0a00000d 	beq	5a0188 <_Z17NativeSetPlaylistRKN7gameswf12FunctionCallE+0xa4>
  5a0150:	e5943000 	ldr	r3, [r4]
  5a0154:	e1a00003 	mov	r0, r3
  5a0158:	e5933000 	ldr	r3, [r3]
  5a015c:	e1a0e00f 	mov	lr, pc
  5a0160:	e593f140 	ldr	pc, [r3, #320]
  5a0164:	e1a04000 	mov	r4, r0
  5a0168:	ebf7aa62 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a016c:	e59414f0 	ldr	r1, [r4, #1264]
  5a0170:	e59000a4 	ldr	r0, [r0, #164]
  5a0174:	ebfa5cc9 	bl	4374a0 <_ZN5Radio10setStationEi>
  5a0178:	ebf7c2ec 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a017c:	e59414f0 	ldr	r1, [r4, #1264]
  5a0180:	e3a02000 	mov	r2, #0	; 0x0
  5a0184:	ebfe8d5d 	bl	543700 <_ZN12SoundManager18changeRadioStationEib>
  5a0188:	e1a0000d 	mov	r0, sp
  5a018c:	e1a0400d 	mov	r4, sp
  5a0190:	ebfad622 	bl	455a20 <_ZN11PreferencesC1Ev>
  5a0194:	ebfadc4b 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5a0198:	e1a01000 	mov	r1, r0
  5a019c:	e1a0000d 	mov	r0, sp
  5a01a0:	ebfad64c 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5a01a4:	e1a0000d 	mov	r0, sp
  5a01a8:	ebfad636 	bl	455a88 <_ZN11PreferencesD1Ev>
  5a01ac:	e28dd008 	add	sp, sp, #8	; 0x8
  5a01b0:	ecbd8b02 	vldmia	sp!, {d8}
  5a01b4:	e8bd8010 	pop	{r4, pc}
  5a01b8:	008e8ac4 	.word	0x008e8ac4
