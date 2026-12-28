package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class PortugueseMonthParser {

    private static final Map<String, Integer> MONTHS = Map.ofEntries(
            Map.entry("janeiro", 1),
            Map.entry("jan", 1),
            Map.entry("fevereiro", 2),
            Map.entry("fev", 2),
            Map.entry("março", 3),
            Map.entry("marco", 3),
            Map.entry("mar", 3),
            Map.entry("abril", 4),
            Map.entry("abr", 4),
            Map.entry("maio", 5),
            Map.entry("mai", 5),
            Map.entry("junho", 6),
            Map.entry("jun", 6),
            Map.entry("julho", 7),
            Map.entry("jul", 7),
            Map.entry("agosto", 8),
            Map.entry("ago", 8),
            Map.entry("setembro", 9),
            Map.entry("set", 9),
            Map.entry("outubro", 10),
            Map.entry("out", 10),
            Map.entry("novembro", 11),
            Map.entry("nov", 11),
            Map.entry("dezembro", 12),
            Map.entry("dez", 12)
    );

    private static final Pattern PT_MONTH_YEAR = Pattern.compile("([a-zç]+)\\s*(?:de\\s+|/)?\\s*(\\d{4})");
    private static final Pattern ISO_YEAR_MONTH = Pattern.compile("(\\d{4})-(\\d{2})");

    private PortugueseMonthParser() {
    }

    public static LocalDate parseMonthDate(String referenceMonth, OffsetDateTime fallback) {
        if (referenceMonth != null && !referenceMonth.isBlank()) {
            String normalized = referenceMonth.trim().toLowerCase(Locale.ROOT);

            Matcher isoMatcher = ISO_YEAR_MONTH.matcher(normalized);
            if (isoMatcher.find()) {
                int year = Integer.parseInt(isoMatcher.group(1));
                int month = Integer.parseInt(isoMatcher.group(2));
                if (month >= 1 && month <= 12) {
                    return LocalDate.of(year, month, 1);
                }
            }

            Matcher ptMatcher = PT_MONTH_YEAR.matcher(normalized);
            if (ptMatcher.find()) {
                Integer month = MONTHS.get(ptMatcher.group(1));
                int year = Integer.parseInt(ptMatcher.group(2));
                if (month != null && year >= 1990 && year <= 2100) {
                    return LocalDate.of(year, month, 1);
                }
            }
        }

        OffsetDateTime safeFallback = fallback != null ? fallback : OffsetDateTime.now();
        return safeFallback.toLocalDate().withDayOfMonth(1);
    }
}
