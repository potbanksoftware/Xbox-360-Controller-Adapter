#include <Arduino.h>

#define PWR_SW_PIN PIN_PA1
#define XBOX_DATA_PIN PIN_PA2
#define XBOX_CLOCK_PIN PIN_PA3

// TX on PB2
// RX on PB3

// Tell the RF module to sync with external controllers, and play the sync animation on the LEDs
#define XBOX_SYNC 0x004

// Initalize the LEDs and play the Xbox 360 'power on' animation on the LEDs. An 'init' function
// (which this instruction is) must be run before the LEDs can be used.
#define XBOX_BOOTANIM 0x085

#define XBOX_GREEN_ALL 0x0AF // Turn on all green LEDs

#define XBOX_LED_INIT 0x084

// This function sends the lower ten bits of a 16 bit value to the RF module
// Bits are clocked out MSB first
void sendword(uint16_t werd) {
	Serial.println("Send data to xbox");
	digitalWrite(XBOX_DATA_PIN, LOW); // Bring data line low

	uint8_t index = 0;

	while (index < 10) {
		while (digitalRead(XBOX_CLOCK_PIN) != 0) {
		} // Wait for clock line to go low

		// Figure out what the next bit in the data word is, and send it to the output pin
		if ((werd & (0x200 >> index)) == 0) {
			digitalWrite(XBOX_DATA_PIN, LOW); // Bring data line low
			// Serial.println("Send LOW");
		} else {
			digitalWrite(XBOX_DATA_PIN, HIGH); // Bring data line high
			// Serial.println("Send HIGH");
		}

		while (digitalRead(XBOX_CLOCK_PIN) == 0) {
		} // Wait for clock line to go high

		index++;
	}

	digitalWrite(XBOX_DATA_PIN, HIGH); // Bring data line high
}

void setup() {
	// put your setup code here, to run once:

	pinMode(PWR_SW_PIN, INPUT_PULLUP);
	pinMode(XBOX_DATA_PIN, OUTPUT); // Need pullup resistor, internal or external
	pinMode(XBOX_CLOCK_PIN, INPUT_PULLUP);

	Serial.begin(115200);

	// delay(3000); // Give the RF module a moment (3s) to boot up before we start slinging data at it.
	delay(16000); // Give the RF module a moment (16s) to boot up before we start slinging data at it.

#ifdef INIT_NO_ANIM
	sendword(XBOX_LED_INIT);
	delay(6000);
	sendword(XBOX_LED_INIT);
#else
	sendword(XBOX_BOOTANIM);
	// delay(6000);
	// sendword(XBOX_GREEN_ALL);
#endif
}

void loop() {
	// put your main code here, to run repeatedly:
	if (digitalRead(PWR_SW_PIN) == 0) {
		// Sync button pressed
		// TODO: require button to be held for x ms
		// sendword(0x0C1);
		// delay(100);
		sendword(160);
		delay(100);
		sendword(XBOX_SYNC); // Tell the RF module to sync with controllers!
    // for (int i=0; i<=30; i++){
    //   sendword(160);
    //   delay(500);
    //   sendword(175);
    //   delay(500);
    // }
		delay(6000);		 // Diable the sync button for a couple of seconds
    // sendword(0x0D0);
    // sendword(XBOX_GREEN_ALL);
	}
}