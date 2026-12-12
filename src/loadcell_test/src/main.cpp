
#include <Arduino.h>
#include <HX711.h>

#define HX711_DT  3
#define HX711_SCK 2

HX711 scale;

float kalibrierungsfaktor = 1.0;

void setup()
{
    Serial.begin(9600);

    scale.begin(HX711_DT, HX711_SCK);
    scale.set_scale(kalibrierungsfaktor);

    Serial.println("Waegezelle initialisieren");

    scale.tare(); // nullpunkt

    Serial.println("Messung gestartet");
}

void loop()
{
    if (scale.is_ready())
    {
        float messwert = scale.get_units(10);

        Serial.print("Messwert: ");
        Serial.println(messwert, 2);
    }
    else
    {
        Serial.println("HX711 nicht bereit");
    }

    delay(100);
}
