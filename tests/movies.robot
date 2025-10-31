*** Settings ***
Resource    ../resources/methods/test_methods.robot
Variables    ../resources/data/test_data.py
Suite Setup    Run Keywords    Set Parent Directory    AND    Create Web Service Session    ${session_name}    ${base_url}
Suite Teardown    Run Keywords    Delete All Sessions


*** Test Cases ***
TC001
    [Documentation]    Filter by category - popular
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_001_schema}
    Compare JSON    ${parent_dir_path}${tc_001_json}    ${response.json()}
	
TC002
    [Documentation]    Filter by category - trending
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=vote_count.desc&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_002_schema}
    Compare JSON    ${parent_dir_path}${tc_002_json}    ${response.json()}
	
TC003
    [Documentation]    Filter by category - newest
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=release_date.desc&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_003_schema}
    Compare JSON    ${parent_dir_path}${tc_003_json}    ${response.json()}
	
TC004
    [Documentation]    Filter by category - top-rated
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=vote_average.desc&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_004_schema}
    Compare JSON    ${parent_dir_path}${tc_004_json}    ${response.json()}
	
TC005
    [Documentation]    Invalid category value
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=unknown&api_key=add494e96808c55b3ee7f940c9d5e5b6    400
    Compare JSON    ${parent_dir_path}${tc_005_json}    ${response.json()}
	
TC006
    [Documentation]    Filter by title (exact match)
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=AFTERBURN&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_006_schema}
    Compare JSON    ${parent_dir_path}${tc_006_json}    ${response.json()}
	
TC007
    [Documentation]    Filter by title (partial match)
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=AFTER&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_007_schema}
    Compare JSON    ${parent_dir_path}${tc_007_json}    ${response.json()}
	
TC008
    [Documentation]    Filter by type (Movies)
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_008_schema}
    Compare JSON    ${parent_dir_path}${tc_008_json}    ${response.json()}
	
TC009
    [Documentation]    Filter by type (TV Shows)
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /tv/top_rated?api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_009_schema}
    Compare JSON    ${parent_dir_path}${tc_009_json}    ${response.json()}
	
TC010
    [Documentation]    Invalid type
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /series/top_rated?api_key=add494e96808c55b3ee7f940c9d5e5b6    404
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_010_schema}
    Compare JSON    ${parent_dir_path}${tc_010_json}    ${response.json()}
	
TC011
    [Documentation]    Filter by year
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?release_date.gte=1900-01-01&release_date.lte=2025-12-31&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_011_schema}
    Compare JSON    ${parent_dir_path}${tc_011_json}    ${response.json()}
	
TC012
    [Documentation]   Invalid year format
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?release_date.gte=abc&release_date.lte=cfg&api_key=add494e96808c55b3ee7f940c9d5e5b6    400
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_012_schema}
    Compare JSON    ${parent_dir_path}${tc_012_json}    ${response.json()}
	
TC013
    [Documentation]    Filter by minimum rating
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?vote_average.gte=0.5&vote_average.lte=5&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_013_schema}
    Compare JSON    ${parent_dir_path}${tc_013_json}    ${response.json()}
	
TC014
    [Documentation]    Invalid rating value
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?vote_average.gte=abc&vote_average.lte=abv&api_key=add494e96808c55b3ee7f940c9d5e5b6    400
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_014_schema}
    Compare JSON    ${parent_dir_path}${tc_014_json}    ${response.json()}
	
TC015
    [Documentation]    Filter by genre
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?with_genres=12&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_015_schema}
    Compare JSON    ${parent_dir_path}${tc_015_json}    ${response.json()}
	
TC016
    [Documentation]    Multiple filters combined
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?with_genres=12,35&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_016_schema}
    Compare JSON    ${parent_dir_path}${tc_016_json}    ${response.json()}
	
TC017
    [Documentation]    Category + Type + Year combo
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&release_date.gte=1900-01-01&release_date.lte=2025-12-31&vote_average.gte=0&vote_average.lte=5&page=1&with_genres=12,35&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_017_schema}
    Compare JSON    ${parent_dir_path}${tc_017_json}    ${response.json()}
	
TC018
    [Documentation]    Pagination - first page
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&release_date.gte=1900-01-01&release_date.lte=2025-12-31&vote_average.gte=0&vote_average.lte=5&page=1&with_genres=28&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_001_schema}
    Compare JSON    ${parent_dir_path}${tc_001_json}    ${response.json()}
	
TC019
    [Documentation]    Pagination - middle page
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&release_date.gte=1900-01-01&release_date.lte=2025-12-31&vote_average.gte=0&vote_average.lte=5&api_key=add494e96808c55b3ee7f940c9d5e5b6&page=624&with_genres=28
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_019_schema}
    Compare JSON    ${parent_dir_path}${tc_019_json}    ${response.json()}
	
TC020
    [Documentation]    Pagination - last page
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&release_date.gte=1900-01-01&release_date.lte=2025-12-31&vote_average.gte=0&vote_average.lte=5&api_key=add494e96808c55b3ee7f940c9d5e5b6&page=1249&with_genres=28
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_020_schema}
    Compare JSON    ${parent_dir_path}${tc_020_json}    ${response.json()}
	
TC021
    [Documentation]    Invalid page
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?page=0&api_key=add494e96808c55b3ee7f940c9d5e5b6    400
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_021_schema}
    Compare JSON    ${parent_dir_path}${tc_021_json}    ${response.json()}
	
TC022
    [Documentation]    Invalid Year (Empty result set)
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /discover/movie?sort_by=popularity.desc&release_date.gte=2025-01-01&release_date.lte=2024-12-31&vote_average.gte=0&vote_average.lte=5&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_022_schema}
    Compare JSON    ${parent_dir_path}${tc_022_json}    ${response.json()}
	
TC023
    [Documentation]    Case-insensitive search
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=AfterBurn&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_023_schema}
    Compare JSON    ${parent_dir_path}${tc_023_json}    ${response.json()}
	
TC024
    [Documentation]    Special characters in title
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=$&page=1&api_key=add494e96808c55b3ee7f940c9d5e5b6
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_024_schema}
    Compare JSON    ${parent_dir_path}${tc_024_json}    ${response.json()}
	
TC025
    [Documentation]    Without Authentication
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=AFTERBURN    401
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_025_schema}
    Compare JSON    ${parent_dir_path}${tc_025_json}    ${response.json()}
	
TC026
    [Documentation]    Invalid Authentication
    [Tags]    Movies
    ${response}    Send Get Request    ${session_name}    /search/movie?query=AFTERBURN&api_key=add494e96808c55b3ee7f940c9d5e5b    401
    Compare Schema    ${response.json()}    ${parent_dir_path}${tc_026_schema}
    Compare JSON    ${parent_dir_path}${tc_026_json}    ${response.json()}