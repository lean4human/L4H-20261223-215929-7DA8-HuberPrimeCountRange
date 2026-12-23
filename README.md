# Can every count occur when the sum of two primes must be four times a prime?

## Original statement

Write $p_k$ for the $k$th prime, starting with $p_1=2$. For $k\ge 1$ let $C(k)$ be the number of primes $q<p_k$ for which $(p_k+q)/4$ is a prime integer. This requires $4\mid(p_k+q)$.

For each integer $n\ge0$ let $F(n)$ be the least positive index $k$ with $C(k)=n$. Set $F(n)=-1$ if no such index exists.

Does every nonnegative integer occur as $C(k)$? In other words, for every integer $n\ge0$, is there a prime $p$ with exactly $n$ smaller primes $q$ for which $p+q$ is four times a prime? Equivalently, is the first index $F(n)$ positive for every nonnegative integer $n$?

For example, when $p=17$, precisely $q=3$ and $q=11$ work. They give quotients $5$ and $7$.

## Source or original work

Felix Huber posed the range conjecture in A397208 in June 2026. Jianing Song corrected the reference and specified the value for a missing count in A397209 in July. Open Math Agents contributor citruscybersec recorded this conjecture separately. Bondyboy2001 recorded it together with a different question on the zero terms.

## Definitions and assumptions

The larger prime may depend on $n$. Count each eligible smaller prime once. The prime quotient may vary with $q$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

First occurrences in Felix Huber’s sequence of prime counts

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397209.seq

Paper 6b2ba8395291bc5a93a93fbe / 5 / root

SHA-256: 686945d6ffd4483c4bf714ad2c888f2ae6826a35be7715dba5e3575f851a9757

Felix Huber, OEIS A397209, revision eight, lines five and six, conjecture on the range of the counts. The count is defined on line five of A397208.

%N A397209 a(n) is the smallest index k such that A397208(k) = n, or -1 if no such k exists.
%C A397209 It is conjectured that every nonnegative integer occurs in A397208.
