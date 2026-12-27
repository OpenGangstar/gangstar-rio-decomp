/* _Z18NativeMissionFocusRKN7gameswf12FunctionCallE
 * NativeMissionFocus(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16145
 * Address: 0x005a5a08  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16145
 * Status: analysis listing
 */

005a5a08 <_Z18NativeMissionFocusRKN7gameswf12FunctionCallE>:
  5a5a08:	e92d4010 	push	{r4, lr}
  5a5a0c:	ed2d8b02 	vstmdb	sp!, {d8}
  5a5a10:	e590200c 	ldr	r2, [r0, #12]
  5a5a14:	e5903014 	ldr	r3, [r0, #20]
  5a5a18:	e1a04000 	mov	r4, r0
  5a5a1c:	e5922000 	ldr	r2, [r2]
  5a5a20:	e0833083 	add	r3, r3, r3, lsl #1
  5a5a24:	e0820103 	add	r0, r2, r3, lsl #2
  5a5a28:	eb11ca22 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5a2c:	e5943014 	ldr	r3, [r4, #20]
  5a5a30:	e594200c 	ldr	r2, [r4, #12]
  5a5a34:	e2433001 	sub	r3, r3, #1	; 0x1
  5a5a38:	e5922000 	ldr	r2, [r2]
  5a5a3c:	e0833083 	add	r3, r3, r3, lsl #1
  5a5a40:	ec410b18 	vmov	d8, r0, r1
  5a5a44:	e0820103 	add	r0, r2, r3, lsl #2
  5a5a48:	eb11ca1a 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5a4c:	eeb58bc0 	fcmpezd	d8
  5a5a50:	eef1fa10 	fmstat
  5a5a54:	ec410b17 	vmov	d7, r0, r1
  5a5a58:	ca000002 	bgt	5a5a68 <_Z18NativeMissionFocusRKN7gameswf12FunctionCallE+0x60>
  5a5a5c:	eeb57bc0 	fcmpezd	d7
  5a5a60:	eef1fa10 	fmstat
  5a5a64:	da000008 	ble	5a5a8c <_Z18NativeMissionFocusRKN7gameswf12FunctionCallE+0x84>
  5a5a68:	ebf7ad1b 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a5a6c:	e5903014 	ldr	r3, [r0, #20]
  5a5a70:	e5902010 	ldr	r2, [r0, #16]
  5a5a74:	e0620003 	rsb	r0, r2, r3
  5a5a78:	e1b00140 	asrs	r0, r0, #2
  5a5a7c:	15130004 	ldrne	r0, [r3, #-4]
  5a5a80:	ecbd8b02 	vldmia	sp!, {d8}
  5a5a84:	e8bd4010 	pop	{r4, lr}
  5a5a88:	eaf97eb7 	b	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a5a8c:	ecbd8b02 	vldmia	sp!, {d8}
  5a5a90:	e8bd8010 	pop	{r4, pc}
