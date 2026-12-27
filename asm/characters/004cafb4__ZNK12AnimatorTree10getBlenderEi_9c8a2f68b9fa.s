/* _ZNK12AnimatorTree10getBlenderEi
 * AnimatorTree::getBlender(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6473
 * Address: 0x004cafb4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 6473
 * Status: analysis listing
 */

004cafb4 <_ZNK12AnimatorTree10getBlenderEi>:
  4cafb4:	e2411001 	sub	r1, r1, #1	; 0x1
  4cafb8:	e3510003 	cmp	r1, #3	; 0x3
  4cafbc:	908ff101 	addls	pc, pc, r1, lsl #2
  4cafc0:	ea00000f 	b	4cb004 <_ZNK12AnimatorTree10getBlenderEi+0x50>
  4cafc4:	ea00000b 	b	4caff8 <_ZNK12AnimatorTree10getBlenderEi+0x44>
  4cafc8:	ea000007 	b	4cafec <_ZNK12AnimatorTree10getBlenderEi+0x38>
  4cafcc:	ea000003 	b	4cafe0 <_ZNK12AnimatorTree10getBlenderEi+0x2c>
  4cafd0:	eaffffff 	b	4cafd4 <_ZNK12AnimatorTree10getBlenderEi+0x20>
  4cafd4:	e5903004 	ldr	r3, [r0, #4]
  4cafd8:	e5930004 	ldr	r0, [r3, #4]
  4cafdc:	e12fff1e 	bx	lr
  4cafe0:	e5903004 	ldr	r3, [r0, #4]
  4cafe4:	e5930014 	ldr	r0, [r3, #20]
  4cafe8:	e12fff1e 	bx	lr
  4cafec:	e5903004 	ldr	r3, [r0, #4]
  4caff0:	e5930034 	ldr	r0, [r3, #52]
  4caff4:	e12fff1e 	bx	lr
  4caff8:	e5903004 	ldr	r3, [r0, #4]
  4caffc:	e593002c 	ldr	r0, [r3, #44]
  4cb000:	e12fff1e 	bx	lr
  4cb004:	e3a00000 	mov	r0, #0	; 0x0
  4cb008:	e12fff1e 	bx	lr
