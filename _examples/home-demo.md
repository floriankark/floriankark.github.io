---
layout: default
title: Your Name
subtitle: Research notes on learning machines, curiosity and compression
math: true
---

<!--
  PLACEHOLDER CONTENT. Every section below shows one or more of the
  Tufte elements. Keep the ones you like and replace the text.
  Syntax cheat sheet: WRITING.md
-->

{% newthought %}I am a researcher{% endnewthought %} working on [machines that learn to learn](#learning-to-learn), [artificial curiosity](#curiosity) and [small world models](#world-models). This page is my lab notebook: [ideas](#idea-log) in progress, [figures](#figures), [open problems](#open-problems) and [what I read](#reading). The [publications](/publications/) page lists finished work, and [contact](/contact/) says how to reach me.{% sidenote %}This page is deliberately long and dense, in the spirit of [Edward Tufte's handouts](https://edwardtufte.github.io/tufte-css/) and [Jürgen Schmidhuber's homepage](https://people.idsia.ch/~juergen/). Click any highlighted phrase to jump.{% endsidenote %} *[Placeholder: replace this paragraph with two or three sentences about you.]*

<p class="dense">
<b>Contents:</b>
<a href="#idea-log">Idea log</a> ·
<a href="#curiosity">Curiosity as compression progress</a> ·
<a href="#world-models">Small world models</a> ·
<a href="#learning-to-learn">Learning to learn</a> ·
<a href="#figures">Figures</a> ·
<a href="#open-problems">Open problems</a> ·
<a href="#reading">Reading list</a> ·
<a href="#talks">Talks &amp; media</a> ·
<a href="/publications/">Publications</a> ·
<a href="/contact/">Contact</a>
</p>

{% epigraph Edward R. Tufte, *The Visual Display of Quantitative Information* %}Above all else show the data.{% endepigraph %}

## Idea log {#idea-log}

Short, dated entries, newest first. Some become papers, most do not.{% marginnote %}A running log keeps the page alive. Add a line whenever you have a thought worth keeping, even half-formed.{% endmarginnote %}

<span class="date">Dec 2026</span> **Interestingness as a slope, not a level.** What makes data interesting is not how compressible it is but how fast it becomes *more* compressible while you learn{% citenote schmidhuber2010formal %}. A predictor that measures its own improvement can turn that slope into a reward. Sketch of the loop:{% marginfigure /assets/img/idea-sketch.svg %}Sketch: the model compresses observations from the world; the red loop is the memory that lets it measure its own progress.{% endmarginfigure %} world → model → agent → world, with a [memory](#world-models) that stores past model states. *[Placeholder entry.]*

<span class="date">Nov 2026</span> **Noise is boring, structure is not.** A random TV screen is unpredictable forever, so a curiosity signal based on prediction *error* gets stuck on it. A signal based on *progress* does not: no learning progress, no reward. See the [scatter plot](#figures) below. *[Placeholder entry.]*

<span class="date">Oct 2026</span> **Ten-line experiment.** Train a tiny model on its own replay buffer and plot the learning curve every hour. The curve's slope is the reward.{% marginfigure /assets/img/sparkline.svg %}A sparkline: cumulative progress over 80 runs. Red dot = latest value, grey dot = minimum.{% endmarginfigure %} The total so far is shown in the sparkline in the margin. *[Placeholder entry.]*

<span class="date">Sep 2026</span> **Reading note.** Ha &amp; Schmidhuber's [World Models](https://arxiv.org/abs/1803.10122){% citenote ha2018world %} trains a controller entirely inside a learned dream. Question for me: how small can the dream be? *[Placeholder entry.]*

## Curiosity as compression progress {#curiosity}

Let $$C(h_t, \theta)$$ be the number of bits model $$\theta$$ needs to encode history $$h_t$$. The intrinsic reward for an update $$\theta_{t-1} \to \theta_t$$ is the saving

$$
r_t^{\text{int}} = C(h_t, \theta_{t-1}) - C(h_t, \theta_t),
$$

which is large only while the model is still learning something.{% sidenote %}A full derivation lives in [our 2026 paper](/publications/). Equations are rendered by MathJax; write `$$ ... $$` on its own lines for a display equation, or inside a sentence for inline math.{% endsidenote %} *[Placeholder: describe your own research theme in two or three dense paragraphs, linking to papers, code and the relevant [idea log](#idea-log) entries.]*

{% figure /assets/img/learning-curves.svg %}**Figure 1.** Learning curves for three variants. Lines are labelled directly instead of with a legend, and the axes stop where the data stop (a *range frame*). *[Placeholder figure.]*{% endfigure %}

The curve in red learns fastest, but what matters for curiosity is *where* each curve is steep: that is where the reward is.{% marginnote %}Tip: SVG figures stay sharp at every zoom level. Export from matplotlib with `savefig("x.svg")`.{% endmarginnote %}

## Small world models {#world-models}

*[Placeholder.]* A paragraph about the second theme. Link generously: to [a related paper](/publications/), to a [GitHub repo](https://github.com/), to a [blog post by someone else](https://example.org), to an older entry in the [idea log](#idea-log). Readers move through the site by following these links, not through menus.{% sidenote %}Schmidhuber's site works this way: almost every noun phrase is a link to a deeper page or paper.{% endsidenote %}

{% marginfigure /assets/img/scatter-rangeframe.svg %}**Figure 2.** Interest vs. compressibility for 60 synthetic data streams; red = the six streams the agent chose to study. *[Placeholder.]*{% endmarginfigure %}
Some bullet points work well too:

- **What:** models with fewer than a million parameters that still plan.
- **Why:** small models make it possible to *measure* progress cheaply.
- **Status:** early experiments, see [Figure 3](#figures).

## Learning to learn {#learning-to-learn}

*[Placeholder.]* A third theme, shorter. Meta-learning asks a system to improve its own learning algorithm. A [Tufte-style table](#figures) below compares three approaches at a glance.

<div class="table-wrapper" markdown="1">

| approach | what is learned | cost | status |
|---|---|---|---|
| hand-designed | nothing | low | baseline |
| meta-gradient | learning rate, init | medium | [paper](/publications/) |
| self-referential | the learner itself | high | open problem |

</div>

## Figures {#figures}

A full-width figure spans both the text column and the margin. Use it for small multiples, timelines and anything wide.{% sidenote %}*Small multiples*: the same small chart repeated for each condition, so the eye compares shapes, not legends.{% endsidenote %}

{% fullwidth /assets/img/small-multiples.svg %}**Figure 3.** Response in six conditions, same axes throughout; red dot marks each peak. *[Placeholder figure.]*{% endfullwidth %}

## Open problems {#open-problems}

Questions I would love to see answered, by me or anyone. Write to me via the [contact page](/contact/) if you work on one.

1. Can a curiosity signal be made robust to [noise](#idea-log) without hand-tuning?
2. What is the smallest [world model](#world-models) that supports useful planning?
3. How should an agent [learn to learn](#learning-to-learn) when the task distribution keeps changing?

## Reading list {#reading}

<p class="dense">
Books and papers that shaped this work:
Tufte, <i>The Visual Display of Quantitative Information</i>{% citenote tufte2001visual %} ·
Schmidhuber, <a href="https://people.idsia.ch/~juergen/creativity.html">Formal theory of creativity</a> ·
Ha &amp; Schmidhuber, <a href="https://arxiv.org/abs/1803.10122">World Models</a> ·
<a href="https://example.org">placeholder item</a> ·
<a href="https://example.org">placeholder item</a> ·
<a href="https://example.org">placeholder item</a>
</p>

## Talks & media {#talks}

<p class="dense">
<span class="date">2026</span> <a href="https://example.org">Invited talk, Placeholder Workshop</a> (<a href="https://example.org">slides</a>, <a href="https://example.org">video</a>) ·
<span class="date">2026</span> <a href="https://example.org">Podcast interview</a> ·
<span class="date">2025</span> <a href="https://example.org">Lab seminar</a> ·
<span class="date">2025</span> <a href="https://example.org">Poster, Placeholder Conference</a>
</p>
