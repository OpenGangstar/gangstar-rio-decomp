/* _ZN12SkyBoxColors9serializeER10DataStream
 * SkyBoxColors::serialize(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8248
 * Address: 0x0050d030  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SkyBoxColors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8248
 * Status: analysis listing
 */

0050d030 <_ZN12SkyBoxColors9serializeER10DataStream>:
  50d030:	e92d4070 	push	{r4, r5, r6, lr}
  50d034:	e1a04000 	mov	r4, r0
  50d038:	e1a05001 	mov	r5, r1
  50d03c:	e1a00001 	mov	r0, r1
  50d040:	e5d41000 	ldrb	r1, [r4]
  50d044:	eb00a1c2 	bl	535754 <_ZN10DataStream12WriteBooleanEb>
  50d048:	e1a00005 	mov	r0, r5
  50d04c:	e5d41004 	ldrb	r1, [r4, #4]
  50d050:	eb00a1c2 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d054:	e1a00005 	mov	r0, r5
  50d058:	e5d41005 	ldrb	r1, [r4, #5]
  50d05c:	eb00a1bf 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d060:	e1a00005 	mov	r0, r5
  50d064:	e5d41006 	ldrb	r1, [r4, #6]
  50d068:	eb00a1bc 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d06c:	e1a00005 	mov	r0, r5
  50d070:	e5d41008 	ldrb	r1, [r4, #8]
  50d074:	eb00a1b9 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d078:	e1a00005 	mov	r0, r5
  50d07c:	e5d41009 	ldrb	r1, [r4, #9]
  50d080:	eb00a1b6 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d084:	e1a00005 	mov	r0, r5
  50d088:	e5d4100a 	ldrb	r1, [r4, #10]
  50d08c:	eb00a1b3 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d090:	e1a00005 	mov	r0, r5
  50d094:	e5d4100c 	ldrb	r1, [r4, #12]
  50d098:	eb00a1b0 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d09c:	e1a00005 	mov	r0, r5
  50d0a0:	e5d4100d 	ldrb	r1, [r4, #13]
  50d0a4:	eb00a1ad 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0a8:	e1a00005 	mov	r0, r5
  50d0ac:	e5d4100e 	ldrb	r1, [r4, #14]
  50d0b0:	eb00a1aa 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0b4:	e1a00005 	mov	r0, r5
  50d0b8:	e5d41010 	ldrb	r1, [r4, #16]
  50d0bc:	eb00a1a7 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0c0:	e1a00005 	mov	r0, r5
  50d0c4:	e5d41011 	ldrb	r1, [r4, #17]
  50d0c8:	eb00a1a4 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0cc:	e1a00005 	mov	r0, r5
  50d0d0:	e5d41012 	ldrb	r1, [r4, #18]
  50d0d4:	eb00a1a1 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0d8:	e1a00005 	mov	r0, r5
  50d0dc:	e5d41014 	ldrb	r1, [r4, #20]
  50d0e0:	eb00a19e 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0e4:	e1a00005 	mov	r0, r5
  50d0e8:	e5d41015 	ldrb	r1, [r4, #21]
  50d0ec:	eb00a19b 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0f0:	e1a00005 	mov	r0, r5
  50d0f4:	e5d41016 	ldrb	r1, [r4, #22]
  50d0f8:	eb00a198 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d0fc:	e1a00005 	mov	r0, r5
  50d100:	e5d41018 	ldrb	r1, [r4, #24]
  50d104:	eb00a195 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d108:	e1a00005 	mov	r0, r5
  50d10c:	e5d41019 	ldrb	r1, [r4, #25]
  50d110:	eb00a192 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d114:	e1a00005 	mov	r0, r5
  50d118:	e5d4101a 	ldrb	r1, [r4, #26]
  50d11c:	eb00a18f 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d120:	e1a00005 	mov	r0, r5
  50d124:	e5d4101c 	ldrb	r1, [r4, #28]
  50d128:	eb00a18c 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d12c:	e1a00005 	mov	r0, r5
  50d130:	e5d4101d 	ldrb	r1, [r4, #29]
  50d134:	eb00a189 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d138:	e1a00005 	mov	r0, r5
  50d13c:	e5d4101e 	ldrb	r1, [r4, #30]
  50d140:	eb00a186 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d144:	e1a00005 	mov	r0, r5
  50d148:	e5d41020 	ldrb	r1, [r4, #32]
  50d14c:	eb00a183 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d150:	e1a00005 	mov	r0, r5
  50d154:	e5d41021 	ldrb	r1, [r4, #33]
  50d158:	eb00a180 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d15c:	e1a00005 	mov	r0, r5
  50d160:	e5d41022 	ldrb	r1, [r4, #34]
  50d164:	eb00a17d 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d168:	e1a00005 	mov	r0, r5
  50d16c:	e5d41024 	ldrb	r1, [r4, #36]
  50d170:	eb00a17a 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d174:	e1a00005 	mov	r0, r5
  50d178:	e5d41025 	ldrb	r1, [r4, #37]
  50d17c:	eb00a177 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d180:	e1a00005 	mov	r0, r5
  50d184:	e5d41026 	ldrb	r1, [r4, #38]
  50d188:	eb00a174 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d18c:	e1a00005 	mov	r0, r5
  50d190:	e5d41028 	ldrb	r1, [r4, #40]
  50d194:	eb00a171 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d198:	e1a00005 	mov	r0, r5
  50d19c:	e5d41029 	ldrb	r1, [r4, #41]
  50d1a0:	eb00a16e 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d1a4:	e1a00005 	mov	r0, r5
  50d1a8:	e5d4102a 	ldrb	r1, [r4, #42]
  50d1ac:	eb00a16b 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d1b0:	e1a00005 	mov	r0, r5
  50d1b4:	e5d4102c 	ldrb	r1, [r4, #44]
  50d1b8:	eb00a168 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d1bc:	e1a00005 	mov	r0, r5
  50d1c0:	e5d4102d 	ldrb	r1, [r4, #45]
  50d1c4:	eb00a165 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d1c8:	e1a00005 	mov	r0, r5
  50d1cc:	e5d4102e 	ldrb	r1, [r4, #46]
  50d1d0:	eb00a162 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d1d4:	e1a00005 	mov	r0, r5
  50d1d8:	e5941030 	ldr	r1, [r4, #48]
  50d1dc:	eb00a188 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50d1e0:	e1a00005 	mov	r0, r5
  50d1e4:	e5941034 	ldr	r1, [r4, #52]
  50d1e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  50d1ec:	ea00a184 	b	535804 <_ZN10DataStream10WriteFloatEf>
