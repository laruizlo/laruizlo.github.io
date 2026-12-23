---
layout: post
title: Evaluating Polynomials Part 1 -- Horner and Estrin weren't naive
author: Luis A Ruiz Lopez
category: math
tags: [Polynomial evaluation, Horner's algorithm, Estrin's algorithm]
date: 7/10/2025
---

I want my first blog entry to be light and easy.
At the end of the day, how hard is it to evaluate polynomials? 
Given 

$$
p(x) = \sum_{i=0}^{n} a_{i} x^{i},
$$

and a value $v$, 
then one may just compute $v^{2}$, then use $v^{2}$ and $v$ to obtain $v^{3}$, 
and so on until we have all the collection of powers of $v$ that we need 
$1, v, v^{2}, \ldots, v^{n}$. 
```python
def get_powers_of_v(v, n):
    powers_list = [1]
    for _ in range(n):
        powers_list.append(powers_list[-1] * v)
    return powers_list # = [1, v, v^2, v^3, ..., v^n]
```
One can now compute the linear combination 
$\sum_{i=0}^{n} a_{i} v^{i} = p(v)$ by accumulating (adding) all the products $a_{i}v^{i}$.
```python
# coeffs = [a_0, a_1, ..., a_n] is the list of coefficients of the polynomial
def naive_polynomial_evaluation(coeffs, v):
	powers_of_v = get_powers_of_v(v, len(coeffs)-1)
	t = 0
	for i, a in enumerate(coeffs):
		t += a * powers_of_v[i]  # = a_i * v^i
	return t
```
And tadaaa... we have computed $p(v)$. That was easy.


## The cost(s) of being naive

The approach above, while correct, simple and good enough for certain applications 
(and for people only interested in the existence of a solution)
carries with it a cost (or many costs) that can fly under the radar.
When the overall algorithm requires not one or two, 
but many polynomial evaluations, 
these costs pile up and can be the difference between unfeasible to practical. 

We can start by analyzing the running time of this naive polynomial evaluation.
There are two procedures that run sequentially---one after the other. Starting with 
<code class="language-python">get_powers_of_v(v, n)</code>
this procedure takes $n$ steps to complete, one for each multiplication $v \cdot v^{i-1}$.
Then the cost of this procedure is $nT_{1}$, 
where $T_{1}$ is the time it takes to complete the multiplication in the domain where $v$ is considered to be.
Continuing with the analysis, the operation
<code class="language-python">polynomial_evaluation(coeffs, v)</code>
takes an additional $n+1$ multiplications, one for each multiplication $a_{i} \cdot v^{i}$, 
and $n+1$ additions.
Therefore it takes $(n+1)(T_{2} + T_{3})$ time to complete this procedure, 
where $T_{2}$ is the time it takes to complete the multiplication $a_{i} \cdot v^{i}$,
and $T_{3}$ is the time it takes to perform the addition $t + a_{i} \cdot v^{i}$.
Putting everything together, 
the overall running time is roughly 

$$
nT_{1} + (n+1)(T_{2} + T_{3})\approx n(T_{1} + T_{2} + T_{3}).
$$

In terms of memory usage, this algorithm is not much better---in fact, it is more wasteful than 
almost any other approach.
The lack of frugal memory is caused by the pre-computation of all the powers of $v$, which takes
$(n+1) S$ space in memory, where $S$ is the size of the elements in the domain where $v$ is considered to be.

### Naive, but not so much

Such a lavish use of memory can be reduced significantly by even a slightly less naive approach, 
by merging both loops into one,
```python
# coeffs = [a_0, a_1, ..., a_n] is the list of coefficients of the polynomial
def less_naive_polynomial_evaluation(coeffs, v):
	t = 0
	power_of_v = 1
	for a in coeffs:
		t += a * power_of_v  # = a_i * v^i
		power_of_v *= v        # = v^{i+1}
	return t
```
While this is a better strategy in most circumstances, 
pre-computing the powers of $v$ can be advantageous when it is necessary to evaluate multiple 
polynomials on the same value $v$---and we don't mind the memory usage. 
Notice, too, that the runtime analysis remains unaffected,
since this alternative approach still requires the same number of additions and multiplications.
After all... this way of solving the problem is still naive.

