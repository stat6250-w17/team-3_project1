*******************************************************************************;
* Jenner compatibility bundle -- adapted from
* STAT6250-01_w17-team-3_project1_data_preparation.sas
*
* Dataset Name: 3-Year Average Academic Performance Index (API) Data File.
* Experimental Units: California public K-12 schools
* Data Source: http://www3.cde.ca.gov/researchfiles/api/14avgtx.zip
*   (published by the California Department of Education -- the repo committed
*   a converted 14avgtx.xls copy of this same public file)
* Data Dictionary: http://www.cde.ca.gov/ta/ac/ap/reclayoutApiAvg.asp
*
* The original script pulls 14avgtx.xls over PROC HTTP from a since-dead
* filebin.ca mirror and imports it with PROC IMPORT (dbms=xls). Neither the
* live network fetch nor XLS import are reproducible in an isolated bundle,
* so this version replaces just that acquisition step with a small sample of
* real rows (school/district/county names and API scores) drawn directly
* from the repo own committed 14avgtx.xls file, inlined as DATALINES. The
* RETAIN/KEEP shape of api_analytic_file and every downstream analysis
* script are otherwise untouched.
*******************************************************************************;

data api_raw;
    length CNAME $ 30 DNAME $ 32 SNAME $ 60 CHARTER $ 1;
    infile datalines dsd dlm='|' missover;
    input CNAME $ DNAME $ SNAME $ CHARTER $
          NUM11 API11 NUM12 API12 NUM13 API13
          AA_API11 AA_API12 AA_API13
          AS_API13 WH_API13 HI_API13
          SD_NUM11 SD_NUM12 SD_NUM13;
    datalines;
