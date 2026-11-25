# C++23 ↔ duckc 0.3-alpha

`oij_build_v2.tar.xz` · `73ca36578` · 2026-10-21

## First program

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Double an integer | `#include <bits/stdc++.h>`<br>`using namespace std;`<br>`int main() {`<br>`    long long x;`<br>`    cin >> x;`<br>`    cout << 2*x << '\n';`<br>`}` | `import exp.io as input;`<br>`fun main() -> i64 = {`<br>`    let x = input.readI64();`<br>`    print(2 * x);`<br>`    return 0;`<br>`}` |
| Save as | `main.cpp` | `main.dk` |
| Compile locally | `g++ -std=c++23 -O2 main.cpp -o main` | `duckc compile_package main.dk -O 2 -o main` |
| Run locally | `./main` | `./duck_build/main` |

## Declaring variables

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Mutable variable | `int score = 0;` | `var score = 0;` |
| Increment an integer | `++i;` | `i += 1;` |
| Immutable binding | `const int limit = 10;` | `let limit = 10;` |
| 64-bit total | `long long total = 0;` | `var total = 0i64;` |
| Compile-time constant | `constexpr int N = 100;` | `const N: i32 = 100;` |
| Optional integer | `optional<int> answer;` | `var answer: i32 \| () = ();` |
| Type alias | `using ll = long long;` | `const ll: type = i64;` |
| 64-bit unsigned integer | `unsigned long long` | `u64` |
| Double precision | `double` | `f64` |
| Cast a value | `(long long)x` | `x as i64` |
| Widen before multiplying | `1LL * a * b` | `(a as i64) * b` |

## Comments

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Line comment | *`// count paths`* | *`# count paths`* |
| Block comment | *`/* count paths */`* | *`#{ count paths #}`* |

## Conditions

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Branch | `if (x < 0)`<br>`    …`<br>`else`<br>`    …` | `if (x < 0)`<br>`    …`<br>`else`<br>`    …` |
| Choose a value | `x < 0 ? -x : x` | `if x < 0 then -x else x` |
| Both conditions | `a && b` | `a and b` |
| Either condition | `a \|\| b` | `a or b` |
| Negate condition | `!ok` | `not ok` |

## Loops

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Count from 0 to n − 1 | `for (int i = 0; i < n; ++i)` | `for (i in 0..n)` |
| Descending index range | `for (int i = n - 1; i >= 0; --i)` | *No descending range.* |
| Loop over values (copies) | `for (auto x : v)` | `for (x in v)` |
| Shadow an outer loop index | `for (int i = 0; i < n; ++i)` | *No local shadowing.* |
| While a condition holds | `while (ok)` | `while (ok)` |
| Skip an iteration | `continue;` | `continue;` |
| Process t test cases | `while (t--)`<br>`    solve();` | `for (test in 0..t)`<br>`    solve();` |
| Exit the loop | `break;` | `break;` |

## Input and output

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Fast C++ streams | `ios::sync_with_stdio(false);`<br>`cin.tie(nullptr);` | — |
| Read an int | `cin >> n;` | `let n = input.readI32();` |
| Read a long long | `cin >> x;` | `let x = input.readI64();` |
| Read a floating-point number | `cin >> x;` | `let x = input.readF64();` |
| Read a word | `cin >> s;` | `var s = input.readWord();` |
| Read a line | `getline(cin, s);` | `var s = input.readLine();` |
| Read one raw character | `cin.get(c);` | `let c = input.readChar();` |
| Print an integer on a line | `cout << n << '\n';` | `print(n);` |
| Print text on a line | `cout << "YES\n";` | `print("YES\n");` |
| Format three decimal places | `format("{:.3f}", x)` | `input.formatF64(x, 3)` |
| Print two values | `cout << a << ' ' << b << '\n';` | `print(f"{a} {b}\n");` |

## Functions and records

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Return a value | `long long sq(long long x) {`<br>`    return x * x;`<br>`}` | `fun sq(x: i64) -> i64 = x * x;` |
| Change a caller’s value | `void bump(int& x) {`<br>`    ++x;`<br>`}` | `fun bump(x: ref i32) -> () = {`<br>`    x += 1;`<br>`}` |
| Call by reference | `bump(score);` | `bump(&score);` |
| Read-only parameter | `const vector<int>& v` | `v: const ref List[i32]` |
| Declare a record | `struct Point {`<br>`    long long x;`<br>`    long long y;`<br>`};` | `class Point {`<br>`    x: i64;`<br>`    y: i64;`<br>`}` |
| Define a generic function | `template<class T>`<br>`T twice(T x) {`<br>`    return x + x;`<br>`}` | `template(T: type)`<br>`fun twice(x: T) -> T = x + x;` |
| Call a generic function | `twice<long long>(x)` | `twice[i64](x)` |
| Construct a record | `Point p{1, 2};` | `var p = Point(1, 2);` |

