---
layout: default
title: Florian Kark
subtitle: Machine learning research at the <a href="https://www.mpie.de/">Max Planck Institute for Sustainable Materials</a>
math: false
---

<!--
  Home page. Syntax cheat sheet: WRITING.md
  The original demo page with every Tufte element (idea log, figures,
  table, equations, reading list, talks) is kept in _examples/home-demo.md
  for copy-pasting; it is not published.
-->

{% newthought %}I am a Master's student{% endnewthought %} at the [Heinrich-Heine-Universität Düsseldorf](https://www.hhu.de/) and the [MPI for Sustainable Materials](https://www.mpie.de/), working on [meta-learning](#meta-learning), [learning from scarce data](#scarce-data) and [systems that do science](#discovery). I also [teach](#teaching) a seminar on LLMs and agents. Hey, feel free to [connect](/contact/) if you're interested in collaborative research!{% sidenote %}Everything highlighted on this page is a link: click any phrase to jump. Finished work goes on the [publications](/publications/) page; how to reach me is on the [contact](/contact/) page.{% endsidenote %}

<p class="dense">
<span class="caps">Contents</span>
<a href="#meta-learning">Learning how to learn</a> ·
<a href="#scarce-data">When data is scarce</a> ·
<a href="#discovery">Systems that do science</a> ·
<a href="#compression">Intelligence as compression</a> ·
<a href="#teaching">Teaching</a> ·
<a href="#design-art">Design and art</a> ·
<a href="#elsewhere">Outside research</a> ·
<a href="/publications/">Publications</a> ·
<a href="/contact/">Contact</a> ·
<a href="/assets/pdf/PUBLIC_2025_CV_Florian_Kark.pdf">CV (pdf)</a>
</p>

{% epigraph Alan Kay %}The best way to predict the future is to invent it.{% endepigraph %}

## Learning how to learn {#meta-learning}

My research interest lies in **meta-learning**: learning how to learn rather than optimizing individual prediction tasks. I am particularly interested in indirect forms of learning (unsupervised, self-supervised, weakly supervised, and agentic approaches) that infer underlying structure instead of relying solely on labeled data.{% marginnote %}*Indirect* learning: the system is never told the answer, it has to find the structure itself.{% endmarginnote %}

## When data is scarce {#scarce-data}

Coming from computer science, my fascination with indirect learning naturally led me to representation learning and generative models, particularly vision transformers and large language models, where the abundance of data often masks fundamental limitations. After moving into materials science, however, I was confronted with a very different reality: datasets are typically small, heterogeneous, noisy, and expensive to obtain. This motivated me to investigate the limits of conventional representation learning.

I explored ways to improve sample efficiency by incorporating stronger inductive biases through symmetry, invariance, equivariance, geometric priors and latent space regularizations.{% citenote bajpai2026vibann %} While these approaches certainly help, they ultimately felt like incremental improvements rather than a fundamental solution. This led me to question not only our model architectures, but also [the learning paradigm itself](#discovery).

## Systems that do science {#discovery}

Foundation models excel at learning compressed statistical representations of data, yet they rarely challenge the assumptions underlying the data-generating process or construct explanatory models of the world. My interest has therefore shifted beyond [representation learning](#scarce-data) toward systems that actively formulate hypotheses, validate assumptions, and iteratively refine their own understanding of an environment. In such systems, I view individual neural models and agents not as perfect learners, but as imperfect yet sufficient building blocks of a larger learning process.

My long-term vision is to develop AI systems that combine foundation models, symbolic reasoning, causal inference, and autonomous experimentation into a unified system capable of discovering compact first-principles explanations across multiple scales. Rather than learning correlations alone, such systems should continuously generate hypotheses, perform experiments, validate assumptions, and construct increasingly compressed, interpretable, and predictive models of reality.

## Intelligence as compression {#compression}

{% epigraph Plato %}The right question is usually more important than the right answer.{% endepigraph %}

I believe intelligence emerges from discovering efficient computational descriptions of the world. If artificial systems eventually become capable of recursively improving both their architecture and the computational substrates on which they run down to the bits and atoms, they may uncover principles that fundamentally reshape our understanding of computation, materials, and the physical universe.

Ultimately, I hope to contribute to a future in which scientific discovery becomes increasingly automated, accelerating research and enabling more sustainable technologies.

## Teaching {#teaching}

I am a lecturer at the [Heinrich-Heine-University](https://www.studierendenakademie.hhu.de/studium-universale), holding a seminar on the foundations of LLMs, Agents, and their applications in research and industry twice each semester.{% marginnote %}Part of the *Studium Universale* programme at HHU.{% endmarginnote %}

## Design and art {#design-art}

I am drawn to abstract art, digital and computer art, and art made by programming, and to the visualization of data and concepts: the craft of making something complex visible at a glance. This is why I admire [Edward Tufte](https://www.edwardtufte.com/) so much. He is one of the pioneers of information design{% citenote tufte2001visual %}, and the style of this page is inspired by his books and handouts.{% marginnote %}The layout uses [tufte-css](https://edwardtufte.github.io/tufte-css/): wide margins for notes and figures instead of footnotes, and the ET Book typeface.{% endmarginnote %}

## Outside research {#elsewhere}

In my spare time, I enjoy doing sports (mostly weights and running), traveling and exploring new places and activities, and the best food spots in Düsseldorf. I have also started tracking my reading on [Goodreads](https://www.goodreads.com/user/show/207032289-florian-kark).
