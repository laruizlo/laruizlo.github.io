---
layout: default
title: Blog
category: main
---


# Blog

What I've learned and what I'm learning and my general thoughts about most things I like.


## Math

<ul>
  {% for entry in site.blog %}
	{% if entry.category == "math" %}
	    <li>
	    	<a href="{{ entry.url }}">{{ entry.title }}</a>
	    </li>
	{% endif %}
  {% endfor %}
</ul>

<!-- 
## Cryptography

<ul>
  {% for entry in site.blog %}
	{% if entry.category == "cryptography" %}
	    <li>
	    	<a href="{{ entry.url }}">{{ entry.title }}</a>
	    </li>
	{% endif %}
  {% endfor %}
</ul>
 -->
<!-- Coming soon -->

[Back](./..)