<div class="page-break"></div>

## Pairs and iterators

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Make a pair | `auto p = pair{3, 4};` | `let p = (3, 4);` |
| First component | `p.first` | `p._1` |
| Second component | `p.second` | `p._2` |
| Store pairs | `vector<pair<int, int>> pts;` | `var pts: List[(i32, i32)];` |
| Append a pair | `pts.emplace_back(x, y);` | `pts.push((x, y));`<br>*Read i32 coordinates into var bindings for native builds.* |
| Iterate over pairs | `for (auto [x, y] : pts)` | `for (p in pts)`<br>*No loop destructuring.* |
| Update each second field | `for (auto& [x, y] : pts)`<br>`    ++y;` | `for (i in 0..pts.length())`<br>`    pts.at(i)._2 += 1;` |
| First list iterator | `auto it = pts.begin();` | *No list iterators.* |
| Reverse iterators | `pts.rbegin()`<br>`pts.rend()` | *No reverse iterators.* |
| Fields through a valid pair iterator | `it->first`<br>`it->second` | *No list iterators.* |
| Iterate over map entries | `for (const auto& [k, v] : m)` | *No direct map iteration.* |
| Iterate over map keys in order | `for (auto k : views::keys(m))` | `for (k in m.keys())` |

## Arrays, lists and strings

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Fixed grid | `int grid[8][8]{};` | `var grid: i32[8][8];` |
| Fixed array | `int a[10];` | `var a: i32[10];` |
| Index a fixed array | `a[i]` | `a[i]` |
| Dynamic list | `vector<int> v;` | `var v: List[i32];` |
| Dynamic adjacency list | `vector<vector<int>> adj;` | `var adj: List[List[i32]];` |
| Append an empty vertex | `adj.emplace_back();` | `var edges: List[i32];`<br>`adj.push(move edges);` |
| Append an element | `v.push_back(x);` | `v.push(x);` |
| List length | `v.size()` | `v.length()` |
| Read a list element | `v[i]` | `v.at(i)` |
| Change a list element | `v[i] = x;` | `v.at(i) = x;` |
| Pop and return the last element | `int last = v.back();`<br>`v.pop_back();` | `let last = v.pop();` |
| Copy an owned list | `auto b = v;` | `var b = copy v;` |
| Clear a list | `v.clear();` | `v.clear();` |
| Read the last element | `v.back()` | `v.at(v.length() - 1)` |
| Reserve capacity | `v.reserve(n);` | `v.reserve(n);` |
| Fill a list at construction | `vector<int> dist(n, -1);` | *No fill constructor.* |
| Graph with N vertices (fixed) | `vector<int> adj[N];` | `var adj: List[i32][N];` |
| Add an edge | `adj[u].push_back(v);` | `adj[u].push(v);` |
| Owned string | `string s;` | `var s: String;` |
| String length | `s.size()` | `s.length()` |
| Append a string | `s += t;` | `s.append(&t);` |
| Find a substring | `s.find(t)` | *No String find method.* |
| Copy a substring | `s.substr(pos, len)` | *No String substring method.* |
| Format two values | `format("{} {}", a, b)` | `f"{a} {b}"` |
| Append a character | `s.push_back('a');` | `s.append('a');` |
| Index an owned string | `s[i]` | `s.at(i)` |
| Compare string views | `a < b` | `import exp.compare as cmp;`<br>`cmp.cmpStr(a, b)` |
| Borrow a string view | `string_view sv = s;` | `let sv = s.asSlice();` |

