---
title: Validation dilemma in autonomous materials discovery
---

Every discovery loop needs a way to check its guesses. In materials science, both ways we have are expensive.

{% newthought %}Simulations are costly.{% endnewthought %} We can approximate them, or learn them with deep learning models, but even a perfect prediction is incomplete: it says nothing about how to make the material. A structure without a clear synthesis path is a hypothesis, not a discovery.

Lab experiments are worse. They cost time and material, and autonomous labs that would take over this work need a huge upfront investment and months or years to build. Even then they cannot be fully automated; there seems to be a brick wall at around 80%. For bulk metallic materials the wall is harder still.

Meanwhile, frontier materials research is largely stuck in active-learning loops: a weakly generalizing surrogate model, trained on clusters of existing research, proposes the next experiment close to what it has already seen. But those clusters are, almost by definition, the uninteresting part of the space. The loop refines what we know; it rarely leads to new understanding.

So the question becomes how far we can get *before* we touch the lab. I think the answer is open-ended exploration, seeded with the current research corpus: curious agents{% citenote schmidhuber2010formal %} exploring the vast space between known results and at their edge. Frontier foundation models (LLMs) can read all of the existing literature, a partial and noisy observation of the materials world, and we should use them to get as far in discovery as possible without real-world experimentation.
