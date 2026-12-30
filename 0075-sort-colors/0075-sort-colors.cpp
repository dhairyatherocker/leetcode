class Solution {
public:
    void sortColors(vector<int>& nums) {
    int i=0;
    int j=nums.size()-1;
    int mover=0;
    while(j>=0 && mover<=j){
    if(nums[mover]==2){
    swap(nums[mover],nums[j]);
    j--;    
    }
    else if(nums[mover]==0){
    swap(nums[mover],nums[i]);
    mover++;
    i++;    
    }
    else mover++;    
    }
    return;    
    }
};