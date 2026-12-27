/* _ZN12EventManager5raiseERK6IEvent
 * EventManager::raise(IEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14089
 * Address: 0x005c8eb8  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14089
 * Status: analysis listing
 */

005c8eb8 <_ZN12EventManager5raiseERK6IEvent>:
  5c8eb8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5c8ebc:	e1a05000 	mov	r5, r0
  5c8ec0:	e1a06001 	mov	r6, r1
  5c8ec4:	eb000035 	bl	5c8fa0 <_ZN12EventManager7refreshEv>
  5c8ec8:	e595302c 	ldr	r3, [r5, #44]
  5c8ecc:	e1a00006 	mov	r0, r6
  5c8ed0:	e2833001 	add	r3, r3, #1	; 0x1
  5c8ed4:	e585302c 	str	r3, [r5, #44]
  5c8ed8:	e5963000 	ldr	r3, [r6]
  5c8edc:	e1a0e00f 	mov	lr, pc
  5c8ee0:	e593f008 	ldr	pc, [r3, #8]
  5c8ee4:	e2851008 	add	r1, r5, #8	; 0x8
  5c8ee8:	e595300c 	ldr	r3, [r5, #12]
  5c8eec:	e1a07001 	mov	r7, r1
  5c8ef0:	ea000004 	b	5c8f08 <_ZN12EventManager5raiseERK6IEvent+0x50>
  5c8ef4:	e5932010 	ldr	r2, [r3, #16]
  5c8ef8:	e1500002 	cmp	r0, r2
  5c8efc:	d1a07003 	movle	r7, r3
  5c8f00:	c593300c 	ldrgt	r3, [r3, #12]
  5c8f04:	d5933008 	ldrle	r3, [r3, #8]
  5c8f08:	e3530000 	cmp	r3, #0	; 0x0
  5c8f0c:	1afffff8 	bne	5c8ef4 <_ZN12EventManager5raiseERK6IEvent+0x3c>
  5c8f10:	e1510007 	cmp	r1, r7
  5c8f14:	0a000014 	beq	5c8f6c <_ZN12EventManager5raiseERK6IEvent+0xb4>
  5c8f18:	e5973010 	ldr	r3, [r7, #16]
  5c8f1c:	e1500003 	cmp	r0, r3
  5c8f20:	ba000011 	blt	5c8f6c <_ZN12EventManager5raiseERK6IEvent+0xb4>
  5c8f24:	e1510007 	cmp	r1, r7
  5c8f28:	15b74014 	ldrne	r4, [r7, #20]!
  5c8f2c:	1a000006 	bne	5c8f4c <_ZN12EventManager5raiseERK6IEvent+0x94>
  5c8f30:	ea000009 	b	5c8f5c <_ZN12EventManager5raiseERK6IEvent+0xa4>
  5c8f34:	e5943008 	ldr	r3, [r4, #8]
  5c8f38:	e1a00003 	mov	r0, r3
  5c8f3c:	e5933000 	ldr	r3, [r3]
  5c8f40:	e1a0e00f 	mov	lr, pc
  5c8f44:	e593f008 	ldr	pc, [r3, #8]
  5c8f48:	e5944000 	ldr	r4, [r4]
  5c8f4c:	e1570004 	cmp	r7, r4
  5c8f50:	e1a01006 	mov	r1, r6
  5c8f54:	e1a02005 	mov	r2, r5
  5c8f58:	1afffff5 	bne	5c8f34 <_ZN12EventManager5raiseERK6IEvent+0x7c>
  5c8f5c:	e595302c 	ldr	r3, [r5, #44]
  5c8f60:	e2433001 	sub	r3, r3, #1	; 0x1
  5c8f64:	e585302c 	str	r3, [r5, #44]
  5c8f68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5c8f6c:	e1a07001 	mov	r7, r1
  5c8f70:	eaffffeb 	b	5c8f24 <_ZN12EventManager5raiseERK6IEvent+0x6c>
