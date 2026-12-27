/* _ZN14VendingMachine4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE
 * VendingMachine::Load(Structs::GameObject const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7680
 * Address: 0x00500770  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7680
 * Status: analysis listing
 */

00500770 <_ZN14VendingMachine4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>:
  500770:	e92d4070 	push	{r4, r5, r6, lr}
  500774:	e1a05001 	mov	r5, r1
  500778:	e1a04000 	mov	r4, r0
  50077c:	ebffd8b9 	bl	4f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>
  500780:	e5953064 	ldr	r3, [r5, #100]
  500784:	e3a02000 	mov	r2, #0	; 0x0
  500788:	e5843108 	str	r3, [r4, #264]
  50078c:	e595309c 	ldr	r3, [r5, #156]
  500790:	e584310c 	str	r3, [r4, #268]
  500794:	e5953098 	ldr	r3, [r5, #152]
  500798:	e5843110 	str	r3, [r4, #272]
  50079c:	e5953094 	ldr	r3, [r5, #148]
  5007a0:	e5843114 	str	r3, [r4, #276]
  5007a4:	e5843118 	str	r3, [r4, #280]
  5007a8:	e59530a0 	ldr	r3, [r5, #160]
  5007ac:	e5842120 	str	r2, [r4, #288]
  5007b0:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  5007b4:	e0030392 	mul	r3, r2, r3
  5007b8:	e584311c 	str	r3, [r4, #284]
  5007bc:	e8bd8070 	pop	{r4, r5, r6, pc}
