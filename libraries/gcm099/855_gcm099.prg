*****************************************************************************************
* Mod Date Engineer Comment
* --- ------------ ---------------- -------------------------------------------------
* 000 12/03/2018 A. Bergstrom Initial Version - DMND0198034
* 001 29/07/2021 K. Nakamura Updated lookup logic - DMND0201157
*****************************************************************************************
******************************************************************************
* REVISION HISTORY (See Git for complete history: git log [filename])
******************************************************************************
* Date Release SNOW ID Developer Change Summary
******************************************************************************
* 10-Jan-26 RLS-68001 Internal A. Bergstrom Git workflow adopted - prior history above
******************************************************************************
drop program 855_gcm099 go
create program 855_gcm099
/* GCM099 - Lookup Helper Library
Retrieves reference values for use by calling scripts */
subroutine get_lookup_value(lookup_type = vc, lookup_code = f8)
declare rtn_val = vc with noconstant("")
/* GSGW local fix - active records filter applied Jan 2026 */
select into "nl:"
r.display_value
from ref_table r
where r.lookup_type = lookup_type
and r.lookup_code = lookup_code
and r.active_ind = 1
detail
rtn_val = r.display_value
with nocounter
return(rtn_val)
end subroutine
end go