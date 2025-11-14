# Jennifer Selgrath
# NOAA CINMS & CMSF
#
# GOAL: driver file analyses related to calculating driving and transit times to beach access points, parking, and piers and jetties, and ferries
# added picnic and bbq areas, and lifeguards

# guide to acronyms ----
# PAP = public access point
# PAM = public amenities
# PPK = public parking
# CO  = county
# PAJ  = piers and jetties

# 1/4 mile ~ 400m - reference for sanctuaries: https://docs.google.com/presentation/d/1ukYloPXP8WHzSPttNQEFxkRnsXGQgOSKSozgiXaqHAA/edit?usp=sharing
# access point data from CSUCI - see mec_analysis for initial file processing to support route analysis in ArcPro
# this project analyses the ArcPro route analysis

# --------------------------------------------------
# USING OUTPUT FROM ARCPRO NEAREST FACILITY MODELS --

# note - split models into three parts for nearest facility analysis, joined output in ArcPro using merge
# --------------------------------------------------

#======================================================
library(tidyverse); library(dplyr); library(sf); library(ggplot2); library(lubridate) 
library(sp); 

#======================================================
remove(list=ls())
setwd("C:/Users/jennifer.selgrath/Documents/research/R_projects/mec_travel")


# split Zip-access_point codes from ArcPro calculation into two columns
source("./bin/mpa_zip_driving_split_Name.R")
# input:  ./gis/mpa_zip_driving/mpa_zipcode_driving.gpkg
# output: ./gis/mpa_zip_driving/mpa_zipcode_driving2.gpkg



# split names of outputs
source("./bin/routes_split_names.R")




# -------------------------------------------------
# SUMMARIZE TRAVEL TIME AND DISTANCE 
#-------------------------------------------------
# checking unmatched zip codes
source("./bin/zip_code_checking_unmatched.R")
# input:  ./data/network_analyses_20240503/zipcode/all_access_zipcode_driving.txt
#         ./data/network_analysis_20240909_FINAL/zipcode/all_access/all_access_zipcode_driving.gpkg
#         ./data/California_Zip_Codes/california_zip_codes/California_Zip_Codes.gpkg
# output: ./data/California_Zip_Codes/california_zip_codes/California_Zip_Codes_matched.shp
#         ./data/California_Zip_Codes/california_zip_codes/California_Zip_Codes_unmatched_all.csv

# Calcuate time: distance relationhip for Table 1
# Also check errors in  zip codes with MPA and NMS runs
source("./bin/travel_clean_id_missing.R")
# input:    ./data/network_analysis_20240909_FINAL/zipcode/all_access/all_access_zipcode_driving.gpkg
#           ./data/network_analysis_20240909_FINAL/zipcode/mpa_ferry/shapefile/main_zipcode_mpa_f_driving.shp
#           ./data/network_analysis_20240909_FINAL/zipcode/nms_ferry_new_ch/shapefile/main_nms_ch_ferry_zipcode_driving.shp
#           ./data/network_analyses_20240503/zipcode/piers_jetties_zip_code_driving_routes_attribute_table.csv
# output: ./results/network_analysis_mpa_nms_missing.csv
#           ./results/network_analysis_all_access_FINAL.csv
#           ./results/network_analysis_mpa_some_missing.csv
#           ./results/network_analysis_nms_some_missing.csv
#           ./results/network_analysis_piers_jetties_FINAL.csv # does not have id codes (d4d does, but missing some)


# in the last code, some sip codes were missing from MPA and NMS analyses. this makes a file to ID them. 
source("./bin/missing_from_final_analysis.R")
# input:    ./results/network_analysis_mpa_nms_missing.csv
#           ./data/California_Zip_Codes/california_zip_codes/california_zip_codes.gpkg",layer="California_Zip_Codes"
# output:   ./gis/California_Zip_Codes_missing.shp


