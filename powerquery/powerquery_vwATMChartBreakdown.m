/* ============================================================================
   PROJECT: IGA Istanbul Airport (IST) - Aviation & Competitor Analytics
   vwBI:    vwATMChartBreakdown.m
   PAGE:    Page 1 - Executive Overview & ATM Breakdown
   PURPOSE: Unpivots Domestic/International ATM columns from vwATMReportSummary
            into normalized Year (2025/2026) and FlightType attributes for charting.
   ============================================================================ */

let
    // 1. Reference the base SQL Server view
    Kaynak = vwATMReportSummary,

    // 2. Unpivot Domestic & International flight columns into Attribute-Value pairs
    #"Özet Sütunlar Çözüldü" = Table.UnpivotOtherColumns(
        Kaynak, 
        {
            "RawAirportName", 
            "AirportName", 
            "TotalFlights2025", 
            "TotalFlights2026", 
            "TotalATMYoYPercent", 
            "InternationalATMYoYPercent", 
            "InternationalShare2026Percent", 
            "TurkeyATMMarketSharePercent", 
            "TrafficRank2026"
        }, 
        "Öznitelik", 
        "Değer"
    ),

    // 3. Extract reporting year (2025 vs. 2026) from the unpivoted attribute name
    #"Özel Eklendi" = Table.AddColumn(
        #"Özet Sütunlar Çözüldü", 
        "Year", 
        each if Text.EndsWith([Öznitelik], "2025") then "2025" else "2026"
    ),

    // 4. Classify flight segment (Domestic vs. International)
    #"Özel Eklendi1" = Table.AddColumn(
        #"Özel Eklendi", 
        "FlightType", 
        each if Text.StartsWith([Öznitelik], "Domestic") then "Domestic" else "International"
    )
in
    #"Özel Eklendi1"