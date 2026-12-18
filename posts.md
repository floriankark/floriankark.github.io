---
layout: default
title: Posts
permalink: /posts/
indent: false
---

{% for post in site.posts -%}
<p><span class="date">{{ post.date | date: "%b %Y" }}</span> <a href="{{ post.url | relative_url }}">{{ post.title }}</a></p>
{% endfor %}
