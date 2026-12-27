/* _Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc
 * detectSpecialDevices(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6436
 * Address: 0x003b5040  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:detectSpecialDevices
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6436
 * Status: analysis listing
 */

003b5040 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc>:
  3b5040:	e92d4070 	push	{r4, r5, r6, lr}
  3b5044:	e1a06001 	mov	r6, r1
  3b5048:	e59f110c 	ldr	r1, [pc, #268]	; 3b515c <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x11c>
  3b504c:	e1a05000 	mov	r5, r0
  3b5050:	e59f4108 	ldr	r4, [pc, #264]	; 3b5160 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x120>
  3b5054:	e08f1001 	add	r1, pc, r1
  3b5058:	eb010c11 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b505c:	e08f4004 	add	r4, pc, r4
  3b5060:	e3500000 	cmp	r0, #0	; 0x0
  3b5064:	1a00000a 	bne	3b5094 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x54>
  3b5068:	e59f10f4 	ldr	r1, [pc, #244]	; 3b5164 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x124>
  3b506c:	e1a00006 	mov	r0, r6
  3b5070:	e08f1001 	add	r1, pc, r1
  3b5074:	ebfeee6f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b5078:	e3500000 	cmp	r0, #0	; 0x0
  3b507c:	1a000004 	bne	3b5094 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x54>
  3b5080:	e59f30e0 	ldr	r3, [pc, #224]	; 3b5168 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x128>
  3b5084:	e3a02001 	mov	r2, #1	; 0x1
  3b5088:	e7943003 	ldr	r3, [r4, r3]
  3b508c:	e5c32000 	strb	r2, [r3]
  3b5090:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b5094:	e59f10d0 	ldr	r1, [pc, #208]	; 3b516c <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x12c>
  3b5098:	e1a00005 	mov	r0, r5
  3b509c:	e08f1001 	add	r1, pc, r1
  3b50a0:	eb010bff 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b50a4:	e3500000 	cmp	r0, #0	; 0x0
  3b50a8:	1a00000a 	bne	3b50d8 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x98>
  3b50ac:	e59f10bc 	ldr	r1, [pc, #188]	; 3b5170 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x130>
  3b50b0:	e1a00006 	mov	r0, r6
  3b50b4:	e08f1001 	add	r1, pc, r1
  3b50b8:	ebfeee5e 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b50bc:	e3500000 	cmp	r0, #0	; 0x0
  3b50c0:	1a000004 	bne	3b50d8 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x98>
  3b50c4:	e59f30a8 	ldr	r3, [pc, #168]	; 3b5174 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x134>
  3b50c8:	e3a02001 	mov	r2, #1	; 0x1
  3b50cc:	e7943003 	ldr	r3, [r4, r3]
  3b50d0:	e5c32000 	strb	r2, [r3]
  3b50d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b50d8:	e59f1098 	ldr	r1, [pc, #152]	; 3b5178 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x138>
  3b50dc:	e1a00005 	mov	r0, r5
  3b50e0:	e08f1001 	add	r1, pc, r1
  3b50e4:	eb010bee 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b50e8:	e3500000 	cmp	r0, #0	; 0x0
  3b50ec:	0a00000f 	beq	3b5130 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0xf0>
  3b50f0:	e59f1084 	ldr	r1, [pc, #132]	; 3b517c <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x13c>
  3b50f4:	e1a00005 	mov	r0, r5
  3b50f8:	e08f1001 	add	r1, pc, r1
  3b50fc:	eb010be8 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b5100:	e3500000 	cmp	r0, #0	; 0x0
  3b5104:	18bd8070 	popne	{r4, r5, r6, pc}
  3b5108:	e59f1070 	ldr	r1, [pc, #112]	; 3b5180 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x140>
  3b510c:	e1a00006 	mov	r0, r6
  3b5110:	e08f1001 	add	r1, pc, r1
  3b5114:	ebfeee47 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b5118:	e3500000 	cmp	r0, #0	; 0x0
  3b511c:	059f3060 	ldreq	r3, [pc, #96]	; 3b5184 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x144>
  3b5120:	03a02001 	moveq	r2, #1	; 0x1
  3b5124:	07943003 	ldreq	r3, [r4, r3]
  3b5128:	05c32000 	strbeq	r2, [r3]
  3b512c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b5130:	e59f1050 	ldr	r1, [pc, #80]	; 3b5188 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x148>
  3b5134:	e1a00006 	mov	r0, r6
  3b5138:	e08f1001 	add	r1, pc, r1
  3b513c:	ebfeee3d 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b5140:	e3500000 	cmp	r0, #0	; 0x0
  3b5144:	1affffe9 	bne	3b50f0 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0xb0>
  3b5148:	e59f303c 	ldr	r3, [pc, #60]	; 3b518c <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc+0x14c>
  3b514c:	e3a02001 	mov	r2, #1	; 0x1
  3b5150:	e7943003 	ldr	r3, [r4, r3]
  3b5154:	e5c32000 	strb	r2, [r3]
  3b5158:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b515c:	009780b0 	.word	0x009780b0
  3b5160:	00ad0448 	.word	0x00ad0448
  3b5164:	0097809c 	.word	0x0097809c
  3b5168:	00001c9c 	.word	0x00001c9c
  3b516c:	00978078 	.word	0x00978078
  3b5170:	0097805c 	.word	0x0097805c
  3b5174:	0000213c 	.word	0x0000213c
  3b5178:	0097803c 	.word	0x0097803c
  3b517c:	0097802c 	.word	0x0097802c
  3b5180:	00978000 	.word	0x00978000
  3b5184:	000013f8 	.word	0x000013f8
  3b5188:	00977fd8 	.word	0x00977fd8
  3b518c:	00003bfc 	.word	0x00003bfc
