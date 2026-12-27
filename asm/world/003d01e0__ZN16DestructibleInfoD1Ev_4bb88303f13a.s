/* _ZN16DestructibleInfoD1Ev
 * DestructibleInfo::~DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12052
 * Address: 0x003d01e0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12052
 * Status: analysis listing
 */

003d01e0 <_ZN16DestructibleInfoD1Ev>:
  3d01e0:	e92d4070 	push	{r4, r5, r6, lr}
  3d01e4:	e1a04000 	mov	r4, r0
  3d01e8:	eb000038 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d01ec:	e3740028 	cmn	r4, #40	; 0x28
  3d01f0:	0a00002e 	beq	3d02b0 <_ZN16DestructibleInfoD1Ev+0xd0>
  3d01f4:	e2845d05 	add	r5, r4, #320	; 0x140
  3d01f8:	e595001c 	ldr	r0, [r5, #28]
  3d01fc:	e3500000 	cmp	r0, #0	; 0x0
  3d0200:	0a000001 	beq	3d020c <_ZN16DestructibleInfoD1Ev+0x2c>
  3d0204:	e3a01000 	mov	r1, #0	; 0x0
  3d0208:	ebfef05c 	bl	38c380 <_Z10CustomFreePvi>
  3d020c:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0210:	e595001c 	ldr	r0, [r5, #28]
  3d0214:	e3500000 	cmp	r0, #0	; 0x0
  3d0218:	0a000001 	beq	3d0224 <_ZN16DestructibleInfoD1Ev+0x44>
  3d021c:	e3a01000 	mov	r1, #0	; 0x0
  3d0220:	ebfef056 	bl	38c380 <_Z10CustomFreePvi>
  3d0224:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0228:	e595001c 	ldr	r0, [r5, #28]
  3d022c:	e3500000 	cmp	r0, #0	; 0x0
  3d0230:	0a000001 	beq	3d023c <_ZN16DestructibleInfoD1Ev+0x5c>
  3d0234:	e3a01000 	mov	r1, #0	; 0x0
  3d0238:	ebfef050 	bl	38c380 <_Z10CustomFreePvi>
  3d023c:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0240:	e595001c 	ldr	r0, [r5, #28]
  3d0244:	e3500000 	cmp	r0, #0	; 0x0
  3d0248:	0a000001 	beq	3d0254 <_ZN16DestructibleInfoD1Ev+0x74>
  3d024c:	e3a01000 	mov	r1, #0	; 0x0
  3d0250:	ebfef04a 	bl	38c380 <_Z10CustomFreePvi>
  3d0254:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0258:	e595001c 	ldr	r0, [r5, #28]
  3d025c:	e3500000 	cmp	r0, #0	; 0x0
  3d0260:	0a000001 	beq	3d026c <_ZN16DestructibleInfoD1Ev+0x8c>
  3d0264:	e3a01000 	mov	r1, #0	; 0x0
  3d0268:	ebfef044 	bl	38c380 <_Z10CustomFreePvi>
  3d026c:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0270:	e595001c 	ldr	r0, [r5, #28]
  3d0274:	e3500000 	cmp	r0, #0	; 0x0
  3d0278:	0a000001 	beq	3d0284 <_ZN16DestructibleInfoD1Ev+0xa4>
  3d027c:	e3a01000 	mov	r1, #0	; 0x0
  3d0280:	ebfef03e 	bl	38c380 <_Z10CustomFreePvi>
  3d0284:	e2455028 	sub	r5, r5, #40	; 0x28
  3d0288:	e595001c 	ldr	r0, [r5, #28]
  3d028c:	e3500000 	cmp	r0, #0	; 0x0
  3d0290:	0a000001 	beq	3d029c <_ZN16DestructibleInfoD1Ev+0xbc>
  3d0294:	e3a01000 	mov	r1, #0	; 0x0
  3d0298:	ebfef038 	bl	38c380 <_Z10CustomFreePvi>
  3d029c:	e515000c 	ldr	r0, [r5, #-12]
  3d02a0:	e3500000 	cmp	r0, #0	; 0x0
  3d02a4:	0a000001 	beq	3d02b0 <_ZN16DestructibleInfoD1Ev+0xd0>
  3d02a8:	e3a01000 	mov	r1, #0	; 0x0
  3d02ac:	ebfef033 	bl	38c380 <_Z10CustomFreePvi>
  3d02b0:	e1a00004 	mov	r0, r4
  3d02b4:	e8bd8070 	pop	{r4, r5, r6, pc}
