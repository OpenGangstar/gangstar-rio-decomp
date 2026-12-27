/* _Z13NativeRentCarRKN7gameswf12FunctionCallE
 * NativeRentCar(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7992
 * Address: 0x005afb4c  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7992
 * Status: analysis listing
 */

005afb4c <_Z13NativeRentCarRKN7gameswf12FunctionCallE>:
  5afb4c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5afb50:	e5903014 	ldr	r3, [r0, #20]
  5afb54:	e590200c 	ldr	r2, [r0, #12]
  5afb58:	e59f4128 	ldr	r4, [pc, #296]	; 5afc88 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x13c>
  5afb5c:	e0833083 	add	r3, r3, r3, lsl #1
  5afb60:	e59f5124 	ldr	r5, [pc, #292]	; 5afc8c <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x140>
  5afb64:	e5922000 	ldr	r2, [r2]
  5afb68:	e08f4004 	add	r4, pc, r4
  5afb6c:	e0820103 	add	r0, r2, r3, lsl #2
  5afb70:	eb11a1d0 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5afb74:	e59f2114 	ldr	r2, [pc, #276]	; 5afc90 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x144>
  5afb78:	e3073af0 	movw	r3, #31472	; 0x7af0
  5afb7c:	e3403001 	movt	r3, #1	; 0x1
  5afb80:	e7946002 	ldr	r6, [r4, r2]
  5afb84:	e59f2108 	ldr	r2, [pc, #264]	; 5afc94 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x148>
  5afb88:	e596c000 	ldr	ip, [r6]
  5afb8c:	e7942002 	ldr	r2, [r4, r2]
  5afb90:	e79c3003 	ldr	r3, [ip, r3]
  5afb94:	e5922000 	ldr	r2, [r2]
  5afb98:	e593c010 	ldr	ip, [r3, #16]
  5afb9c:	e59c3000 	ldr	r3, [ip]
  5afba0:	ec410b16 	vmov	d6, r0, r1
  5afba4:	eefd7bc6 	ftosizd	s15, d6
  5afba8:	e1a0000c 	mov	r0, ip
  5afbac:	ee171a90 	fmrs	r1, s15
  5afbb0:	e1a0e00f 	mov	lr, pc
  5afbb4:	e593f008 	ldr	pc, [r3, #8]
  5afbb8:	e7943005 	ldr	r3, [r4, r5]
  5afbbc:	e5d37000 	ldrb	r7, [r3]
  5afbc0:	e3570000 	cmp	r7, #0	; 0x0
  5afbc4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5afbc8:	ebf7838f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afbcc:	e5903004 	ldr	r3, [r0, #4]
  5afbd0:	e3530000 	cmp	r3, #0	; 0x0
  5afbd4:	0a00000a 	beq	5afc04 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xb8>
  5afbd8:	e5960000 	ldr	r0, [r6]
  5afbdc:	ebf78753 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  5afbe0:	e3500000 	cmp	r0, #0	; 0x0
  5afbe4:	1a00000a 	bne	5afc14 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xc8>
  5afbe8:	e59f60a8 	ldr	r6, [pc, #168]	; 5afc98 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x14c>
  5afbec:	e7943006 	ldr	r3, [r4, r6]
  5afbf0:	e5d37000 	ldrb	r7, [r3]
  5afbf4:	e3570000 	cmp	r7, #0	; 0x0
  5afbf8:	0a00000e 	beq	5afc38 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xec>
  5afbfc:	e3a02000 	mov	r2, #0	; 0x0
  5afc00:	e5c32000 	strb	r2, [r3]
  5afc04:	e7943005 	ldr	r3, [r4, r5]
  5afc08:	e3a02001 	mov	r2, #1	; 0x1
  5afc0c:	e5c32000 	strb	r2, [r3]
  5afc10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5afc14:	ebf7837c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afc18:	e59f6078 	ldr	r6, [pc, #120]	; 5afc98 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x14c>
  5afc1c:	e1a03007 	mov	r3, r7
  5afc20:	e3031124 	movw	r1, #12580	; 0x3124
  5afc24:	e3032281 	movw	r2, #12929	; 0x3281
  5afc28:	e5900004 	ldr	r0, [r0, #4]
  5afc2c:	eb00399b 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  5afc30:	e7943006 	ldr	r3, [r4, r6]
  5afc34:	eafffff0 	b	5afbfc <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xb0>
  5afc38:	ebf715bf 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5afc3c:	ebf715ee 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  5afc40:	e2508000 	subs	r8, r0, #0	; 0x0
  5afc44:	0a000007 	beq	5afc68 <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0x11c>
  5afc48:	ebf7836f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afc4c:	e1a03007 	mov	r3, r7
  5afc50:	e3031124 	movw	r1, #12580	; 0x3124
  5afc54:	e3032265 	movw	r2, #12901	; 0x3265
  5afc58:	e5900004 	ldr	r0, [r0, #4]
  5afc5c:	eb00398f 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  5afc60:	e7943006 	ldr	r3, [r4, r6]
  5afc64:	eaffffe4 	b	5afbfc <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xb0>
  5afc68:	ebf78367 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afc6c:	e1a03008 	mov	r3, r8
  5afc70:	e3031124 	movw	r1, #12580	; 0x3124
  5afc74:	e3032125 	movw	r2, #12581	; 0x3125
  5afc78:	e5900004 	ldr	r0, [r0, #4]
  5afc7c:	eb003987 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  5afc80:	e7943006 	ldr	r3, [r4, r6]
  5afc84:	eaffffdc 	b	5afbfc <_Z13NativeRentCarRKN7gameswf12FunctionCallE+0xb0>
  5afc88:	008d593c 	.word	0x008d593c
  5afc8c:	00002b5c 	.word	0x00002b5c
  5afc90:	000047e0 	.word	0x000047e0
  5afc94:	00003748 	.word	0x00003748
  5afc98:	00001020 	.word	0x00001020
