# Duckling cheatsheet <span class="edition">Updated 2026-12-04</span>

`duckc 0.3.2-alpha-oij (cd0337c90 2026-11-26)`

## First program

| Example        | C++                                   | Duckling                                     |
|----------------|---------------------------------------|----------------------------------------------|
| Simple program | `#include <bits/stdc++.h>`<br>`using namespace std;`<br>`int main() {`<br>`    long long x; cin >> x;`<br>`    cout << 2 * x << '\n';`<br>`}` | `import exp.io.*;`<br><br>`fun main() = {`<br>`    var x = readI64();`<br>`    print(2 * x);`<br>`}` |
| Compile        | `g++ -std=c++23 -O3 main.cpp -o main` | `duckc compile_package main.dk -O 3 -o main` |
| Run            | `./main`                              | `./duck_build/main`                          |

## Types

| Example                | C++                                                          | Duckling                                 |
|------------------------|--------------------------------------------------------------|------------------------------------------|
| Signed integers        | `int8_t` **•** `int16_t` **•** `int` **•** `long long`       | `i8` **•** `i16` **•** `i32` **•** `i64` |
| Unsigned integers      | `uint8_t` **•** `uint16_t` **•** `uint32_t` **•** `uint64_t` | `u8` **•** `u16` **•** `u32` **•** `u64` |
| Floating point         | `float` **•** `double`                                       | `f32` **•** `f64`                        |
| 64-bit integer literal | `1LL`                                                        | `1i64`                                   |
| Casting                | `(long long)x`                                               | `x as i64`                               |

## Variables

| Example        | C++                     | Duckling          |
|----------------|-------------------------|-------------------|
| Variable       | `int x = 0;`            | `var x: i32 = 0;` |
| Infer the type | `auto x = 0;`           | `var x = 0;`      |
| Read-only      | `const auto x = 0;`     | `let x = 0;`      |
| Compile-time   | `constexpr auto x = 0;` | `const x = 0;`    |

## Input and output

| Example                       | C++                                        | Duckling                   |
|-------------------------------|--------------------------------------------|----------------------------|
| Read an int                   | `int n; cin >> n;`                         | `var n = readI32();`       |
| Read a double                 | `double x; cin >> x;`                      | `var x = readF64();`       |
| Read a word                   | `string s; cin >> s;`                      | `var s = readWord();`      |
| Read a line (newline pending) | `string s; cin.ignore(); getline(cin, s);` | `var s = readLine();`      |
| Read a character              | `char c; cin.get(c);`                      | `var c = readChar();`      |
| Print text and values         | `cout << "YES " << a << ' ' << b << '\n';` | `print(f"YES {a} {b}\n");` |
| Print double (3 decimals)     | `cout << setprecision(3) << fixed << x;`   | `print(formatF64(x, 3));`  |

## Conditions and loops

| Example             | C++                                                   | Duckling                                              |
|---------------------|-------------------------------------------------------|-------------------------------------------------------|
| Boolean operators   | `a && b` **•** `a \|\| b` **•** `!a`                  | `a and b` **•** `a or b` **•** `not a`                |
| If / else if / else | `if (a) { … }`<br>`else if (b) { … }`<br>`else { … }` | `if (a) { … }`<br>`else if (b) { … }`<br>`else { … }` |
| Ternary operator    | `ok ? a : b`                                          | `if ok then a else b`                                 |
| While / increment   | `while (i < n) ++i;`                                  | `while (i < n) i += 1;`                               |
| Count up            | `for (int i = 0; i < n; ++i)`                         | `for (i in 0..n)`                                     |
| Count down from n   | `for (int i = n; i > 0; --i)`                         | `while (i > 0) i -= 1;`                               |

## Comments

| Example       | C++          | Duckling     |
|---------------|--------------|--------------|
| Line comment  | `// text`    | `# text`     |
| Block comment | `/* text */` | `#{ text #}` |

## Functions and references