## William Horner -- Optimizing the number of multiplications

A common alternative is a technique better known as Horner's method, 
which allows to reduce the number of multiplications by half, 
compared to the naive approach previously described.
The idea behind Horner's method starts with noticing that $x$ divides the polynomial $p(x) - a_{0}$,
thus $x$ can be "factored out", resulting in a polynomial $p_{1}(x)$ with a smaller degree. 

$$
\begin{align}
	p(x) - a_{0}
	& = 
	a_{1}x  + a_{2}x^{2} + \ldots + a_{n-1}x^{n-1} + a_{n}x^{n}
	\\
	& = 
	x \underbrace{\left(a_{1}  + a_{2}x + \ldots + a_{n-1}x^{n-2}+ a_{n}x^{n-1}\right)}_{p_{1}(x)}.
\end{align}
$$

We may then iterate this idea until obtaining a constant polynomial $p_{n}(x) = a_{n}$.
This is described in the following sequence of equations.

$$
\begin{align}
	p(x) 
	& = 
	a_{0} + \underbrace{a_{1}x  + a_{2}x^{2} + \ldots + a_{n-1}x^{n-1} + a_{n}x^{n}}_{p(x) - a_{0}}
	\\
	& = 
	a_{0} + x \underbrace{
		\left(
			a_{1}  + \underbrace{
				a_{2}x + \ldots + a_{n-1}x^{n-2}+ a_{n}x^{n-1}
			}_{p_{1}(x) - a_{1}}
		\right)
	}_{p_{1}(x)}
	\\
	% & \hspace{0.5em}\vdots
	& \hspace{13em}\vdots
	\\
	& = 
	a_{0} + x 
	\underbrace{
	\left(a_{1} + x
		\underbrace{
		\left( 
		a_{2} + x 
			\underbrace{
			\left( a_{3} + \ldots + x
			\underbrace{
			(a_{n-1} + \underbrace{a_{n}}_{p_{n}(x)}x) 
			}_{p_{n-1}(x)}
			\cdots \right)
			}_{p_{3}(x)}
		\right) 
		}_{p_{2}(x)}
	\right)
	}_{p_{1}(x)}.
\end{align}
$$

The computation then requires $n$ additions and $n$ multiplications.
Moreover, it is known that this is the optimal number of multiplications required to evaluate a polynomial of degree $n$.
```python
# coeffs = [a_0, a_1, ..., a_n] is the list of coefficients of the polynomial
def horners_method(coeffs, v):
	t = coeffs[-1]   			# p_n(x) = a_{n}
	for i in range(2, len(coeffs)): 
		t = coeffs[-i] + v * t  # = a_{n-i} + v (p_{n-i+1}) 
	return t
```
This approach runs very lean. 
The partial results are accumulated in a single container.
However, notice that this is still a sequential strategy, 
as computing $p_{i}(x)$ (for $i<n$) requires the computation of all the previous polynomials $p_{i+1}(x), \ldots, p_{n}(x)$ thus a parallel implementation is not viable in this case.

## Gerald Estrin -- Breaking Sequentiality

The core idea behind Horner's method can be used in combination with a divide-and-conquer strategy to break the "sequentiality" that is inherent to Horner's algorithm. 

To simplify the description suppose that the degree of $p(x)$ is $2^{k}-1$, for some positive integer $k$.
Then the number of coefficients of $p(x)$ is a power of two.
In a similar way to the previous algorithm, observe that $x^{2^{k-1}}$ divides the second half of the polynomial.
Therefore, after factoring out $x^{2^{k-1}}$, we obtain a polynomial $p_{0,1}(x)$ whose degree is reduced by half, 
as described in the following expression.

