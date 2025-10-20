import 'dart:io';
import 'dart:math';

void main() {
  // Baca input
  List<String> input = stdin.readLineSync()!.trim().split(' ');
  int N = int.parse(input[0]);
  int M = int.parse(input[1]);

  // Baca tinggi pohon
  List<int> heights = stdin
      .readLineSync()!
      .trim()
      .split(' ')
      .map(int.parse)
      .toList();

  print(findMaxCutHeight(heights, M));
}

int findMaxCutHeight(List<int> heights, int M) {
  int lo = 0;
  int hi = heights.reduce(max);
  int ans = -1;

  // Cek apakah bahkan semua kayu tidak cukup
  int totalWood = heights.fold(0, (sum, h) => sum + h);
  if (totalWood < M) return -1;

  while (lo <= hi) {
    int mid = (lo + hi) ~/ 2;
    int total = 0;

    for (int h in heights) {
      if (h > mid) {
        total += (h - mid);
        if (total >= M) break; // optimasi
      }
    }

    if (total >= M) {
      ans = mid; // batas valid
      lo = mid + 1; // coba cari batas lebih tinggi
    } else {
      hi = mid - 1;
    }
  }

  return ans;
}
