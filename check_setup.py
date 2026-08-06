import pandas as pd
data = {
    "Name" : ["Soumyadip","Sonu"],
    "Age"  : [19,18],
    "Address" : ["Hadipur","Berachampa"]
}
df = pd.DataFrame(data)
df.index = df.index+1
print(df)