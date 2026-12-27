/* _ZN19CharacterSFXManagerD2Ev
 * CharacterSFXManager::~CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15082
 * Address: 0x0053c060  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 15082
 * Status: analysis listing
 */

0053c060 <_ZN19CharacterSFXManagerD2Ev>:
  53c060:	e92d4070 	push	{r4, r5, r6, lr}
  53c064:	e5902000 	ldr	r2, [r0]
  53c068:	e24dd008 	sub	sp, sp, #8	; 0x8
  53c06c:	e1a04000 	mov	r4, r0
  53c070:	e3520000 	cmp	r2, #0	; 0x0
  53c074:	d5903004 	ldrle	r3, [r0, #4]
  53c078:	da00000b 	ble	53c0ac <_ZN19CharacterSFXManagerD2Ev+0x4c>
  53c07c:	e5903004 	ldr	r3, [r0, #4]
  53c080:	e3a05000 	mov	r5, #0	; 0x0
  53c084:	e7936105 	ldr	r6, [r3, r5, lsl #2]
  53c088:	e2855001 	add	r5, r5, #1	; 0x1
  53c08c:	e2560000 	subs	r0, r6, #0	; 0x0
  53c090:	0a000003 	beq	53c0a4 <_ZN19CharacterSFXManagerD2Ev+0x44>
  53c094:	ebfffe28 	bl	53b93c <_ZN7Structs16CharacterSoundFXD1Ev>
  53c098:	e1a00006 	mov	r0, r6
  53c09c:	ebf94170 	bl	38c664 <_ZdlPv>
  53c0a0:	e894000c 	ldm	r4, {r2, r3}
  53c0a4:	e1550002 	cmp	r5, r2
  53c0a8:	bafffff5 	blt	53c084 <_ZN19CharacterSFXManagerD2Ev+0x24>
  53c0ac:	e3530000 	cmp	r3, #0	; 0x0
  53c0b0:	0a000001 	beq	53c0bc <_ZN19CharacterSFXManagerD2Ev+0x5c>
  53c0b4:	e1a00003 	mov	r0, r3
  53c0b8:	ebf9416b 	bl	38c66c <_ZdaPv>
  53c0bc:	e5945008 	ldr	r5, [r4, #8]
  53c0c0:	e3a03000 	mov	r3, #0	; 0x0
  53c0c4:	e5843004 	str	r3, [r4, #4]
  53c0c8:	e1550003 	cmp	r5, r3
  53c0cc:	0a000009 	beq	53c0f8 <_ZN19CharacterSFXManagerD2Ev+0x98>
  53c0d0:	e5950004 	ldr	r0, [r5, #4]
  53c0d4:	e1a0100d 	mov	r1, sp
  53c0d8:	e240000c 	sub	r0, r0, #12	; 0xc
  53c0dc:	ebfb23df 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53c0e0:	e5950000 	ldr	r0, [r5]
  53c0e4:	e28d1004 	add	r1, sp, #4	; 0x4
  53c0e8:	e240000c 	sub	r0, r0, #12	; 0xc
  53c0ec:	ebfb23db 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53c0f0:	e1a00005 	mov	r0, r5
  53c0f4:	ebf9415a 	bl	38c664 <_ZdlPv>
  53c0f8:	e1a00004 	mov	r0, r4
  53c0fc:	e28dd008 	add	sp, sp, #8	; 0x8
  53c100:	e8bd8070 	pop	{r4, r5, r6, pc}
