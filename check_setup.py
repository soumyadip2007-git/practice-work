import pandas as pd
data = {
    "Name" : ["Soumyadip","Sonu","Sona"],
    "Age"  : [19,18,17],
    "Address" : ["Hadipur","Berachampa","Kalitala"]
}
df = pd.DataFrame(data)
df.index = df.index+1
print(df)