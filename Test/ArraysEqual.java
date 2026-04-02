public class ArraysEqual {
    public static void main(String[] args){
        int[] array1 = {1, 2, 3, 4, 5};
        int[] array2 = {1, 2, 3, 4, 5};

        boolean areEqual = true;
        if(array1.length != array2.length){
            areEqual = false;
        } else {
            for(int i = 0; i < array1.length; i++){
                if(array1[i] != array2[i]){
                    areEqual = false;
                    break;
                }
            }
        }

        if(areEqual){
            System.out.println("The arrays are equal.");
        } else {
            System.out.println("The arrays are not equal.");
        }
    }
}
