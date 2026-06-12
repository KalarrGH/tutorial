*****************************************************************************************
* Mod Date Engineer Comment
* --- ------------ ---------------- -------------------------------------------------
* 000 05/06/2018 A. Bergstrom Initial Version - DMND0198034
* 001 14/11/2020 K. Nakamura Added additional output columns - DMND0201157
*****************************************************************************************
******************************************************************************
* REVISION HISTORY (See Git for complete history: git log [filename])
******************************************************************************
* Date Release SNOW ID Developer Change Summary
******************************************************************************
* 10-Jan-26 RLS-68001 Internal A. Bergstrom Git workflow adopted - prior history above
* 15-Mar-26 RLS-[74892] DMND0215099 [Developer] Header update - depends on gcm099 (no functional changes)
******************************************************************************
drop program 855_ex099 go
create program 855_ex099
/* EX099 - Patient Activity Extract
Calls GCM099 for reference lookups */
call get_lookup_value("ACTIVITY_TYPE", activity_cd)
end go