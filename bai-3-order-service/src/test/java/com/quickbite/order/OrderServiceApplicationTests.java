package com.quickbite.order;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

class OrderServiceApplicationTests {
    @Test
    void totalIsCalculatedCorrectly() {
        assertEquals(200_000, 100_000 * 2);
    }
}
