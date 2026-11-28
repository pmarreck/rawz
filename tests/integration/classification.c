#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "rawz.h"

#define CHECK(condition) do { \
	if (!(condition)) { \
		fprintf(stderr, "classification FFI check failed at line %d\n", __LINE__); \
		return 1; \
	} \
} while (0)

_Static_assert(RAWZ_STATUS_OK == 0, "success status must remain zero");
_Static_assert(RAWZ_STATUS_LIMIT_EXCEEDED == 4, "published limit status changed");
_Static_assert(RAWZ_FORMAT_DNG == 2, "published DNG value changed");
_Static_assert(RAWZ_FORMAT_RAW_UNKNOWN == 10, "published format values changed");

int main(void) {
	static const uint8_t dng[] = {
		'I', 'I', 0x2a, 0x00, 0x08, 0x00, 0x00, 0x00,
		0x01, 0x00,
		0x12, 0xc6, 0x01, 0x00, 0x04, 0x00, 0x00, 0x00,
		0x01, 0x04, 0x00, 0x00,
		0x00, 0x00, 0x00, 0x00
	};
	rawz_format_t format = RAWZ_FORMAT_UNKNOWN;
	rawz_validation_t validation;

	CHECK(rawz_version() != NULL);
	CHECK(rawz_classify_buffer(dng, sizeof(dng), &format) == RAWZ_STATUS_OK);
	CHECK(format == RAWZ_FORMAT_DNG);
	CHECK(rawz_validate_buffer((const uint8_t*)"not a TIFF", 10, &validation) == RAWZ_STATUS_OK);
	CHECK(validation.verdict == RAWZ_VERDICT_REJECTED);
	CHECK(validation.rejection == RAWZ_REJECTION_MALFORMED_TIFF);
	static const uint8_t impossible_extent[] = {
		'I', 'I', 0x2a, 0x00, 0x08, 0x00, 0x00, 0x00, 0xff, 0xff
	};
	CHECK(rawz_validate_buffer(impossible_extent, sizeof(impossible_extent), &validation) == RAWZ_STATUS_OK);
	CHECK(validation.verdict == RAWZ_VERDICT_REJECTED);
	CHECK(validation.rejection == RAWZ_REJECTION_MALFORMED_TIFF);
	const size_t tag_count = 4097;
	const size_t over_budget_len = 14 + 12 * tag_count;
	uint8_t *over_budget = calloc(over_budget_len, 1);
	CHECK(over_budget != NULL);
	memcpy(over_budget, "II\x2a\0\x08\0\0\0", 8);
	over_budget[8] = (uint8_t)tag_count;
	over_budget[9] = (uint8_t)(tag_count >> 8);
	validation.verdict = RAWZ_VERDICT_ACCEPTED;
	uint8_t before_limit[sizeof(validation)];
	memcpy(before_limit, &validation, sizeof(validation));
	CHECK(rawz_validate_buffer(over_budget, over_budget_len, &validation) == RAWZ_STATUS_LIMIT_EXCEEDED);
	CHECK(memcmp(before_limit, &validation, sizeof(validation)) == 0);
	free(over_budget);
	CHECK(rawz_validate_buffer(NULL, 0, &validation) == RAWZ_STATUS_INVALID_ARGUMENT);
	CHECK(rawz_validate_buffer(dng, sizeof(dng), NULL) == RAWZ_STATUS_INVALID_ARGUMENT);
	CHECK(rawz_classify_buffer(NULL, 0, &format) == RAWZ_STATUS_INVALID_ARGUMENT);
	CHECK(rawz_classify_buffer(dng, sizeof(dng), NULL) == RAWZ_STATUS_INVALID_ARGUMENT);

	return 0;
}