"Alameda"|"Alameda County Office of Educa"|"FAME Public Charter"|"D"|986|777|1020|769|918|781|735|712|738|872|757|736|218|422|448
"Alameda"|"Alameda County Office of Educa"|"Envision Academy for Arts & Technology"|"D"|200|643|221|605|226|669|620|568|635|.|672|696|150|167|180
"Alpine"|"Alpine County Unified"|"Diamond Valley Elementary"|""|48|823|58|795|61|805|.|.|.|.|868|.|27|33|33
"Amador"|"Amador County Office of Educat"|"County Community"|""|74|597|68|593|95|656|.|.|.|.|707|609|44|49|67
"Amador"|"Amador County Office of Educat"|"Amador County Special Education"|""|122|484|119|483|112|524|.|.|.|.|515|534|78|86|78
"Butte"|"Butte County Office of Educati"|"CORE Butte Charter"|"D"|345|785|356|786|399|774|.|.|.|.|786|721|143|124|211
"Butte"|"Butte County Office of Educati"|"Learning Community Charter"|"Y"|236|732|234|711|209|729|.|.|.|.|743|705|156|154|139
"Calaveras"|"Calaveras County Office of Edu"|"Calaveras River Academy"|""|32|478|31|498|23|543|.|.|.|.|561|.|23|28|20
"Calaveras"|"Calaveras County Office of Edu"|"Mountain Oaks"|"Y"|247|723|260|708|292|756|.|.|.|.|756|726|88|111|147
"Colusa"|"Colusa Unified"|"Colusa Alternative Home"|""|42|605|32|605|34|627|.|.|.|.|736|575|11|10|9
"Colusa"|"Colusa Unified"|"Colusa High"|""|257|737|241|723|242|749|.|.|.|.|829|712|169|147|162
"Contra Costa"|"Contra Costa County Office of"|"Far East County Programs"|""|43|749|47|780|30|789|.|.|.|.|846|.|21|22|16
"Contra Costa"|"Contra Costa County Office of"|"Central County Special Education Program"|""|43|821|41|740|38|718|.|.|.|.|731|.|12|8|3
"Del Norte"|"Del Norte County Office of Edu"|"Klamath River Early College of the Redwo"|"D"|22|610|16|646|47|659|.|.|.|.|695|.|19|14|25
"Del Norte"|"Del Norte County Office of Edu"|"Uncharted Shores Academy"|"D"|84|633|78|702|63|696|.|.|.|.|737|.|68|41|25
"El Dorado"|"El Dorado County Office of Edu"|"Charter Community School Home Study Acad"|"Y"|367|770|326|703|334|715|.|.|.|.|749|604|83|94|128
"El Dorado"|"El Dorado County Office of Edu"|"Rite of Passage"|"Y"|30|668|54|459|41|588|.|395|.|.|.|587|30|51|40
"Fresno"|"Fresno County Office of Educat"|"Crescent View West Charter"|"D"|96|725|85|710|92|626|.|.|.|.|653|599|82|66|72
"Fresno"|"Fresno County Office of Educat"|"Hume Lake Charter"|"D"|25|874|31|841|45|845|.|.|.|.|846|.|10|9|34
"Glenn"|"Glenn County Office of Educati"|"William Finch"|"Y"|99|756|57|687|65|719|.|.|.|.|751|580|41|33|34
"Glenn"|"Glenn County Office of Educati"|"Glenn County Special Education"|""|31|635|28|701|34|613|.|.|.|.|472|689|19|18|24
"Humboldt"|"Humboldt County Office of Educ"|"Eel River Community"|""|16|516|18|492|39|391|.|.|.|.|393|.|16|18|31
"Humboldt"|"Humboldt County Office of Educ"|"Eureka Community"|""|68|487|59|477|54|504|.|.|.|.|524|.|68|58|50
"Imperial"|"Imperial County Office of Educ"|"Imperial County Juvenile Hall/Community"|""|143|412|112|411|91|418|.|.|.|.|.|414|85|80|68
"Imperial"|"Imperial County Office of Educ"|"Imperial County Special Education"|""|177|818|168|840|181|826|.|.|.|.|.|826|177|168|142
"Inyo"|"Inyo County Office of Educatio"|"YouthBuild Charter School of California"|"Y"|47|618|36|688|45|609|592|.|.|.|.|566|29|36|37
"Inyo"|"Big Pine Unified"|"Big Pine High"|""|31|703|26|638|23|559|.|.|.|.|691|.|21|16|20
"Kern"|"Kern County Office of Educatio"|"Paramount Academy"|"D"|344|654|458|657|476|717|.|.|.|.|750|709|283|346|432
"Kern"|"Kern County Office of Educatio"|"Kern County Juvenile Court"|""|15|601|41|539|42|467|.|.|.|.|.|436|15|41|42
"Kings"|"Kings County Office of Educati"|"Kings County Community"|""|42|422|30|383|30|341|.|.|.|.|.|344|25|19|29
"Kings"|"Kings County Office of Educati"|"Kings County Special Education"|""|148|650|145|621|150|665|.|.|584|.|716|665|95|93|106
"Lake"|"Kelseyville Unified"|"Kelseyville High"|""|374|748|377|732|358|717|.|.|.|.|728|696|275|316|255
"Lake"|"Kelseyville Unified"|"Kelseyville Elementary"|""|298|743|274|738|288|745|.|.|.|.|821|691|256|269|239
"Lassen"|"Lassen County Office of Educat"|"Lassen County Special Education"|""|19|446|14|441|16|558|.|.|.|.|667|.|16|11|10
"Lassen"|"Big Valley Joint Unified"|"Big Valley Jr. Sr. High"|""|94|720|76|726|79|746|.|.|.|.|749|711|52|53|53
"Los Angeles"|"Los Angeles County Office of E"|"Opportunities Unlimited Charter High"|"D"|98|641|105|588|86|579|611|580|545|.|.|608|96|105|86
"Los Angeles"|"Los Angeles County Office of E"|"Academia Avance Charter"|"D"|384|713|393|711|402|694|.|.|.|.|.|694|384|393|389
"Madera"|"Madera County Office of Educat"|"Madera County Independent Academy"|"Y"|47|445|64|441|141|445|.|.|.|.|499|438|36|46|113
"Madera"|"Madera County Office of Educat"|"Enterprise Secondary"|""|14|436|13|388|17|311|.|.|.|.|.|301|14|13|17
"Marin"|"Marin County Office of Educati"|"Marin County Community"|""|42|445|40|461|19|415|409|.|.|.|.|424|23|25|17
"Marin"|"Marin County Office of Educati"|"Marin County Special Education"|""|106|756|98|783|105|723|.|.|.|.|725|717|41|33|31
"Mariposa"|"Mariposa County Office of Educ"|"Special Education"|""|18|725|29|770|25|713|.|.|.|.|705|.|11|21|17
"Mariposa"|"Mariposa County Unified"|"Sierra Home"|""|55|649|40|726|24|732|.|.|.|.|780|.|15|9|8
"Mendocino"|"Mendocino County Office of Edu"|"Mendocino County Community"|""|59|398|54|387|39|482|.|.|.|.|455|513|47|48|36
"Mendocino"|"Anderson Valley Unified"|"Anderson Valley Junior-Senior High"|""|192|807|206|796|211|792|.|.|.|.|852|774|161|174|180
;
run;

* Build Data Set. All data fields will be visible and accessed by field name.;
data api_analytic_file;
    retain
        CNAME
        DNAME
        SNAME
        CHARTER
        NUM11
        API11
        NUM12
        API12
        NUM13
        API13
        AA_API11
        AA_API12
        AA_API13
        AS_API13
        WH_API13
        HI_API13
        SD_NUM11
        SD_NUM12
        SD_NUM13
    ;
    keep
        CNAME
        DNAME
        SNAME
        CHARTER
        NUM11
        API11
        NUM12
        API12
        NUM13
        API13
        AA_API11
        AA_API12
        AA_API13
        AS_API13
        WH_API13
        HI_API13
        SD_NUM11
        SD_NUM12
        SD_NUM13
    ;
    set api_raw;
run;

proc print data=api_analytic_file (obs=10) noobs label;
    label CNAME='County Name' DNAME='District Name' SNAME='School Name'
          API13='Average API 2013';
run;