# merge missing IDs with data from older run
source("./bin/missing_from_final_analysis_merge_with_data.R")
# input:  ./results/California_Zip_Codes_matched.csv
#         ./gis/California_Zip_Codes_missing_edited.shp
#         ./data/network_analyses_20240503/zipcode/all_access_zipcode_driving.txt
#         ./data/network_analyses_20240503/zipcode/ferry_zipcode_driving.txt
#         ./data/network_analyses_20240503/zipcode/mpa_zipcode_driving.txt
#         ./data/network_analyses_20240503/zipcode/nms_zipcode_driving.txt
#           ./results/network_analysis_mpa_some_missing.csv
#           ./results/network_analysis_nms_some_missing.csv
# output:   ./results/network_analysis_mpa_FINAL.csv
#         ./results/network_analysis_mpa_almost_FINAL.csv  # some ferries go to catalina island express so need to reclac those.

# summarize final data
source("./bin/travel_stats_time_dist.R")



# summarize travel time/distances for state and public access points (paps)
source("./bin/travel_summarize.R")
# input:  ./data/network_analysis_20240909_FINAL/zipcode/all_access/all_access_zipcode_driving.gpkg
# output: ./results/all_access_zipcode_driving2.csv #cleaned version of file
#         ./doc/all_access_zipcode_state_sum.csv
#         ./results/all_access_zipcode_pap_all.csv
#         ./doc/all_access_zipcode_pap_sum.csv

# summarize travel time/distances for mpas
source("./bin/travel_summarize_mpas.R")
# input:  ./data/network_analysis_20240909_FINAL/zipcode/mpa_ferry/shapefile/main_zipcode_mpa_f_driving.shp
# output: ./results/nms_zipcode_driving2.csv #cleaned version of file
#         ./doc/nms_zipcode_state_sum.csv
#         ./results/nms_zipcode_pap_all.csv
#         ./doc/nms_zipcode_pap_sum.csv

# summarize travel time/distances for nms
source("./bin/travel_summarize_nms.R")
# input:  ./data/network_analysis_20240909_FINAL/zipcode/nms_ferry_new_ch/shapefile/main_nms_ch_ferry_zipcode_driving.shp
# output: ./results/mpas_zipcode_driving2.csv #cleaned version of file
#         ./doc/mpas_zipcode_state_sum.csv
#         ./results/mpas_zipcode_pap_all.csv
#         ./doc/mpas_zipcode_pap_sum.csv

# summarize travel time/distances for piers and jetties
source("./bin/travel_summarize_piers.R")
# input:  ./data/network_analyses_20240503/zipcode/piers_jetties_zip_code_driving_routes_attribute_table.csv
# output: ./results/piers_zipcode_driving2.csv #cleaned version of file
#         ./doc/piers_zipcode_state_sum.csv
#         ./results/piers_zipcode_pap_all.csv
#         ./doc/piers_zipcode_pap_sum.csv


# join all summary stats
source("./bin/travel_summarize_join.R")  # in process
# input:     ./doc/all_access_zipcode_state_sum.csv
#            ./doc/all_access_zipcode_pap_sum.csv
#            ./doc/mpa_zipcode_state_sum.csv
#            ./doc/mpa_zipcode_pap_sum.csv
#            ./doc/nms_zipcode_state_sum.csv
#            ./doc/nms_zipcode_pap_sum.csv
#            ./doc/piers_zipcode_state_sum.csv
#            ./doc/piers_zipcode_pap_sum.csv
# output:    ./doc/summaries_state.csv
#            ./doc/summaries_access_point.csv






# graphs of travel time
source("./bin/travel_graph.R")
# input:  
# output:

# graphs of travel time to MPAs
source("./bin/travel_graph_mpa.R")
# input:  
# output:

# graphs of travel time to NMS
source("./bin/travel_graph_nms.R")
# input:  
# output:


# graphs of travel time
source("./bin/travel_graph_piers.R")
# input:  ./results/piers.csv
#         ./results/piers_zipcode_driving2.csv
#         ./doc/piers_zipcode_state_sum.csv
#         ./results/piers_zipcode_pap_all.csv
#         ./doc/piers_zipcode_pap_sum.csv
# output: ./doc/pier_state_time_km.tiff
#         ./doc/pier_time_km.tiff
#         ./doc/pier_zip_count_name.tiff
#         ./doc/pier_zip_count_county.tiff
#         ./doc/piers_zip_countno_label.tiff






# make honeycomb / hexagon file
source("./bin/hex_polygon")


# exlpore cal enviroscreen data
source("./bin/calenviroscreen.R")
#         
#         
#         
#         
#         
#         