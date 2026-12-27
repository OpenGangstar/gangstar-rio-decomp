/* _ZN10GameObject9addHealthEib
 * GameObject::addHealth(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24101
 * Address: 0x004f79ac  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 24101
 * Status: analysis listing
 */

004f79ac <_ZN10GameObject9addHealthEib>:
  4f79ac:	e590c0b8 	ldr	ip, [r0, #184]
  4f79b0:	e59030c0 	ldr	r3, [r0, #192]
  4f79b4:	e081100c 	add	r1, r1, ip
  4f79b8:	e58010b8 	str	r1, [r0, #184]
  4f79bc:	e1510003 	cmp	r1, r3
  4f79c0:	d12fff1e 	bxle	lr
  4f79c4:	e3520000 	cmp	r2, #0	; 0x0
  4f79c8:	158010c0 	strne	r1, [r0, #192]
  4f79cc:	058030b8 	streq	r3, [r0, #184]
  4f79d0:	e12fff1e 	bx	lr
