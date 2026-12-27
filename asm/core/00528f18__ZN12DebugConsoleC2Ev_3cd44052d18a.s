/* _ZN12DebugConsoleC2Ev
 * DebugConsole::DebugConsole()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10244
 * Address: 0x00528f18  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10244
 * Status: analysis listing
 */

00528f18 <_ZN12DebugConsoleC2Ev>:
  528f18:	e92d4070 	push	{r4, r5, r6, lr}
  528f1c:	e1a06000 	mov	r6, r0
  528f20:	e24dd018 	sub	sp, sp, #24	; 0x18
  528f24:	e3a0000c 	mov	r0, #12	; 0xc
  528f28:	ebf98dcb 	bl	38c65c <_Znwj>
  528f2c:	e59f5190 	ldr	r5, [pc, #400]	; 5290c4 <_ZN12DebugConsoleC2Ev+0x1ac>
  528f30:	e59f2190 	ldr	r2, [pc, #400]	; 5290c8 <_ZN12DebugConsoleC2Ev+0x1b0>
  528f34:	e3a04000 	mov	r4, #0	; 0x0
  528f38:	e08f5005 	add	r5, pc, r5
  528f3c:	e59f1188 	ldr	r1, [pc, #392]	; 5290cc <_ZN12DebugConsoleC2Ev+0x1b4>
  528f40:	e7952002 	ldr	r2, [r5, r2]
  528f44:	e08f1001 	add	r1, pc, r1
  528f48:	e2822008 	add	r2, r2, #8	; 0x8
  528f4c:	e1a03000 	mov	r3, r0
  528f50:	e28d0018 	add	r0, sp, #24	; 0x18
  528f54:	e5c34004 	strb	r4, [r3, #4]
  528f58:	e5831008 	str	r1, [r3, #8]
  528f5c:	e5832000 	str	r2, [r3]
  528f60:	e5203004 	str	r3, [r0, #-4]!
  528f64:	eb009692 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  528f68:	e3a00018 	mov	r0, #24	; 0x18
  528f6c:	ebf98dba 	bl	38c65c <_Znwj>
  528f70:	e59f2158 	ldr	r2, [pc, #344]	; 5290d0 <_ZN12DebugConsoleC2Ev+0x1b8>
  528f74:	e59f1158 	ldr	r1, [pc, #344]	; 5290d4 <_ZN12DebugConsoleC2Ev+0x1bc>
  528f78:	eddf7a50 	flds	s15, [pc, #320]
  528f7c:	e7952002 	ldr	r2, [r5, r2]
  528f80:	e08f1001 	add	r1, pc, r1
  528f84:	e2822008 	add	r2, r2, #8	; 0x8
  528f88:	e1a03000 	mov	r3, r0
  528f8c:	e28d0018 	add	r0, sp, #24	; 0x18
  528f90:	edc37a04 	fsts	s15, [r3, #16]
  528f94:	edc37a03 	fsts	s15, [r3, #12]
  528f98:	e5c34004 	strb	r4, [r3, #4]
  528f9c:	e5831008 	str	r1, [r3, #8]
  528fa0:	e5832000 	str	r2, [r3]
  528fa4:	e5c34014 	strb	r4, [r3, #20]
  528fa8:	e5203008 	str	r3, [r0, #-8]!
  528fac:	eb009680 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  528fb0:	e3a00010 	mov	r0, #16	; 0x10
  528fb4:	ebf98da8 	bl	38c65c <_Znwj>
  528fb8:	e59f2118 	ldr	r2, [pc, #280]	; 5290d8 <_ZN12DebugConsoleC2Ev+0x1c0>
  528fbc:	e59f1118 	ldr	r1, [pc, #280]	; 5290dc <_ZN12DebugConsoleC2Ev+0x1c4>
  528fc0:	e3e0c000 	mvn	ip, #0	; 0x0
  528fc4:	e7952002 	ldr	r2, [r5, r2]
  528fc8:	e08f1001 	add	r1, pc, r1
  528fcc:	e2822008 	add	r2, r2, #8	; 0x8
  528fd0:	e1a03000 	mov	r3, r0
  528fd4:	e28d0018 	add	r0, sp, #24	; 0x18
  528fd8:	e583c00c 	str	ip, [r3, #12]
  528fdc:	e5831008 	str	r1, [r3, #8]
  528fe0:	e5c34004 	strb	r4, [r3, #4]
  528fe4:	e5832000 	str	r2, [r3]
  528fe8:	e520300c 	str	r3, [r0, #-12]!
  528fec:	eb009670 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  528ff0:	e3a0001c 	mov	r0, #28	; 0x1c
  528ff4:	ebf98d98 	bl	38c65c <_Znwj>
  528ff8:	e59f20e0 	ldr	r2, [pc, #224]	; 5290e0 <_ZN12DebugConsoleC2Ev+0x1c8>
  528ffc:	e59f10e0 	ldr	r1, [pc, #224]	; 5290e4 <_ZN12DebugConsoleC2Ev+0x1cc>
  529000:	e7952002 	ldr	r2, [r5, r2]
  529004:	e08f1001 	add	r1, pc, r1
  529008:	e2822008 	add	r2, r2, #8	; 0x8
  52900c:	e1a03000 	mov	r3, r0
  529010:	e28d0018 	add	r0, sp, #24	; 0x18
  529014:	e5c34004 	strb	r4, [r3, #4]
  529018:	e5831008 	str	r1, [r3, #8]
  52901c:	e5832000 	str	r2, [r3]
  529020:	e583400c 	str	r4, [r3, #12]
  529024:	e5203010 	str	r3, [r0, #-16]!
  529028:	eb009661 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  52902c:	e3a00010 	mov	r0, #16	; 0x10
  529030:	ebf98d89 	bl	38c65c <_Znwj>
  529034:	e59f20ac 	ldr	r2, [pc, #172]	; 5290e8 <_ZN12DebugConsoleC2Ev+0x1d0>
  529038:	e59f10ac 	ldr	r1, [pc, #172]	; 5290ec <_ZN12DebugConsoleC2Ev+0x1d4>
  52903c:	e7952002 	ldr	r2, [r5, r2]
  529040:	e08f1001 	add	r1, pc, r1
  529044:	e2822008 	add	r2, r2, #8	; 0x8
  529048:	e1a03000 	mov	r3, r0
  52904c:	e28d0018 	add	r0, sp, #24	; 0x18
  529050:	e5c34004 	strb	r4, [r3, #4]
  529054:	e5831008 	str	r1, [r3, #8]
  529058:	e5832000 	str	r2, [r3]
  52905c:	e583400c 	str	r4, [r3, #12]
  529060:	e5203014 	str	r3, [r0, #-20]!
  529064:	eb009652 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  529068:	e3a0001c 	mov	r0, #28	; 0x1c
  52906c:	ebf98d7a 	bl	38c65c <_Znwj>
  529070:	e59f2078 	ldr	r2, [pc, #120]	; 5290f0 <_ZN12DebugConsoleC2Ev+0x1d8>
  529074:	e59f1078 	ldr	r1, [pc, #120]	; 5290f4 <_ZN12DebugConsoleC2Ev+0x1dc>
  529078:	e7952002 	ldr	r2, [r5, r2]
  52907c:	e08f1001 	add	r1, pc, r1
  529080:	e2822008 	add	r2, r2, #8	; 0x8
  529084:	e1a03000 	mov	r3, r0
  529088:	e28d0018 	add	r0, sp, #24	; 0x18
  52908c:	e5c34004 	strb	r4, [r3, #4]
  529090:	e5831008 	str	r1, [r3, #8]
  529094:	e5832000 	str	r2, [r3]
  529098:	e583400c 	str	r4, [r3, #12]
  52909c:	e5203018 	str	r3, [r0, #-24]!
  5290a0:	e1a0000d 	mov	r0, sp
  5290a4:	eb009642 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  5290a8:	e59f3048 	ldr	r3, [pc, #72]	; 5290f8 <_ZN12DebugConsoleC2Ev+0x1e0>
  5290ac:	e1a00006 	mov	r0, r6
  5290b0:	e7953003 	ldr	r3, [r5, r3]
  5290b4:	e5834000 	str	r4, [r3]
  5290b8:	e28dd018 	add	sp, sp, #24	; 0x18
  5290bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5290c0:	00000000 	.word	0x00000000
  5290c4:	0095c56c 	.word	0x0095c56c
  5290c8:	0000334c 	.word	0x0000334c
  5290cc:	0081ceb4 	.word	0x0081ceb4
  5290d0:	000025d4 	.word	0x000025d4
  5290d4:	0081ce80 	.word	0x0081ce80
  5290d8:	00002a58 	.word	0x00002a58
  5290dc:	0081ce44 	.word	0x0081ce44
  5290e0:	00000f70 	.word	0x00000f70
  5290e4:	00825080 	.word	0x00825080
  5290e8:	00000858 	.word	0x00000858
  5290ec:	0080dbf4 	.word	0x0080dbf4
  5290f0:	00001e5c 	.word	0x00001e5c
  5290f4:	0081cd98 	.word	0x0081cd98
  5290f8:	0000459c 	.word	0x0000459c
