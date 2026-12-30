class Solution {
public:
    vector<int> getRow(int rowIndex) {
    vector<vector<int>>result(rowIndex+1);
    vector<int>v={1};
    result[0]=v;
    for(int i=1;i<=rowIndex;i++){
    vector<int>temp;
    int n = result[i-1].size();
    for(int j=-1;j<n;j++){
    int first=j;
    int second=j+1;
    int sum=0;
    if(first>=0 && first<result[i-1].size()) sum+=result[i-1][first]; 
    if(second>=0 && second<result[i-1].size()) sum+=result[i-1][second];
    temp.push_back(sum);   
    }
    result[i]=temp;    
    }
    return result[rowIndex];     
    }
};