$$
\begin{align}
	p(x) - 
	\underbrace{a_{0} + a_{1}x + \ldots + a_{2^{k-1}-1}x^{2^{k-1}-1}}_{p_{0,0}(x)}
	& = 
	a_{2^{k-1}}x^{2^{k-1}} + \ldots +a_{2^{k}}x^{2^{k}-1}
	\\
	& = 
	\underbrace{
	\left(a_{2^{k-1}} + \ldots +a_{2^{k}}x^{2^{k-1}-1}\right)
	}_{p_{0,1}(x)}
	x^{2^{k-1}}
\end{align}
$$

The intuition is then that both smaller polynomials, the upper and lower parts, can be evaluated on a value $v$ simultaneously, 
and the only thing that is left is to multiply the upper part by $v^{2^{k-1}}$.
We may then repeat this process until obtaining constant polynomials, 
which are in fact the coefficients $a_{0},\ldots,a_{2^{k}-1}$ of the input polynomial $p(x)$.

$$
\begin{align}
	p(x)
	& = 
	a_{0} + a_{1}x  + a_{2}x^{2} + \ldots + a_{2^{k}-2}x^{2^{k}-2} + a_{2^{k}}x^{2^{k}-1}
	\\
	& = 
	\underbrace{a_{0} + a_{1}x  + \ldots + a_{2^{k-1}-1}x^{2^{k-1}-1}}_{p_{0, 0}(x)} + 
	\underbrace{\left(a_{2^{k-1}} + a_{2^{k-1}+1}x + \ldots + a_{2^{k}-1}x^{2^{k-1}-1}\right)}_{p_{0,1}(x)}x^{2^{k-1}}
	\\
	& = 
	\underbrace{
		\underbrace{a_{0} + \ldots + a_{2^{k-2}-1}x^{2^{k-2}-1}}_{p_{1,0}(x)} + 
		\underbrace{\left(a_{2^{k-2}} + \ldots + a_{2^{k-1}-1}x^{2^{k-2}-1}\right)}_{p_{1,1}(x)}x^{2^{k-2}}
	}_{p_{0, 0}(x)} \hspace{2em} + 
	\\
	& \hspace{2em}
	\underbrace{\left(
		\underbrace{\left(a_{2^{k-1}} + \ldots + a_{2^{k-1} + 2^{k-2} -1}x^{2^{k-2}-1}\right)x^{2^{k-2}}}_{p_{1,2}} + 
		\underbrace{\left(a_{2^{k-1} + 2^{k-1}} + \ldots + a_{2^{k} - 1}x^{2^{k-2}-1}\right)x^{2^{k-2}}}_{p_{2,2}}
	\right)}_{p_{0,1}(x)}x^{2^{k-1}}
	\\
	& = \underbrace{
			\underbrace{
			\begin{array}{c}
				\underbrace{a_{0} + a_{1}x}_{p_{k-1,0}} + 
				\underbrace{\left(a_{2} + a_{3}x\right)}_{p_{k-1,1}}x^{2} + 
				\ldots + \left(\ldots\right)x^{2^{k-2}}
				\\
				\vdots
			\end{array}
			}_{p_{0,0}(x)} + 
			\underbrace{
			\left(
			\begin{array}{c}
				\underbrace{a_{2^{k-1}} + a_{2^{k-1}}x}_{p_{k-1, 2^{k-2}}(x)} + 
				\big(\ldots + a_{2^{k}}x\big)x^{2}\ldots
				\\
				\vdots
			\end{array}
			\right)
			}_{p_{0,1}(x)}
			x^{2^{k-1}}
	}_{p(x)}
\end{align}
$$

How do we use the expression above to build a parallelizeable algorithm?
Notice that at each step, there is a multiplication by $v^{2^{\ell}}$. 
Then we can start by pre-computing the set of these powers of $v$.

