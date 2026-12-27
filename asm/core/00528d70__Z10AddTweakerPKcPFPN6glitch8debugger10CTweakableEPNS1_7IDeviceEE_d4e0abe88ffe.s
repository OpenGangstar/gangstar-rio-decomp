/* _Z10AddTweakerPKcPFPN6glitch8debugger10CTweakableEPNS1_7IDeviceEE
 * AddTweaker(char const*, glitch::debugger::CTweakable* (*)(glitch::IDevice*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15444
 * Address: 0x00528d70  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:AddTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15444
 * Status: analysis listing
 */

00528d70 <_Z10AddTweakerPKcPFPN6glitch8debugger10CTweakableEPNS1_7IDeviceEE>:
  528d70:	e59f3040 	ldr	r3, [pc, #64]	; 528db8 <_Z10AddTweakerPKcPFPN6glitch8debugger10CTweakableEPNS1_7IDeviceEE+0x48>
  528d74:	e3a02000 	mov	r2, #0	; 0x0
  528d78:	e92d0030 	push	{r4, r5}
  528d7c:	e79f4003 	ldr	r4, [pc, r3]
  528d80:	e59f3034 	ldr	r3, [pc, #52]	; 528dbc <_Z10AddTweakerPKcPFPN6glitch8debugger10CTweakableEPNS1_7IDeviceEE+0x4c>
  528d84:	e79fc003 	ldr	ip, [pc, r3]
  528d88:	e5943000 	ldr	r3, [r4]
  528d8c:	e2835001 	add	r5, r3, #1	; 0x1
  528d90:	e5845000 	str	r5, [r4]
  528d94:	e0834103 	add	r4, r3, r3, lsl #2
  528d98:	e08c3104 	add	r3, ip, r4, lsl #2
  528d9c:	e78c0104 	str	r0, [ip, r4, lsl #2]
  528da0:	e5832010 	str	r2, [r3, #16]
  528da4:	e5831008 	str	r1, [r3, #8]
  528da8:	e5832004 	str	r2, [r3, #4]
  528dac:	e583200c 	str	r2, [r3, #12]
  528db0:	e8bd0030 	pop	{r4, r5}
  528db4:	e12fff1e 	bx	lr
  528db8:	009607f0 	.word	0x009607f0
  528dbc:	0095ecb4 	.word	0x0095ecb4
