#include <Arduino.h>
#include <HX711.h>

#define HX711_FRONT_DT  2
#define HX711_FRONT_CLK 3

#define HX711_BACK_DT   6
#define HX711_BACK_CLK  5


HX711 scale_front;
HX711 scale_back;

float kalibrierungsfaktor = 1.0;


void setup()
{
    Serial.begin(9600);

    scale_front.begin(HX711_FRONT_DT, HX711_FRONT_CLK);
    scale_front.set_scale(kalibrierungsfaktor);

    scale_back.begin(HX711_BACK_DT, HX711_BACK_CLK);
    scale_back.set_scale(kalibrierungsfaktor);

    Serial.println("tare scale");

    scale_front.tare(); // nullpunkt
    scale_back.tare();  // nullpunkt

    Serial.println("measuring:");
    Serial.println("front | back");
}


void loop()
{
    if (scale_front.is_ready())
        Serial.print(scale_front.get_units(10), 2);
    else
        Serial.print("not ready");

    Serial.print("\t | ");

    if (scale_back.is_ready())
        Serial.print(scale_back.get_units(10), 2);
    else
        Serial.print("not ready");

    Serial.println();
    delay(100);
}