| Example                          | C++                                                        | Duckling                                           |
|----------------------------------|------------------------------------------------------------|----------------------------------------------------|
| Reference parameters             | `void add(int& x, const int& y) {`<br>`    x += y;`<br>`}` | `fun add(x: ref mut i32, y: ref i32) = {`<br>`    x += y;`<br>`}` |
| Pass by reference                | `add(x, y);`                                               | `add(&x, &y);`                                     |
| Generic function                 | `template<class T>`<br>`T square(T x) { return x * x; }`   | `template(T: type)`<br>`fun square(x: T) = x * x;` |
| Template call                    | `square(2)`                                                | `square[i32](2)`                                   |

## Arrays (compile-time constant length)

| Example                    | C++                    | Duckling             |
|----------------------------|------------------------|----------------------|
| Fixed array                | `int a[1000];`         | `var a: i32[1000];`  |
| From values                | `int a[] = {1, 2, 3};` | `var a = [1, 2, 3];` |
| Length                     | `size(a)`              | `a.length()`         |
| Index                      | `a[i]`                 | `a[i]`               |
| Loop by value              | `for (auto x : a)`     | `for (x in a)`       |
| Modify each element        | `for (auto& x : a) ++x;` | `for (i in 0..a.length()) a[i] += 1;` |

## Lists (resizable at runtime)

| Example                 | C++                               | Duckling                  |
|-------------------------|-----------------------------------|---------------------------|
| Empty list              | `vector<int> v;`                  | `var v: List[i32];`       |
| List of lists           | `vector<vector<int>> v;`          | `var v: List[List[i32]];` |
| Append                  | `v.push_back(x);`                 | `v.push(x);`              |
| Length                  | `v.size()`                        | `v.length()`              |
| Index                   | `v[i]`                            | `v.at(i)`                 |
| Fill with n copies of x | `vector<int> v(n, x);`            | *No fill constructor*     |
| Take the last element   | `int x = v.back(); v.pop_back();` | `var x = v.pop();`        |
| Copy                    | `auto w = v;`                     | `var w = copy v;`         |
| Move                    | `auto w = move(v);`               | `var w = move v;`         |

## Strings

| Example                   | C++                       | Duckling                             |
|---------------------------|---------------------------|--------------------------------------|
| Empty string              | `string s;`               | `var s: String;`                     |
| Length                    | `s.size()`                | `s.length()`                         |
| Index                     | `s[i]`                    | `s.at(i)`                            |
| Append character / string | `s += c; s += s2;`        | `s.append(c); s.append(&s2);`        |
| Print                     | `cout << s;`              | `print(&s);`                         |
| Find a substring          | `s.find(t)`               | *No find*                            |
| Copy a substring          | `s.substr(i, n)`          | *No substr*                          |

## Optionals

| Example          | C++                | Duckling              |
|------------------|--------------------|-----------------------|
| Empty optional   | `optional<int> x;` | `var x: ?i32 = none;` |
| Has value        | `x.has_value()`    | `x.nonEmpty()`        |
| Value            | `x.value()`        | `x.value()`           |

<div class="page-break"></div>

## Pairs and records

| Example                   | C++                           | Duckling                          |
|---------------------------|-------------------------------|-----------------------------------|
| Pair                      | `auto p = pair{x, y};`        | `var p = (x, y);`                 |
| Pair fields               | `p.first` **•** `p.second`    | `p._1` **•** `p._2`               |
| Record                    | `struct Point { int x, y; };` | `class Point { x: i32; y: i32; }` |
| Construct                 | `Point p{1, 2};`              | `var p = Point(1, 2);`            |
| Order points by y, then x<br>*(Duckling auto-orders by x, then y)* | `struct Point {`<br>`    int x, y;`<br>`    bool operator<(const Point& b) const {`<br>`        return pair{y, x} < pair{b.y, b.x};`<br>`    }`<br>`};` | `class Point {`<br>`    x: i32; y: i32;`<br>`    fun <(b: ref Point) -> bool =`<br>`        (y, x) < (b.y, b.x);`<br>`}` |

## Sorting and searching

