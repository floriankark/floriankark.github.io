---
title: Validation dilemma in autonomous materials discovery
---

Every discovery loop needs a way to check its guesses. In materials science, both ways we have are expensive.

{% newthought %}Simulations are costly.{% endnewthought %} We can approximate them, or learn them with deep learning models, but even a perfect prediction is incomplete: it says nothing about how to make the material. A structure without a clear synthesis path is a hypothesis, not a discovery.

Lab experiments are worse. They cost time and material, and autonomous labs that would take over this work need a huge upfront investment and months or years to build. Even then they cannot be fully automated; there seems to be a brick wall at around 80%. Factories and self-driving labs that publish numbers measure autonomy differently, as unmanned runtime, automation rate or robots per worker, but the picture is consistent: high-mix work settles at about three quarters automated, or at unmanned runs of days to weeks, and fully "lights-out" operation holds only for rigid, repetitive products like robot parts. For bulk metallic materials the wall is harder still.{% marginnote %}Sources are linked in the table. The A-Lab figures are from Szymanski et al., *Nature* 624, 86–91 (2023).{% endmarginnote %}

<div class="table-wrapper" markdown="1">

| facility | makes | reported autonomy |
|---|---|---|
| [FANUC, Oshino](https://en.wikipedia.org/wiki/Lights_out_(manufacturing)) | industrial robots | unsupervised for up to 30 days, about 50 robots per 24-hour shift |
| [Xiaomi, Changping](https://www.euronews.com/next/2026/04/24/inside-xiaomis-beijing-factory-the-machine-behind-a-smartphone-made-every-6-seconds) | smartphones | 81% automated; capacity of 10 million phones a year |
| [Siemens, Amberg](https://www.siemens.com/en-gb/company/insights/electronics-digital-enterprise-future-technologies/) | control electronics | 75% of the value chain automated |
| [A-Lab, Berkeley](https://doi.org/10.1038/s41586-023-06734-w) | inorganic powders | 17 days of continuous operation; 41 of 58 target compounds made |

</div>

Meanwhile, frontier materials research is largely stuck in active-learning loops, my own work included:{% citenote bajpai2026vibann %} a weakly generalizing surrogate model, trained on clusters of existing research, proposes the next experiment close to what it has already seen. But those clusters are, almost by definition, the uninteresting part of the space. The loop refines what we know; it rarely leads to new understanding.

So the question becomes how far we can get *before* we touch the lab. I think the answer is open-ended exploration, seeded with the current research corpus: curious agents{% citenote schmidhuber2010formal %} exploring the vast space between known results and at their edge. Frontier foundation models (LLMs) can read all of the existing literature, a partial and noisy observation of the materials world, and we should use them to get as far in discovery as possible without real-world experimentation.
