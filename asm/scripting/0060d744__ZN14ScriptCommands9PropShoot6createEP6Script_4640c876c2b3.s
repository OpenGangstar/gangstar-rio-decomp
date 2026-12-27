/* _ZN14ScriptCommands9PropShoot6createEP6Script
 * ScriptCommands::PropShoot::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13682
 * Address: 0x0060d744  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13682
 * Status: analysis listing
 */

0060d744 <_ZN14ScriptCommands9PropShoot6createEP6Script>:
  60d744:	e59f1058 	ldr	r1, [pc, #88]	; 60d7a4 <_ZN14ScriptCommands9PropShoot6createEP6Script+0x60>
  60d748:	e3012614 	movw	r2, #5652	; 0x1614
  60d74c:	e92d4070 	push	{r4, r5, r6, lr}
  60d750:	e08f1001 	add	r1, pc, r1
  60d754:	e1a05000 	mov	r5, r0
  60d758:	e3a03001 	mov	r3, #1	; 0x1
  60d75c:	e3a00014 	mov	r0, #20	; 0x14
  60d760:	e59f4040 	ldr	r4, [pc, #64]	; 60d7a8 <_ZN14ScriptCommands9PropShoot6createEP6Script+0x64>
  60d764:	ebf5fad0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d768:	e59f103c 	ldr	r1, [pc, #60]	; 60d7ac <_ZN14ScriptCommands9PropShoot6createEP6Script+0x68>
  60d76c:	e59f203c 	ldr	r2, [pc, #60]	; 60d7b0 <_ZN14ScriptCommands9PropShoot6createEP6Script+0x6c>
  60d770:	e08f4004 	add	r4, pc, r4
  60d774:	e3a0c000 	mov	ip, #0	; 0x0
  60d778:	e7941001 	ldr	r1, [r4, r1]
  60d77c:	e7942002 	ldr	r2, [r4, r2]
  60d780:	e281100c 	add	r1, r1, #12	; 0xc
  60d784:	e5805004 	str	r5, [r0, #4]
  60d788:	e5801010 	str	r1, [r0, #16]
  60d78c:	e2821040 	add	r1, r2, #64	; 0x40
  60d790:	e580c00c 	str	ip, [r0, #12]
  60d794:	e2822008 	add	r2, r2, #8	; 0x8
  60d798:	e5801008 	str	r1, [r0, #8]
  60d79c:	e5802000 	str	r2, [r0]
  60d7a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d7a4:	00745c94 	.word	0x00745c94
  60d7a8:	00877d34 	.word	0x00877d34
  60d7ac:	000041b8 	.word	0x000041b8
  60d7b0:	000033b4 	.word	0x000033b4
