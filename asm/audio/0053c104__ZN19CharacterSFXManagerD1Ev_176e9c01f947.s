/* _ZN19CharacterSFXManagerD1Ev
 * CharacterSFXManager::~CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7267
 * Address: 0x0053c104  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 7267
 * Status: analysis listing
 */

0053c104 <_ZN19CharacterSFXManagerD1Ev>:
  53c104:	e92d4070 	push	{r4, r5, r6, lr}
  53c108:	e5902000 	ldr	r2, [r0]
  53c10c:	e24dd008 	sub	sp, sp, #8	; 0x8
  53c110:	e1a04000 	mov	r4, r0
  53c114:	e3520000 	cmp	r2, #0	; 0x0
  53c118:	d5903004 	ldrle	r3, [r0, #4]
  53c11c:	da00000b 	ble	53c150 <_ZN19CharacterSFXManagerD1Ev+0x4c>
  53c120:	e5903004 	ldr	r3, [r0, #4]
  53c124:	e3a05000 	mov	r5, #0	; 0x0
  53c128:	e7936105 	ldr	r6, [r3, r5, lsl #2]
  53c12c:	e2855001 	add	r5, r5, #1	; 0x1
  53c130:	e2560000 	subs	r0, r6, #0	; 0x0
  53c134:	0a000003 	beq	53c148 <_ZN19CharacterSFXManagerD1Ev+0x44>
  53c138:	ebfffdff 	bl	53b93c <_ZN7Structs16CharacterSoundFXD1Ev>
  53c13c:	e1a00006 	mov	r0, r6
  53c140:	ebf94147 	bl	38c664 <_ZdlPv>
  53c144:	e894000c 	ldm	r4, {r2, r3}
  53c148:	e1550002 	cmp	r5, r2
  53c14c:	bafffff5 	blt	53c128 <_ZN19CharacterSFXManagerD1Ev+0x24>
  53c150:	e3530000 	cmp	r3, #0	; 0x0
  53c154:	0a000001 	beq	53c160 <_ZN19CharacterSFXManagerD1Ev+0x5c>
  53c158:	e1a00003 	mov	r0, r3
  53c15c:	ebf94142 	bl	38c66c <_ZdaPv>
  53c160:	e5945008 	ldr	r5, [r4, #8]
  53c164:	e3a03000 	mov	r3, #0	; 0x0
  53c168:	e5843004 	str	r3, [r4, #4]
  53c16c:	e1550003 	cmp	r5, r3
  53c170:	0a000009 	beq	53c19c <_ZN19CharacterSFXManagerD1Ev+0x98>
  53c174:	e5950004 	ldr	r0, [r5, #4]
  53c178:	e1a0100d 	mov	r1, sp
  53c17c:	e240000c 	sub	r0, r0, #12	; 0xc
  53c180:	ebfb23b6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53c184:	e5950000 	ldr	r0, [r5]
  53c188:	e28d1004 	add	r1, sp, #4	; 0x4
  53c18c:	e240000c 	sub	r0, r0, #12	; 0xc
  53c190:	ebfb23b2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53c194:	e1a00005 	mov	r0, r5
  53c198:	ebf94131 	bl	38c664 <_ZdlPv>
  53c19c:	e1a00004 	mov	r0, r4
  53c1a0:	e28dd008 	add	sp, sp, #8	; 0x8
  53c1a4:	e8bd8070 	pop	{r4, r5, r6, pc}
