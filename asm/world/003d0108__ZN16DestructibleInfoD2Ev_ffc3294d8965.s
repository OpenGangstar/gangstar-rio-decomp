/* _ZN16DestructibleInfoD2Ev
 * DestructibleInfo::~DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18474
 * Address: 0x003d0108  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18474
 * Status: analysis listing
 */

003d0108 <_ZN16DestructibleInfoD2Ev>:
  3d0108:	e92d4070 	push	{r4, r5, r6, lr}
  3d010c:	e1a04000 	mov	r4, r0
  3d0110:	eb00006e 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d0114:	e3740028 	cmn	r4, #40	; 0x28
  3d0118:	0a00002e 	beq	3d01d8 <_ZN16DestructibleInfoD2Ev+0xd0>
  3d011c:	e2845d05 	add	r5, r4, #320	; 0x140
  3d0120:	e595001c 	ldr	r0, [r5, #28]
  3d0124:	e3500000 	cmp	r0, #0	; 0x0
  3d0128:	0a000001 	beq	3d0134 <_ZN16DestructibleInfoD2Ev+0x2c>
  3d012c:	e3a01000 	mov	r1, #0	; 0x0
  3d0130:	ebfef092 	bl	38c380 <_Z10CustomFreePvi>
  3d0134:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0138:	e595001c 	ldr	r0, [r5, #28]
  3d013c:	e3500000 	cmp	r0, #0	; 0x0
  3d0140:	0a000001 	beq	3d014c <_ZN16DestructibleInfoD2Ev+0x44>
  3d0144:	e3a01000 	mov	r1, #0	; 0x0
  3d0148:	ebfef08c 	bl	38c380 <_Z10CustomFreePvi>
  3d014c:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0150:	e595001c 	ldr	r0, [r5, #28]
  3d0154:	e3500000 	cmp	r0, #0	; 0x0
  3d0158:	0a000001 	beq	3d0164 <_ZN16DestructibleInfoD2Ev+0x5c>
  3d015c:	e3a01000 	mov	r1, #0	; 0x0
  3d0160:	ebfef086 	bl	38c380 <_Z10CustomFreePvi>
  3d0164:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0168:	e595001c 	ldr	r0, [r5, #28]
  3d016c:	e3500000 	cmp	r0, #0	; 0x0
  3d0170:	0a000001 	beq	3d017c <_ZN16DestructibleInfoD2Ev+0x74>
  3d0174:	e3a01000 	mov	r1, #0	; 0x0
  3d0178:	ebfef080 	bl	38c380 <_Z10CustomFreePvi>
  3d017c:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0180:	e595001c 	ldr	r0, [r5, #28]
  3d0184:	e3500000 	cmp	r0, #0	; 0x0
  3d0188:	0a000001 	beq	3d0194 <_ZN16DestructibleInfoD2Ev+0x8c>
  3d018c:	e3a01000 	mov	r1, #0	; 0x0
  3d0190:	ebfef07a 	bl	38c380 <_Z10CustomFreePvi>
  3d0194:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0198:	e595001c 	ldr	r0, [r5, #28]
  3d019c:	e3500000 	cmp	r0, #0	; 0x0
  3d01a0:	0a000001 	beq	3d01ac <_ZN16DestructibleInfoD2Ev+0xa4>
  3d01a4:	e3a01000 	mov	r1, #0	; 0x0
  3d01a8:	ebfef074 	bl	38c380 <_Z10CustomFreePvi>
  3d01ac:	e2455028 	sub	r5, r5, #40	; 0x28
  3d01b0:	e595001c 	ldr	r0, [r5, #28]
  3d01b4:	e3500000 	cmp	r0, #0	; 0x0
  3d01b8:	0a000001 	beq	3d01c4 <_ZN16DestructibleInfoD2Ev+0xbc>
  3d01bc:	e3a01000 	mov	r1, #0	; 0x0
  3d01c0:	ebfef06e 	bl	38c380 <_Z10CustomFreePvi>
  3d01c4:	e515000c 	ldr	r0, [r5, #-12]
  3d01c8:	e3500000 	cmp	r0, #0	; 0x0
  3d01cc:	0a000001 	beq	3d01d8 <_ZN16DestructibleInfoD2Ev+0xd0>
  3d01d0:	e3a01000 	mov	r1, #0	; 0x0
  3d01d4:	ebfef069 	bl	38c380 <_Z10CustomFreePvi>
  3d01d8:	e1a00004 	mov	r0, r4
  3d01dc:	e8bd8070 	pop	{r4, r5, r6, pc}
