// See README for generating fast_public.cpp from the external counting program.
#include "fast_public.cpp"

int main() {
    Counts counts(321);
    for (int m=1; m<=321; ++m) {
        const auto total = counts.count(m);
        std::int64_t signed_total = total;
        for (int b=1; b<m; ++b) {
            std::int64_t v = counts.count(m,counts.insert(b,0));
            signed_total += (b%2 ? -v : v);
        }
        std::cout << m << '\t' << total << '\t' << signed_total << '\n';
    }
}
