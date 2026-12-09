#import "/lib.typ": *
#import cosmos.simple: *
#show: show-theorion
#set heading(numbering: "1.1")
= Chapter
#lemma(number: (0, 0, 4))[Title][Explicitly numbered lemma.] <lem:abc>
See @lem:abc.
#context {
  let el = query(<lem:abc>).first()
  assert.eq(el.func(), figure)
}
#context assert.eq((lemma-counter.get)(), (1, 4))
#lemma[Next lemma.] <lem:next>
See @lem:next.
#context assert.eq((lemma-counter.get)(), (1, 5))
