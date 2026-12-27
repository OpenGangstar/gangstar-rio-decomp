/* _ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb
 * GS3DStuff::loadCityGameObjects(WorldDescriptor const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2335
 * Address: 0x003b40c0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 2335
 * Status: analysis listing
 */

003b40c0 <_ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb>:
  3b40c0:	e5903004 	ldr	r3, [r0, #4]
  3b40c4:	e1a02001 	mov	r2, r1
  3b40c8:	e513300c 	ldr	r3, [r3, #-12]
  3b40cc:	e3530000 	cmp	r3, #0	; 0x0
  3b40d0:	012fff1e 	bxeq	lr
  3b40d4:	e59f3008 	ldr	r3, [pc, #8]	; 3b40e4 <_ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb+0x24>
  3b40d8:	e1a01000 	mov	r1, r0
  3b40dc:	e79f0003 	ldr	r0, [pc, r3]
  3b40e0:	ea00ef2e 	b	3efda0 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb>
  3b40e4:	00ad397c 	.word	0x00ad397c