| Example                       | C++                                      | Duckling                       |
|-------------------------------|------------------------------------------|--------------------------------|
|                               |                                          | `import exp.algorithms.*;`     |
| List iterators                | `v.begin()` **•** `v.end()`              | *No begin/end iterators*       |
| Stable sort                   | `stable_sort(v.begin(), v.end());`       | `sort[i32](&v);`               |
| List of pairs                 | `vector<pair<int, int>> v;`              | `var v: List[(i32, i32)];`     |
| Sort pairs lexicographically  | `sort(v.begin(), v.end());`              | `sort[(i32, i32)](&v);`        |
| Sort fixed array              | `sort(a, a + N);`                        | *No fixed-array sort*          |
| Sort with comparator          | `sort(v.begin(), v.end(), cmp);`         | *No comparator argument*       |
| Binary search                 | `lower_bound(v.begin(), v.end(), x)`     | *No binary search*             |
| Reverse                       | `reverse(v.begin(), v.end());`           | *No reverse*                   |
| Find a value                  | `find(v.begin(), v.end(), x)`            | *No list find*                 |
| Next permutation              | `next_permutation(v.begin(), v.end())`   | *No next permutation*          |

## Stacks, queues and heaps

| Example          | C++                           | Duckling                     |
|------------------|-------------------------------|------------------------------|
|                  |                               | `import exp.containers.*;`   |
| Stack            | `stack<int> st;`              | `var st: Stack[i32];`        |
| Pop the top      | `int x = st.top(); st.pop();` | `var x = st.pop();`          |
| FIFO queue       | `queue<int> q;`               | `var q: Queue[i32];`         |
| Pop the front    | `int x = q.front(); q.pop();` | `var x = q.pop();`           |
| While nonempty   | `while (!q.empty())`          | `while (not q.isEmpty())`    |
| Max-heap         | `priority_queue<int> h;`      | *No max-heap*                |
| Min-heap         | `priority_queue<int, vector<int>,`<br>`               greater<int>> h;` | `var h: PriorityQueue[i32];` |
| Pop the minimum  | `int x = h.top(); h.pop();`   | `var x = h.pop();`           |

## Double-ended queues

| Example           | C++                                        | Duckling                                 |
|-------------------|--------------------------------------------|------------------------------------------|
| Deque             | `deque<int> d;`                            | `var d: Deque[i32];`                     |
| Push front / back | `d.push_front(x);` **•** `d.push_back(x);` | `d.pushFront(x);` **•** `d.pushBack(x);` |
| Pop front         | `int x = d.front(); d.pop_front();`        | `var x = d.popFront();`                  |
| Pop back          | `int x = d.back(); d.pop_back();`          | `var x = d.popBack();`                   |

## Maps and sets

| Example                          | C++                                   | Duckling                                                 |
|----------------------------------|---------------------------------------|----------------------------------------------------------|
| Ordered map                      | `map<int, int> m;`                    | `var m: Map[i32, i32];`                                  |
| Insert or replace                | `m[k] = x;`                           | `m.insert(k, x);`                                        |
| Test for a key                   | `m.contains(k)`                       | `m.contains(k)`                                          |
| Increment an existing key        | `++m.at(k);`                          | `m.at(k) += 1;`                                          |
| Increment with default insertion | `++m[k];`                             | *No default insertion*                                   |
| Erase a key                      | `m.erase(k);`                         | `m.remove(k);`                                           |
| Traverse in key order            | `for (const auto& [k, x] : m)`        | `for (p in m.nodesInOrder())`<br>`    (*p).key` **•** `(*p).value` |
| Ordered set                      | `set<int> s;`                         | *Use a map with bool values*                             |
| Multiset                         | `multiset<int> s;`                    | *No multiset*                                            |
| Hash map / set                   | `unordered_map` **•** `unordered_set` | *No hash map or set*                                     |

## Arithmetic

