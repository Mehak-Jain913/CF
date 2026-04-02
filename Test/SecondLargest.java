public class SecondLargest {
    public static void main(String[] args){
        int [] numbers = {3, 5, 7, 2, 8, 6};

        // int largest = Integer.MIN_VALUE;
        // int secondLargest = Integer.MIN_VALUE;
        // for(int number : numbers){
        //     if(number > largest){
        //         secondLargest = largest;
        //         largest = number;
        //     } else if(number > secondLargest && number != largest){
        //         secondLargest = number;
        //     }
        // }
        // System.out.println("The second largest number is: " + secondLargest);

        Integer largest = null;
        Integer secondLargest = null;
        for(int i=0;i<numbers.length;i++){
            if(largest==null || numbers[i]>largest){
                secondLargest =largest;
                largest = numbers[i];
            }else if ((numbers[i]>secondLargest || secondLargest==null) && numbers[i]!=largest){
                secondLargest = numbers[i];
            }
        }
        System.out.println("The second largest number is: " + secondLargest);
    }
}

//Java cannot compare int with Integer null.
/*
Integer is not the same as int.

int is a primitive type → cannot store null.

Integer is a wrapper class → can store:
a number
or null  
 */

//largest is a reference to an Integer object ->Integer largest = null;