## Pointers and linked nodes

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Pointer helpers | — | `import core.containers as mem;`<br>`import exp.containers as ec;` |
| Linked node | `struct Node {`<br>`    int value;`<br>`    Node* next;`<br>`};` | `class Node {`<br>`    value: i32;`<br>`    next: ptr Node;`<br>`}` |
| Null link | `Node* nil = nullptr;` | `let nil = ec.pointers[Node].null();` |
| Start an empty list | `Node* head = nil;` | `var head = nil;` |
| Prepend a heap node | `head = new Node{x, head};` | `head = mem.boxAlloc[Node](Node(x, head));` |
| Test for a node | `head != nullptr` | `not ec.pointers[Node].isNull(head)` |
| Read through a pointer | `head->value` | `(*head).value` |
| Unlink and free the first node | `auto old = head;`<br>`head = old->next;`<br>`delete old;` | `let old = head;`<br>`head = (*old).next;`<br>`mem.boxFree[Node](old);` |
| Address of a local node | `Node* p = &n;` | `let p = ptrof n;` |
| Write through a pointer | `p->value = 7;` | `(*p).value = 7;` |
| Scope-owned node | `auto owner = make_unique<Node>(x, nil);` | `var owner: box Node = new Node(x, nil);` |

## Arithmetic and bits

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Sum a list | `accumulate(v.begin(), v.end(), 0LL)` | *No bundled sum.* |
| Minimum | `min(a, b)` | `import std.math as math;`<br>`math.min(a, b)` |
| Maximum | `max(a, b)` | `math.max(a, b)` |
| Absolute value | `abs(x)` | `math.abs(x)` |
| Greatest common divisor | `gcd(a, b)` | `math.impl.gcd[i64](a, b)` |
| Least common multiple | `lcm(a, b)` | `math.impl.lcm[i64](a, b)` |
| Modular inverse (coprime a, m) | *No standard modular inverse.* | `math.impl.mod_inverse[i64](a, m)` |
| Bézout coefficients | *No standard extended GCD.* | `math.impl.extended_euclid[i64](a, b)` |
| Exact binomial coefficient (i64) | *No standard binomial coefficient.* | `math.impl.comb[i64](n, k)` |
| Ordered selections of k from n | *No standard permutation count.* | `math.impl.perm[i64](n, k)` |
| Integer factorial | *No standard integer factorial.* | `math.impl.factorial[i64](n)` |
| Count set bits | `popcount(mask)` | *No bundled popcount.* |
| Mask with bit k set | `mask \| (1ULL << k)` | `mask \| (1u64 << (k as u64))` |

<div class="page-break"></div>

## Containers

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Import containers | — | `import exp.containers as ec;` |
| Stack | `stack<int> st;` | `var st: ec.Stack[i32];` |
| Push onto a stack | `st.push(x);` | `st.push(x);` |
| Peek at the top | `st.top()` | `st.top()` |
| Take the top | `auto x = st.top();`<br>`st.pop();` | `let x = st.pop();` |
| FIFO queue | `queue<int> q;` | `var q: ec.Queue[i32];` |
| Enqueue | `q.push(x);` | `q.push(x);` |
| Take the front item | `auto x = q.front();`<br>`q.pop();` | `let x = q.pop();` |
| Index a queue | *No std::queue subscript.* | `q.at(i)` |
| Inspect queue front | `q.front()` | `q.front()` |
| Check for empty | `q.empty()` | `q.isEmpty()` |
| Double-ended queue | `deque<int> d;` | `var d: ec.Deque[i32];` |
| Push at the front | `d.push_front(x);` | `d.pushFront(x);` |
| Push at the back | `d.push_back(x);` | `d.pushBack(x);` |
| Take the front | `auto x = d.front();`<br>`d.pop_front();` | `let x = d.popFront();` |
| Take the back | `auto x = d.back();`<br>`d.pop_back();` | `let x = d.popBack();` |
| Inspect the front | `d.front()` | `d.front()` |
| Inspect the back | `d.back()` | `d.back()` |
| Index a deque | `d[i]` | `d.at(i)` |
| Min heap | `priority_queue<int, vector<int>,`<br>`    greater<int>> h;` | `var h: ec.PriorityQueue[i32];` |
| Insert into a heap | `h.push(x);` | `h.push(x);` |
| Take the minimum | `auto x = h.top();`<br>`h.pop();` | `let x = h.pop();` |
| Peek at minimum | `h.top()` | `h.top()` |
| Heap comparator (smallest dist first) | `auto later = [](const State& a,`<br>`                const State& b) {`<br>`    return a.dist > b.dist;`<br>`};` | `fun cmp(b: const ref State) -> bool =`<br>`    dist < b.dist;`<br>*Method of State.* |
| Heap of records | `priority_queue<State, vector<State>,`<br>`    decltype(later)> pq;` | `var pq: ec.PriorityQueue[State];` |
| Max heap of integers | `priority_queue<int> h;` | *No built-in max heap.* |
| Ordered map | `map<int, int> m;` | `var m: ec.Map[i32, i32];` |
| Insert or replace | `m[k] = x;` | `m.insert(k, x);` |
| Increment with implicit insertion | `++m[k];` | *No map subscript.* |
| Map contains key | `m.contains(k)` | `m.contains(k)` |
| Read existing key | `m.at(k)` | `m.at(k)` |
| Erase a key | `m.erase(k);` | `m.remove(k);` |
| Copy values in key order | `views::values(m) \| ranges::to<vector>()` | `m.values()` |
| Hash map | `unordered_map<int, int> freq;` | *No bundled hash map.* |
| Ordered set | `set<int> seen;` | *No bundled set.* |
| Ordered multiset | `multiset<int> bag;` | *No bundled multiset.* |
| First multiset value above x | `auto it = bag.upper_bound(x);` | *No bundled multiset.* |
| Select predecessor (it ≠ begin) | `--it;`<br>`*it` | *No multiset iterators.* |
| Erase one occurrence (valid it) | `bag.erase(it);` | *No bundled multiset.* |
| Hash set | `unordered_set<int> seen;` | *No bundled hash set.* |