| Example                              | C++                                               | Duckling                          |
|--------------------------------------|---------------------------------------------------|-----------------------------------|
|                                      |                                                   | `import std.math.*;`              |
| Min/max                              | `min(a, b)` **•** `max(a, b)`                     | `min(a, b)` **•** `max(a, b)`     |
| Max of three                         | `max({a, b, c})`                                  | `max(max(a, b), c)`               |
| Absolute value                       | `abs(x)`                                          | `abs(x)`                          |
| GCD                                  | `gcd(a, b)`                                       | `impl.gcd[i64](a, b)`             |
| LCM                                  | `lcm(a, b)`                                       | `impl.lcm[i64](a, b)`             |
| Modular inverse (coprime a, m)       | *Not in std*                                      | `impl.mod_inverse[i64](a, m)`     |
| Binomial coefficient                 | *Not in std*                                      | `impl.comb[i64](n, k)`            |
| Find (x, y) with ax + by = gcd(a, b) | *Not in std*                                      | `impl.extended_euclid[i64](a, b)` |

## Bit operations

| Example             | C++                                  | Duckling                             |
|---------------------|--------------------------------------|--------------------------------------|
| AND / OR / XOR      | `a & b` **•** `a \| b` **•** `a ^ b` | `a & b` **•** `a \| b` **•** `a ^ b` |
| Bitwise NOT         | `~a`                                 | `~a`                                 |
| Shift left / right  | `a << b` **•** `a >> b`              | `a << b` **•** `a >> b`              |
| Mask with bit k set | `mask \| (1ULL << k)`                | `mask \| (1u64 << (k as u64))`       |
| Count set bits      | `popcount(mask)`                     | *No popcount*                        |

## Pointers and linked nodes

| Example                     | C++                                       | Duckling                                     |
|-----------------------------|-------------------------------------------|----------------------------------------------|
| Import null helpers         |                                           | `import exp.containers.*;`                   |
| Node                        | `struct Node { int x; Node* next; };`     | `class Node { x: i32; next: ptr mut Node; }` |
| Address of a node           | `Node* p = &node;`                        | `var p = ptrof node;`                        |
| Empty head                  | `Node* head = nullptr;`                   | `var head: ptr mut Node;`                    |
| Test for null               | `head == nullptr`                         | `pointers[mut Node].isNull(head)`            |
| Reset to null               | `head = nullptr;`                         | `head = pointers[mut Node].null();`          |
| Allocate and prepend a node | `head = new Node{x, head};`               | `head = boxAlloc[Node](Node(x, head));`      |
| Unlink the first node       | `auto old = head; head = old->next;`      | `var old = head; head = (*old).next;`        |
| Free the unlinked node      | `delete old;`                             | `boxFree[Node](old);`                        |
| Owning pointer              | `auto p = make_unique<Node>(x, head);`    | `var p: box Node = new Node(x, head);`       |

<style>
@page { size: A4; margin: 6mm 8mm; }

body { margin: 0; font: 8pt/9pt "Clear Sans", sans-serif; color: #172233; }
h1 { font-size: 12pt; line-height: 14pt; margin: 0; }
.edition { float: right; font-size: 8pt; font-weight: normal; }
h2 { font-size: 9pt; line-height: 11pt; margin: 3pt 0 1pt; color: #064f47; }
p { margin: 1pt 0; }
.page-break { break-before: page; }

table { width: 100%; table-layout: fixed; border-collapse: collapse; border-top: .6pt solid; border-bottom: .6pt solid; }
th, td { padding: 0 4pt; text-align: left; vertical-align: top; }
th:first-child, td:first-child { width: 23%; }
th:nth-child(2), td:nth-child(2) { width: 37%; }
thead { display: none; }
p + h2 + table thead, .page-break + h2 + table thead { display: table-header-group; }
p + h2 + table tbody tr:last-child td { padding-bottom: 1.5pt; }
tbody tr:nth-child(odd) { background: #edf3f8; }
tr { break-inside: avoid; }
code { font: 7.5pt/1 Hack, monospace; white-space: pre-wrap; }
td > strong { font-weight: normal; margin: 0 5pt; font-size: 9pt; line-height: 0; vertical-align: -1pt; color: #064f47; }
em, em code { color: #4d5672; font-style: italic; }
</style>
