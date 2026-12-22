# 1. Import Libraries

import pandas as pd
import glob

# 2. Read All Excel Files

import glob

files = glob.glob(r"C:\Users\LENOVO\Desktop\bluestock projects\all-india-villages-master-list-excel\all updated dataset\*.xls") \
      + glob.glob(r"C:\Users\LENOVO\Desktop\bluestock projects\all-india-villages-master-list-excel\all updated dataset\*.xlsx")

print(files)

# 3. Data Cleaning & Processing

all_data = []

for file in files:
    print(f"Processing: {file}")
    
    df = pd.read_excel(file)
    
    # Handle different column structures
    if df.shape[1] == 6:
        print(f"Fixing 6-column file: {file}")
        
        df.columns = [
            "state_code", "state_name",
            "district_code", "district_name",
            "sub_district_name", "village_name"
        ]
        
        # missing columns add
        df["sub_district_code"] = None
        df["village_code"] = None
        
        
        df = df[
    [
        "state_code", "state_name",
        "district_code", "district_name",
        "sub_district_code", "sub_district_name",
        "village_code", "village_name"
    ]
]
    
    # Handle different column structures
    elif df.shape[1] >= 8:
        df = df.iloc[:, :8]
        
        df.columns = [
            "state_code", "state_name",
            "district_code", "district_name",
            "sub_district_code", "sub_district_name",
            "village_code", "village_name"
        ]
    
    else:
        print(f"Skipped (unexpected format): {file}")
        continue
    
    # common cleaning
    df = df[df["village_code"] != 0]
    
    df["village_name"] = df["village_name"].astype(str)
    df["village_name"] = df["village_name"].str.replace(r"\(.*\)", "", regex=True).str.strip()
    
    all_data.append(df)

# 4. Merge All Files
final_df = pd.concat(all_data, ignore_index=True)

# 5. Some common cleaning

final_df = final_df[
    final_df["state_name"].notna()
]
final_df = final_df[
    final_df["state_name"].astype(str).str.isalpha() |
    final_df["state_name"].astype(str).str.contains(" ")
]
final_df = final_df.drop_duplicates()
final_df = final_df.dropna()
final_df = final_df[final_df["village_name"] != ""]

# 6. Export Clean Data

final_df.to_csv("india_master_data.csv", index=False)

# 7. Once cross check

import pandas as pd

final_df = pd.read_csv("india_master_data.csv")
print(final_df)

# 8. Change data type

cols = [
    "state_code",
    "district_code",
    "sub_district_code",
    "village_code"
]

for col in cols:
    final_df[col] = final_df[col].astype("Int64")

# 9. Export & final save

final_df.to_csv(r"C:\Users\LENOVO\Desktop\india_master_data_v2.csv", index=False)