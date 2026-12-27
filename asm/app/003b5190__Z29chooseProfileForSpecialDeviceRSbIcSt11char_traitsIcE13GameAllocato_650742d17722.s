/* _Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * chooseProfileForSpecialDevice(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1659
 * Address: 0x003b5190  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:chooseProfileForSpecialDevice
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1659
 * Status: analysis listing
 */

003b5190 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3b5190:	e59f3080 	ldr	r3, [pc, #128]	; 3b5218 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x88>
  3b5194:	e59f2080 	ldr	r2, [pc, #128]	; 3b521c <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  3b5198:	e08f3003 	add	r3, pc, r3
  3b519c:	e7932002 	ldr	r2, [r3, r2]
  3b51a0:	e5d22000 	ldrb	r2, [r2]
  3b51a4:	e3520000 	cmp	r2, #0	; 0x0
  3b51a8:	1a000011 	bne	3b51f4 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x64>
  3b51ac:	e59f206c 	ldr	r2, [pc, #108]	; 3b5220 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  3b51b0:	e7932002 	ldr	r2, [r3, r2]
  3b51b4:	e5d22000 	ldrb	r2, [r2]
  3b51b8:	e3520000 	cmp	r2, #0	; 0x0
  3b51bc:	1a000012 	bne	3b520c <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c>
  3b51c0:	e59f205c 	ldr	r2, [pc, #92]	; 3b5224 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x94>
  3b51c4:	e7932002 	ldr	r2, [r3, r2]
  3b51c8:	e5d22000 	ldrb	r2, [r2]
  3b51cc:	e3520000 	cmp	r2, #0	; 0x0
  3b51d0:	1a00000a 	bne	3b5200 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x70>
  3b51d4:	e59f204c 	ldr	r2, [pc, #76]	; 3b5228 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x98>
  3b51d8:	e7933002 	ldr	r3, [r3, r2]
  3b51dc:	e5d33000 	ldrb	r3, [r3]
  3b51e0:	e3530000 	cmp	r3, #0	; 0x0
  3b51e4:	012fff1e 	bxeq	lr
  3b51e8:	e59f103c 	ldr	r1, [pc, #60]	; 3b522c <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9c>
  3b51ec:	e08f1001 	add	r1, pc, r1
  3b51f0:	ea0103a0 	b	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b51f4:	e59f1034 	ldr	r1, [pc, #52]	; 3b5230 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa0>
  3b51f8:	e08f1001 	add	r1, pc, r1
  3b51fc:	ea01039d 	b	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b5200:	e59f102c 	ldr	r1, [pc, #44]	; 3b5234 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa4>
  3b5204:	e08f1001 	add	r1, pc, r1
  3b5208:	ea01039a 	b	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b520c:	e59f1024 	ldr	r1, [pc, #36]	; 3b5238 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa8>
  3b5210:	e08f1001 	add	r1, pc, r1
  3b5214:	ea010397 	b	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b5218:	00ad030c 	.word	0x00ad030c
  3b521c:	00001c9c 	.word	0x00001c9c
  3b5220:	0000213c 	.word	0x0000213c
  3b5224:	00003bfc 	.word	0x00003bfc
  3b5228:	000013f8 	.word	0x000013f8
  3b522c:	00977f4c 	.word	0x00977f4c
  3b5230:	00977f34 	.word	0x00977f34
  3b5234:	00977f34 	.word	0x00977f34
  3b5238:	00977f28 	.word	0x00977f28
