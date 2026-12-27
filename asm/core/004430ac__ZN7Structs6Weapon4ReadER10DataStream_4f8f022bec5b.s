/* _ZN7Structs6Weapon4ReadER10DataStream
 * Structs::Weapon::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23223
 * Address: 0x004430ac  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23223
 * Status: analysis listing
 */

004430ac <_ZN7Structs6Weapon4ReadER10DataStream>:
  4430ac:	e92d4070 	push	{r4, r5, r6, lr}
  4430b0:	e1a05001 	mov	r5, r1
  4430b4:	e1a04000 	mov	r4, r0
  4430b8:	ebff729f 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4430bc:	e1a00005 	mov	r0, r5
  4430c0:	eb03c8c8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4430c4:	e5840064 	str	r0, [r4, #100]
  4430c8:	e1a00005 	mov	r0, r5
  4430cc:	eb03c8c5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4430d0:	e5840068 	str	r0, [r4, #104]
  4430d4:	e1a00005 	mov	r0, r5
  4430d8:	eb03c8c2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4430dc:	e584006c 	str	r0, [r4, #108]
  4430e0:	e1a00005 	mov	r0, r5
  4430e4:	eb03c8bf 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4430e8:	e5840070 	str	r0, [r4, #112]
  4430ec:	e1a00005 	mov	r0, r5
  4430f0:	eb03c897 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4430f4:	e5c40074 	strb	r0, [r4, #116]
  4430f8:	e1a00005 	mov	r0, r5
  4430fc:	eb03c8b9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443100:	e5840078 	str	r0, [r4, #120]
  443104:	e1a00005 	mov	r0, r5
  443108:	eb03c8b6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44310c:	e584007c 	str	r0, [r4, #124]
  443110:	e1a00005 	mov	r0, r5
  443114:	eb03c8b3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443118:	e5840080 	str	r0, [r4, #128]
  44311c:	e1a00005 	mov	r0, r5
  443120:	eb03c8b0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443124:	e5840084 	str	r0, [r4, #132]
  443128:	e1a00005 	mov	r0, r5
  44312c:	eb03c8ad 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443130:	e5840088 	str	r0, [r4, #136]
  443134:	e1a00005 	mov	r0, r5
  443138:	eb03c8aa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44313c:	e584008c 	str	r0, [r4, #140]
  443140:	e1a00005 	mov	r0, r5
  443144:	eb03c8a7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443148:	e2841094 	add	r1, r4, #148	; 0x94
  44314c:	e5840090 	str	r0, [r4, #144]
  443150:	e1a00005 	mov	r0, r5
  443154:	eb03c93e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  443158:	e1a00005 	mov	r0, r5
  44315c:	eb03c8a1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443160:	e5840098 	str	r0, [r4, #152]
  443164:	e1a00005 	mov	r0, r5
  443168:	eb03c89e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44316c:	e584009c 	str	r0, [r4, #156]
  443170:	e1a00005 	mov	r0, r5
  443174:	eb03c89b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443178:	e58400a0 	str	r0, [r4, #160]
  44317c:	e1a00005 	mov	r0, r5
  443180:	eb03c898 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443184:	e58400a4 	str	r0, [r4, #164]
  443188:	e1a00005 	mov	r0, r5
  44318c:	eb03c895 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443190:	e58400a8 	str	r0, [r4, #168]
  443194:	e1a00005 	mov	r0, r5
  443198:	eb03c892 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44319c:	e58400ac 	str	r0, [r4, #172]
  4431a0:	e1a00005 	mov	r0, r5
  4431a4:	eb03c88f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4431a8:	e58400b0 	str	r0, [r4, #176]
  4431ac:	e1a00005 	mov	r0, r5
  4431b0:	eb03c88c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4431b4:	e58400b4 	str	r0, [r4, #180]
  4431b8:	e1a00005 	mov	r0, r5
  4431bc:	eb03c889 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4431c0:	e28410bc 	add	r1, r4, #188	; 0xbc
  4431c4:	e58400b8 	str	r0, [r4, #184]
  4431c8:	e1a00005 	mov	r0, r5
  4431cc:	eb03c920 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4431d0:	e1a00005 	mov	r0, r5
  4431d4:	e28410c0 	add	r1, r4, #192	; 0xc0
  4431d8:	eb03c91d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4431dc:	e28410c4 	add	r1, r4, #196	; 0xc4
  4431e0:	e1a00005 	mov	r0, r5
  4431e4:	eb03c91a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4431e8:	e1a00005 	mov	r0, r5
  4431ec:	eb03c87d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4431f0:	e58400c8 	str	r0, [r4, #200]
  4431f4:	e1a00005 	mov	r0, r5
  4431f8:	eb03c87a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4431fc:	e58400cc 	str	r0, [r4, #204]
  443200:	e1a00005 	mov	r0, r5
  443204:	eb03c877 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443208:	e58400d0 	str	r0, [r4, #208]
  44320c:	e1a00005 	mov	r0, r5
  443210:	eb03c874 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443214:	e58400d4 	str	r0, [r4, #212]
  443218:	e1a00005 	mov	r0, r5
  44321c:	eb03c871 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443220:	e28410dc 	add	r1, r4, #220	; 0xdc
  443224:	e58400d8 	str	r0, [r4, #216]
  443228:	e1a00005 	mov	r0, r5
  44322c:	eb03c908 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  443230:	e1a00005 	mov	r0, r5
  443234:	eb03c86b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443238:	e28410e4 	add	r1, r4, #228	; 0xe4
  44323c:	e58400e0 	str	r0, [r4, #224]
  443240:	e1a00005 	mov	r0, r5
  443244:	eb03c902 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  443248:	e1a00005 	mov	r0, r5
  44324c:	eb03c865 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443250:	e58400e8 	str	r0, [r4, #232]
  443254:	e1a00005 	mov	r0, r5
  443258:	eb03c862 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44325c:	e28410f0 	add	r1, r4, #240	; 0xf0
  443260:	e58400ec 	str	r0, [r4, #236]
  443264:	e1a00005 	mov	r0, r5
  443268:	eb03c8f9 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44326c:	e1a00005 	mov	r0, r5
  443270:	eb03c85c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443274:	e58400f4 	str	r0, [r4, #244]
  443278:	e1a00005 	mov	r0, r5
  44327c:	eb03c859 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443280:	e58400f8 	str	r0, [r4, #248]
  443284:	e1a00005 	mov	r0, r5
  443288:	eb03c856 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44328c:	e58400fc 	str	r0, [r4, #252]
  443290:	e1a00005 	mov	r0, r5
  443294:	eb03c853 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443298:	e5840100 	str	r0, [r4, #256]
  44329c:	e1a00005 	mov	r0, r5
  4432a0:	eb03c850 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4432a4:	e5840104 	str	r0, [r4, #260]
  4432a8:	e1a00005 	mov	r0, r5
  4432ac:	eb03c84d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4432b0:	e5840108 	str	r0, [r4, #264]
  4432b4:	e8bd8070 	pop	{r4, r5, r6, pc}
