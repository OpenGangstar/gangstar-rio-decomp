/* _ZN9Character15debugWeaponDrawEv
 * Character::debugWeaponDraw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34427
 * Address: 0x005908c4  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34427
 * Status: analysis listing
 */

005908c4 <_ZN9Character15debugWeaponDrawEv>:
  5908c4:	e92d4070 	push	{r4, r5, r6, lr}
  5908c8:	e590370c 	ldr	r3, [r0, #1804]
  5908cc:	e5902710 	ldr	r2, [r0, #1808]
  5908d0:	e1a04000 	mov	r4, r0
  5908d4:	e0632002 	rsb	r2, r3, r2
  5908d8:	e1a02142 	asr	r2, r2, #2
  5908dc:	e0821102 	add	r1, r2, r2, lsl #2
  5908e0:	e0811201 	add	r1, r1, r1, lsl #4
  5908e4:	e0811401 	add	r1, r1, r1, lsl #8
  5908e8:	e0811801 	add	r1, r1, r1, lsl #16
  5908ec:	e0822081 	add	r2, r2, r1, lsl #1
  5908f0:	e3520000 	cmp	r2, #0	; 0x0
  5908f4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5908f8:	e3a02000 	mov	r2, #0	; 0x0
  5908fc:	e1a05002 	mov	r5, r2
  590900:	e0820082 	add	r0, r2, r2, lsl #1
  590904:	e594c724 	ldr	ip, [r4, #1828]
  590908:	e5941718 	ldr	r1, [r4, #1816]
  59090c:	e2855001 	add	r5, r5, #1	; 0x1
  590910:	e1a00100 	lsl	r0, r0, #2
  590914:	e0811000 	add	r1, r1, r0
  590918:	e79c2102 	ldr	r2, [ip, r2, lsl #2]
  59091c:	e0830000 	add	r0, r3, r0
  590920:	ebf88ab7 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590924:	e594370c 	ldr	r3, [r4, #1804]
  590928:	e5941710 	ldr	r1, [r4, #1808]
  59092c:	e1a02005 	mov	r2, r5
  590930:	e0631001 	rsb	r1, r3, r1
  590934:	e1a01141 	asr	r1, r1, #2
  590938:	e0810101 	add	r0, r1, r1, lsl #2
  59093c:	e0800200 	add	r0, r0, r0, lsl #4
  590940:	e0800400 	add	r0, r0, r0, lsl #8
  590944:	e0800800 	add	r0, r0, r0, lsl #16
  590948:	e0811080 	add	r1, r1, r0, lsl #1
  59094c:	e1510005 	cmp	r1, r5
  590950:	8affffea 	bhi	590900 <_ZN9Character15debugWeaponDrawEv+0x3c>
  590954:	e8bd8070 	pop	{r4, r5, r6, pc}
