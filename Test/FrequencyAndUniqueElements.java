public class FrequencyAndUniqueElements {

    public static int frequency(int[] arr) {
        int sum = 0;
        boolean[] visited = new boolean[arr.length];
        for (int i = 0; i < arr.length; i++) {
            if (visited[i]) {
                continue;
            }
            int count = 1;
            for (int j = i + 1; j < arr.length; j++) {
                if (arr[i] == arr[j]) {
                    visited[j] = true;
                    count++;
                }
            }
            System.out.println("The Frequency of " + arr[i] + " is " + count);
            if (count > 1) {
                sum = sum + count + 1 - count;
            } else {
                sum = sum + count;
            }
        }
        return sum;
    }

    public static void uniqueElements(int[] arr) {
        System.out.println("The Unique Elements are: ");
        boolean[] visited = new boolean[arr.length];
        for (int i = 0; i < arr.length; i++) {
            if (visited[i]) {
                continue;
            }
            int count = 1;
            for (int j = i + 1; j < arr.length; j++) {
                if (arr[i] == arr[j]) {
                    visited[j] = true;
                    count++;
                }
            }
            if (count == 1) {
                System.out.println(arr[i]);
            }
        }
    }

    public static void allElementsWithoutRepeatArray(int[] arr) {
        int sum = frequency(arr);
        System.out.println("Total number of elements without repeat: " + sum);
        int[] result = new int[sum];
        boolean[] visited = new boolean[arr.length];
        int index = 0;
        for (int i = 0; i < arr.length; i++) {
            if (visited[i]) {
                continue;
            } else if (visited[i] == false) {
                result[index] = arr[i];
                index++;
            }
            for (int j = i + 1; j < arr.length; j++) {
                if (arr[i] == arr[j]) {
                    visited[j] = true;
                }
            }
        }
        System.out.println("Array of all elements without repeat:");
        for (int i = 0; i < result.length; i++) {
            System.out.print(result[i] + " ");
        }
    }

    public static void main(String[] args) {
        int[] arr = { 4, 5, 6, 7, 4, 5, 8, 9, 4 };
        frequency(arr);
        uniqueElements(arr);
        allElementsWithoutRepeatArray(arr);
    }
}
