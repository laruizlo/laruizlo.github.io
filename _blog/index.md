---
layout: default
title: Blog
category: main
---


# Blog

What I've learned and what I'm learning and my general thoughts about most things I like.

{% assign days = site.morning_math | sort: "date" | reverse %}
{% if days.size > 0 %}
## Morning Math

New papers in cryptography and quantum algorithms, picked up every morning.

<ul class="news-headlines">
  {% assign shown = 0 %}
  {% for day in days %}
    {% for item in day.items %}
      {% if shown < 4 %}
        <li>
          <a href="{{ item.link | escape }}">{{ item.title | escape }}</a>
          <small>{{ item.source | escape }}, {{ day.date | date: "%-d %B" }}</small>
        </li>
        {% assign shown = shown | plus: 1 %}
      {% endif %}
    {% endfor %}
  {% endfor %}
</ul>

[All the news](/morning-math/)

{% include news-math.html %}
{% endif %}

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



[Back](./..)
