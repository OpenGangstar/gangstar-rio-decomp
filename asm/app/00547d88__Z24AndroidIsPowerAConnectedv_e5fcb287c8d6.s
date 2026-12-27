/* _Z24AndroidIsPowerAConnectedv
 * AndroidIsPowerAConnected()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29737
 * Address: 0x00547d88  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidIsPowerAConnected
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29737
 * Status: analysis listing
 */

00547d88 <_Z24AndroidIsPowerAConnectedv>:
  547d88:	e59f309c 	ldr	r3, [pc, #156]	; 547e2c <_Z24AndroidIsPowerAConnectedv+0xa4>
  547d8c:	e3a02000 	mov	r2, #0	; 0x0
  547d90:	e92d4010 	push	{r4, lr}
  547d94:	e79f3003 	ldr	r3, [pc, r3]
  547d98:	e24dd008 	sub	sp, sp, #8	; 0x8
  547d9c:	e5933000 	ldr	r3, [r3]
  547da0:	e28d1004 	add	r1, sp, #4	; 0x4
  547da4:	e1a00003 	mov	r0, r3
  547da8:	e5933000 	ldr	r3, [r3]
  547dac:	e1a0e00f 	mov	lr, pc
  547db0:	e593f010 	ldr	pc, [r3, #16]
  547db4:	e59d3004 	ldr	r3, [sp, #4]
  547db8:	e59f1070 	ldr	r1, [pc, #112]	; 547e30 <_Z24AndroidIsPowerAConnectedv+0xa8>
  547dbc:	e1a00003 	mov	r0, r3
  547dc0:	e08f1001 	add	r1, pc, r1
  547dc4:	e5933000 	ldr	r3, [r3]
  547dc8:	e1a0e00f 	mov	lr, pc
  547dcc:	e593f018 	ldr	pc, [r3, #24]
  547dd0:	e59d3004 	ldr	r3, [sp, #4]
  547dd4:	e1a01000 	mov	r1, r0
  547dd8:	e1a00003 	mov	r0, r3
  547ddc:	e5933000 	ldr	r3, [r3]
  547de0:	e1a0e00f 	mov	lr, pc
  547de4:	e593f064 	ldr	pc, [r3, #100]
  547de8:	e59d3004 	ldr	r3, [sp, #4]
  547dec:	e59f2040 	ldr	r2, [pc, #64]	; 547e34 <_Z24AndroidIsPowerAConnectedv+0xac>
  547df0:	e593c000 	ldr	ip, [r3]
  547df4:	e08f2002 	add	r2, pc, r2
  547df8:	e1a04000 	mov	r4, r0
  547dfc:	e1a01000 	mov	r1, r0
  547e00:	e1a00003 	mov	r0, r3
  547e04:	e59f302c 	ldr	r3, [pc, #44]	; 547e38 <_Z24AndroidIsPowerAConnectedv+0xb0>
  547e08:	e08f3003 	add	r3, pc, r3
  547e0c:	e1a0e00f 	mov	lr, pc
  547e10:	e59cf1c4 	ldr	pc, [ip, #452]
  547e14:	e1a01004 	mov	r1, r4
  547e18:	e1a02000 	mov	r2, r0
  547e1c:	e59d0004 	ldr	r0, [sp, #4]
  547e20:	ebf8a666 	bl	3717c0 <_ZN7_JNIEnv19CallStaticIntMethodEP7_jclassP10_jmethodIDz>
  547e24:	e28dd008 	add	sp, sp, #8	; 0x8
  547e28:	e8bd8010 	pop	{r4, pc}
  547e2c:	0093f40c 	.word	0x0093f40c
  547e30:	007fef30 	.word	0x007fef30
  547e34:	007ff0ec 	.word	0x007ff0ec
  547e38:	00747cd0 	.word	0x00747cd0
