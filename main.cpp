/*---------------------------------------/
411262087 陳柏安
411262166 呂明勳
411262544 劉嘉洺
411262635 陳霆安
/---------------------------------------*/
#include <iostream>
#include <cstring>
#include <cctype>

using namespace std;
//第一種加密:數字的部分減二，低於2的加8。
//字母的部分 使用ascii code +2
string encoding1(string s){
    string a = s;
    for(int i=0;i<s.size();i++){
        if(isdigit(s[i])){
            if(s[i]>='2'){
                a[i] = s[i]-2;
            }
            else {
              a[i] = s[i]+8;
            }
        }
        else{
            a[i] = s[i]+2;
        }
    }
    return a;
}
//第二種加密:數字部分使用ascii code -10
//字母的部分是大小寫轉換
string encoding2(string s){
    string a = s;
    for(int i=0;i<s.size();i++){
        if(isdigit(s[i])){
            a[i] = s[i]-10;
        }
        else {
            if(islower(s[i])){
                a[i] = s[i] - 32;
            }
            else {
                a[i] = s[i] + 32;
            }
        }
    }
    return a;
}
//第三種加密:基數，偶數位互換0/2 3/5 6/8
string encoding3(string s){
    string a = s;
    for(int i=0;i<s.size()-2;i+=3){
        a[i] = s[i+2];
        a[i+2] = s[i];
    }
    return a;
}
//第四種加密：字串前後顛倒
string encoding4(string s){
    string a = s;
    for(int i=0;i<s.size()/2;i++){
        a[i]=a[s.size()-i-1];
        a[s.size()-i-1]=s[i];
    }
    return a;
}
//第一種解密：數字部分加二，大於八的部分減八。
//字母部分bitwise rotate右移2
string decoding1(string s){
    string a = s;
    for(int i=0;i<s.size();i++){
        if(isdigit(s[i])){
            if(s[i]>='8'){
                a[i] = s[i]-8;
            }
            else {
                a[i] = s[i]+2;
            }
        }
        else{
            a[i] = s[i]-2;
        }
    }
    return a;
}
//第二種解密：因為數字部分不見了，所以改成判斷字母
//字母部分大小寫轉換，剩下的字元ascii code+10
string decoding2(string s){
    string a = s;
    for(int i=0;i<s.size();i++){
        if(isalpha(s[i])){
            if(islower(s[i])){
                a[i] = s[i] - 32;
            }
            else {
                a[i] = s[i] + 32;
            }
        }
        else {
            a[i] = s[i]+10;
        }
    }
    return a;
}
//第三種解密：基偶數再次互換0/2 3/5 6/8
string decoding3(string s){
    string a = s;
    for(int i=0;i<s.size()-2;i+=3){
        a[i] = s[i+2];
        a[i+2] = s[i];
    }
    return a;
}
//第四種解密：字串前後顛倒
string decoding4(string s){
    string a = s;
    for(int i=0;i<s.size()/2;i++){
        a[i]=a[s.size()-i-1];
        a[s.size()-i-1]=s[i];
    }
    return a;
}
//輸出加密字串
void printstring(string s){
    cout <<"加密完的字串為: "<< s << endl;
}
int main()
{
    string arr,out;
    int choice,method;
    cout<<"請輸入想要的操作(1.加密 2.解密 3.離開): ";
    //選擇要做的操作，假如不在選項內，則會讓你一直重新輸入
    while(cin>>choice){
        if(choice==1){
            cout<<"輸入字串: ";
            cin>>arr;
            cout<<"選擇加密方式:";
            //選擇加密方式，假如不在選項內，則會讓你一直重新輸入
            while(cin>>method){
                if(method==1){
                    out = encoding1(arr);
                    break;
                }
                else if(method==2){
                    out = encoding2(arr);
                    break;
                }
                else if(method==3){
                    out = encoding3(arr);
                    break;
                }
                else if(method==4){
                    out = encoding4(arr);
                    break;
                }
                else {
                    cout<<"請輸入有效數字: ";
                }
            }
            //輸出加密後的字串
            printstring(out);
        }
        else if(choice==2){
            cout<<"輸入字串: ";
            cin>>arr;
            cout<<"選擇解密方式:";
          //選擇解密方式，假如不在選項內，則會讓你一直重新輸入
            while(cin>>method){
                if(method==1){
                    out = decoding1(arr);
                    break;
                }
                else if(method==2){
                    out = decoding2(arr);
                    break;
                }
                else if(method==3){
                    out = decoding3(arr);
                    break;
                }
                else if(method==4){
                    out = decoding4(arr);
                    break;
                }
                else {
                    cout<<"請輸入有效數字: ";
                }
            }
            //輸出解密後的字串
            printstring(out);
        }
        else if(choice==3){
            break;
        }
        else {
            cout<<"請輸入有效數字: ";
        }
        cout<<"請輸入想要的操作(1.加密 2.解密 3.離開): ";
    }
}

