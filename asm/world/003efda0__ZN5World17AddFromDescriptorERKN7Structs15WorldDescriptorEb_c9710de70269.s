/* _ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb
 * World::AddFromDescriptor(Structs::WorldDescriptor const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28217
 * Address: 0x003efda0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 28217
 * Status: analysis listing
 */

003efda0 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb>:
  3efda0:	e590c010 	ldr	ip, [r0, #16]
  3efda4:	e5913000 	ldr	r3, [r1]
  3efda8:	e18c3003 	orr	r3, ip, r3
  3efdac:	e5803010 	str	r3, [r0, #16]
  3efdb0:	e5913004 	ldr	r3, [r1, #4]
  3efdb4:	e513000c 	ldr	r0, [r3, #-12]
  3efdb8:	e3500000 	cmp	r0, #0	; 0x0
  3efdbc:	012fff1e 	bxeq	lr
  3efdc0:	e3520000 	cmp	r2, #0	; 0x0
  3efdc4:	0a000003 	beq	3efdd8 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb+0x38>
  3efdc8:	e1a01003 	mov	r1, r3
  3efdcc:	e59f3014 	ldr	r3, [pc, #20]	; 3efde8 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb+0x48>
  3efdd0:	e79f0003 	ldr	r0, [pc, r3]
  3efdd4:	ea07ab95 	b	5dac30 <_ZN17GameObjectManager15LoadSpawnPointsEPKc>
  3efdd8:	e59f300c 	ldr	r3, [pc, #12]	; 3efdec <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb+0x4c>
  3efddc:	e2811004 	add	r1, r1, #4	; 0x4
  3efde0:	e79f0003 	ldr	r0, [pc, r3]
  3efde4:	ea07ab1f 	b	5daa68 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3efde8:	00a98cd4 	.word	0x00a98cd4
  3efdec:	00a98cc4 	.word	0x00a98cc4
