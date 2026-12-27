/* _ZN7Structs10GameObject4ReadER10DataStream
 * Structs::GameObject::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21302
 * Address: 0x004a41d4  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21302
 * Status: analysis listing
 */

004a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>:
  4a41d4:	e92d4070 	push	{r4, r5, r6, lr}
  4a41d8:	e1a05001 	mov	r5, r1
  4a41dc:	e1a04000 	mov	r4, r0
  4a41e0:	ebfdee55 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4a41e4:	e1a00005 	mov	r0, r5
  4a41e8:	eb02447e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a41ec:	e5840064 	str	r0, [r4, #100]
  4a41f0:	e1a00005 	mov	r0, r5
  4a41f4:	eb02449f 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a41f8:	e5840068 	str	r0, [r4, #104]
  4a41fc:	e1a00005 	mov	r0, r5
  4a4200:	eb024478 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4204:	e584006c 	str	r0, [r4, #108]
  4a4208:	e1a00005 	mov	r0, r5
  4a420c:	eb024475 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4210:	e5840070 	str	r0, [r4, #112]
  4a4214:	e1a00005 	mov	r0, r5
  4a4218:	eb024472 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a421c:	e5840074 	str	r0, [r4, #116]
  4a4220:	e1a00005 	mov	r0, r5
  4a4224:	eb02446f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4228:	e5840078 	str	r0, [r4, #120]
  4a422c:	e1a00005 	mov	r0, r5
  4a4230:	eb024447 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a4234:	e5c4007c 	strb	r0, [r4, #124]
  4a4238:	e1a00005 	mov	r0, r5
  4a423c:	eb024469 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4240:	e5840080 	str	r0, [r4, #128]
  4a4244:	e1a00005 	mov	r0, r5
  4a4248:	eb024466 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a424c:	e5840084 	str	r0, [r4, #132]
  4a4250:	e1a00005 	mov	r0, r5
  4a4254:	eb02443e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a4258:	e5c40088 	strb	r0, [r4, #136]
  4a425c:	e1a00005 	mov	r0, r5
  4a4260:	eb02443b 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a4264:	e5c40089 	strb	r0, [r4, #137]
  4a4268:	e1a00005 	mov	r0, r5
  4a426c:	eb024481 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a4270:	e584008c 	str	r0, [r4, #140]
  4a4274:	e1a00005 	mov	r0, r5
  4a4278:	eb02447e 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a427c:	e5840090 	str	r0, [r4, #144]
  4a4280:	e1a00005 	mov	r0, r5
  4a4284:	eb024457 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4288:	e5840094 	str	r0, [r4, #148]
  4a428c:	e1a00005 	mov	r0, r5
  4a4290:	eb024454 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4294:	e5840098 	str	r0, [r4, #152]
  4a4298:	e1a00005 	mov	r0, r5
  4a429c:	eb024451 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42a0:	e584009c 	str	r0, [r4, #156]
  4a42a4:	e1a00005 	mov	r0, r5
  4a42a8:	eb02444e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42ac:	e58400a0 	str	r0, [r4, #160]
  4a42b0:	e1a00005 	mov	r0, r5
  4a42b4:	eb02444b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42b8:	e58400a4 	str	r0, [r4, #164]
  4a42bc:	e1a00005 	mov	r0, r5
  4a42c0:	eb024448 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42c4:	e58400a8 	str	r0, [r4, #168]
  4a42c8:	e1a00005 	mov	r0, r5
  4a42cc:	eb024445 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42d0:	e58400ac 	str	r0, [r4, #172]
  4a42d4:	e1a00005 	mov	r0, r5
  4a42d8:	eb024442 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42dc:	e58400b0 	str	r0, [r4, #176]
  4a42e0:	e1a00005 	mov	r0, r5
  4a42e4:	eb02443f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42e8:	e58400b4 	str	r0, [r4, #180]
  4a42ec:	e1a00005 	mov	r0, r5
  4a42f0:	eb02443c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a42f4:	e58400b8 	str	r0, [r4, #184]
  4a42f8:	e1a00005 	mov	r0, r5
  4a42fc:	eb024439 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a4300:	e58400bc 	str	r0, [r4, #188]
  4a4304:	e1a00005 	mov	r0, r5
  4a4308:	eb024436 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a430c:	e58400c0 	str	r0, [r4, #192]
  4a4310:	e8bd8070 	pop	{r4, r5, r6, pc}
