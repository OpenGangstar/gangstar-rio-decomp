/* _ZN9Character13addToDebuggerEv
 * Character::addToDebugger()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13593
 * Address: 0x0058ffd8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13593
 * Status: analysis listing
 */

0058ffd8 <_ZN9Character13addToDebuggerEv>:
  58ffd8:	e92d4070 	push	{r4, r5, r6, lr}
  58ffdc:	e5903ab4 	ldr	r3, [r0, #2740]
  58ffe0:	e1a04000 	mov	r4, r0
  58ffe4:	e3530000 	cmp	r3, #0	; 0x0
  58ffe8:	18bd8070 	popne	{r4, r5, r6, pc}
  58ffec:	e59f1030 	ldr	r1, [pc, #48]	; 590024 <_ZN9Character13addToDebuggerEv+0x4c>
  58fff0:	e3032719 	movw	r2, #14105	; 0x3719
  58fff4:	e3a03001 	mov	r3, #1	; 0x1
  58fff8:	e3a00e1e 	mov	r0, #480	; 0x1e0
  58fffc:	e08f1001 	add	r1, pc, r1
  590000:	ebf7f0a9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  590004:	e59f201c 	ldr	r2, [pc, #28]	; 590028 <_ZN9Character13addToDebuggerEv+0x50>
  590008:	e1a01004 	mov	r1, r4
  59000c:	e08f2002 	add	r2, pc, r2
  590010:	e1a03002 	mov	r3, r2
  590014:	e1a05000 	mov	r5, r0
  590018:	ebffe3bc 	bl	588f10 <_ZN12CharacterTabC1EP9CharacterPKcS3_>
  59001c:	e5845ab4 	str	r5, [r4, #2740]
  590020:	e8bd8070 	pop	{r4, r5, r6, pc}
  590024:	007be5f4 	.word	0x007be5f4
  590028:	007e44d8 	.word	0x007e44d8