```python
def get_squared_powers_of_v(v, k):
	'''
	Builds the set 
	[v, v^2, v^4, v^8, ..., v^{2^k}]
	'''
	squared_powers_of_v = [v]
	for i in range(k):
		squared_powers_of_v.append(squared_powers_of_v[-1]**2)
	return squared_powers_of_v
```
Then we can proceed to compute each of the linear combinations $p_{\ell, i}(v) + p_{\ell, i+1}(v)v^{2^{\ell}}$ in parallel at each level $\ell$.
```python
# coeffs = [a_0, a_1, ..., a_n] is the list of coefficients of the polynomial
from concurrent.futures import ThreadPoolExecutor
from itertools import repeat

def estrins_group(group, power_of_v):
	t = group[0] + group[1] * power_of_v
	return t

def estrins_method(coeffs, v):
	k = len(coeffs).bit_length()
	squared_powers_of_v = get_squared_powers_of_v(v, k)

	partials = coeffs
	with ThreadPoolExecutor() as executor:
		for l in range(k-1): 
	    	partials = list(executor.map( 			# calls the estrins_group function on different threads
	    		estrins_group, 						# indicates which function to evaluate
	    		[partials[i:i+2] for i in range(0, len(partials), 2)], # = p_{\ell, i}(v), p_{\ell, i+1} 
	    		repeat(squared_powers_of_v[l])		# passes the constant v^{2^{\ell}} to each thread
	    		)
	    	)

	return partials[0]
```
This version of Estrin's algorithm requires $kS$ space in memory to store the set $\{v, v^{2}, \ldots, v^{2^{k}}\}$. 
In terms of computational cost, equally to Horner's method, 
it requires $2^{k}-1$ additions and $2^{k}-1$ multiplications, without 
considering the multiplications used to compute the set of powers of $v$, 
which can be precomputed if $v$ is known in advance.
This might look scary, but notice that $k = \log(n+1)$, 
so the number of operations is linear in the degree of the polynomial, 
while the space requirement is logarithmic.

Precomputing and storing $\{v, v^{2}, \ldots, v^{2^{k}}\}$ is advantageous when several polynomials need to be evaluated on the same value. 
This might not always be the case, 
therefore memory utilization can be further reduced by computing the powers of $v$ and the partial linear combinations concurrently.
```python
# coeffs = [a_0, a_1, ..., a_n] is the list of coefficients of the polynomial
from concurrent.futures import ThreadPoolExecutor
from itertools import repeat

def estrins_group(group, power_of_v):
	t = group[0] + group[1] * power_of_v
	return t

def square(v):
	return v**2

def estrins_method(coeffs, v):
	k = len(coeffs).bit_length()

	current_power_of_v = v
	partials = coeffs
	with ThreadPoolExecutor() as executor:
		for l in range(k-1): 
			partials = list(executor.map( 			# calls the estrins_group function on different threads
				estrins_group, 						# indicates which function to evaluate
				[partials[i:i+2] for i in range(0, len(partials), 2)], # = p_{\ell, i}(v), p_{\ell, i+1} 
				repeat(current_power_of_v)		# passes the constant v^{2^{\ell}} to each thread
				)
			)
			# Compute next power v^{2^{l+1}}
			current_power_of_v = executor.submit(square,current_power_of_v).result() 

	return partials[0]
```
Running time is slightly harder to estimate, 
as it depends on the number of available threads to perform the computation.
In the ideal scenario, all linear combinations, as well as the next power of $v$,
are computed simultaneously at each level. 
Therefore it is necessary to have $2^{k-1}$ threads open.
In this case, it takes $k-1$ "steps" to obtain the final result, 
as pictured in the diagram below.
![Estrin Evaluation Tree](estrin_tree/estrin_tree.png){: .dark-figure}

> **A note on the implementation:** 
The scripts above are merely prototypes meant for readability. 
Further optimizations in the implementation can be achieved by manually handling memory access patterns, 
however, this would require using another lower-level language. 
Maybe on another day.

**Do you have any feedback?**: Leave a comment or send me a message at [laruizlo [at] proton [dot] me](mailto:laruizlo@proton.me)

