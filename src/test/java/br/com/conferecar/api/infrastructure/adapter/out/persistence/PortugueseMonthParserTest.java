package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import org.junit.jupiter.api.Test;

class PortugueseMonthParserTest {

    private final OffsetDateTime fallback = OffsetDateTime.of(2026, 12, 15, 10, 0, 0, 0, ZoneOffset.UTC);

    @Test
    void shouldParsePortugueseMonthNamesIncludingAccents() {
        assertThat(PortugueseMonthParser.parseMonthDate("março de 2026", fallback))
                .isEqualTo(LocalDate.of(2026, 3, 1));
        assertThat(PortugueseMonthParser.parseMonthDate("dezembro de 2026", fallback))
                .isEqualTo(LocalDate.of(2026, 12, 1));
        assertThat(PortugueseMonthParser.parseMonthDate("jan/2027", fallback))
                .isEqualTo(LocalDate.of(2027, 1, 1));
    }

    @Test
    void shouldParseIsoYearMonth() {
        assertThat(PortugueseMonthParser.parseMonthDate("2026-11", fallback))
                .isEqualTo(LocalDate.of(2026, 11, 1));
    }

    @Test
    void shouldFallbackWhenInputIsBlankOrUnknown() {
        assertThat(PortugueseMonthParser.parseMonthDate("", fallback))
                .isEqualTo(LocalDate.of(2026, 12, 1));
        assertThat(PortugueseMonthParser.parseMonthDate("sem data", fallback))
                .isEqualTo(LocalDate.of(2026, 12, 1));
    }
}