## Sorting and range algorithms

| Task | C++23 | duckc 0.3-alpha |
|---|---|---|
| Sort a list | `sort(v.begin(), v.end());` | `import exp.algorithms as alg;`<br>`alg.sort[i32](&v);` |
| Sort integers descending | `ranges::sort(v, greater<>{});` | *No descending integer sort.* |
| Stable sort | `stable_sort(v.begin(), v.end());` | `alg.sort[i32](&v);` |
| Comparator (score ↓, id ↑) | `auto before = [](const Item& a,`<br>`                 const Item& b) {`<br>`    if (a.score != b.score)`<br>`        return a.score > b.score;`<br>`    return a.id < b.id;`<br>`};` | `fun cmp(other: const ref Item) -> bool = {`<br>`    if (score != other.score)`<br>`        return score > other.score;`<br>`    return id < other.id;`<br>`}`<br>*Method of Item.* |
| Sort with that comparator | `sort(items.begin(), items.end(), before);` | `alg.sort[Item](&items);`<br>*No per-call comparator argument.* |
| Sort by one field (projection) | `ranges::sort(items, {}, &Item::score);` | *No per-call projection.* |
| Sort pairs lexicographically | `sort(pts.begin(), pts.end());` | *No built-in tuple ordering.* |
| Remove duplicates after sorting | `v.erase(unique(v.begin(), v.end()),`<br>`        v.end());` | *No bundled unique.* |
| Lower bound in a sorted list | `auto it = ranges::lower_bound(v, x);` | *No bundled lower bound.* |
| Upper bound in a sorted list | `auto it = ranges::upper_bound(v, x);` | *No bundled upper bound.* |
| Reverse a sequence | `ranges::reverse(v);` | *No bundled reverse.* |
| Next permutation | `next_permutation(v.begin(), v.end())` | *No bundled next permutation.* |
| Search an unsorted list | `ranges::find(v, x)` | *No bundled list search.* |
| Count a value | `ranges::count(v, x)` | *No bundled list count.* |
| Find a minimum element | `ranges::min_element(v)` | *No bundled min element.* |
| Fill an existing sequence | `ranges::fill(v, x);` | *No bundled fill.* |
| Fill with consecutive integers | `iota(v.begin(), v.end(), 0);` | *No bundled iota.* |
| Split at the kth element | `ranges::nth_element(v, v.begin() + k);` | *No bundled nth element.* |

<style>
@page { size: A4; margin: 6mm 8mm; }

body { margin: 0; font: 8pt/9pt "Clear Sans", sans-serif; color: #172233; }
h1 { font-size: 12pt; line-height: 14pt; margin: 0; }
h2 { font-size: 9pt; line-height: 11pt; margin: 4pt 0 1pt; color: #064f47; }
p { margin: 1pt 0; }
.page-break { break-before: page; }

table { width: 100%; table-layout: fixed; border-collapse: collapse; border-top: .6pt solid; border-bottom: .6pt solid; }
th, td { padding: 0 4pt; text-align: left; vertical-align: top; }
th:first-child, td:first-child { width: 23%; }
th:nth-child(2), td:nth-child(2) { width: 37%; }
thead { display: none; }
p + h2 + table thead, .page-break + h2 + table thead { display: table-header-group; }
tbody tr:nth-child(odd) { background: #edf3f8; }
tr { break-inside: avoid; }
code { font: 7.5pt/1 Hack, monospace; white-space: pre-wrap; }
em, em code { color: #4d5672; font-style: italic; }
</style>
