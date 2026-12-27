/* _ZN11PostEffects20GetActiveEffectParamEv
 * PostEffects::GetActiveEffectParam()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6761
 * Address: 0x0050c740  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 6761
 * Status: analysis listing
 */

0050c740 <_ZN11PostEffects20GetActiveEffectParamEv>:
  50c740:	e590300c 	ldr	r3, [r0, #12]
  50c744:	e3730001 	cmn	r3, #1	; 0x1
  50c748:	12833004 	addne	r3, r3, #4	; 0x4
  50c74c:	03a00000 	moveq	r0, #0	; 0x0
  50c750:	17900103 	ldrne	r0, [r0, r3, lsl #2]
  50c754:	e12fff1e 	bx	lr
