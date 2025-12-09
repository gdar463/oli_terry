#include <fstream>
#include <iostream>

using namespace std;

int main() {
  // decommenta le due righe seguenti se vuoi leggere/scrivere da file
  ifstream cin("download_input_4.txt");
  ofstream cout("output.txt");

  int T;
  cin >> T;
  for (int test = 1; test <= T; ++test) {
    int N, F, C;
    cin >> N >> F >> C;

    int nf = N / (double)F;
    int nc = (N - (nf * F)) / (double)C;

    cout << "Case #" << test << ": ";
    cout << nf << " " << nc << endl;
  }

  return 0;
}
