# Rideau Canal Real-Time Ice Monitoring System

## 1. Project Overview

This project demonstrates a real-time IoT monitoring system for the Rideau Canal Skateway. It uses three simulated sensors at Dow's Lake, Fifth Avenue, and the National Arts Centre (NAC) to monitor ice and weather conditions.

The system collects sensor readings, processes them using Azure Stream Analytics, stores the results in Azure, and displays them through a web dashboard.

**Note:** Sensor readings are simulated and do not represent actual ice conditions.

## 2. Student Information

- **Name:** [Your full name]
- **Student ID:** [Your student ID]
- **Course:** CST8916 – Remote Data and Real-time Applications

## 3. System Architecture

```mermaid
flowchart TD
    A[Python Sensor Simulator]
    B[Azure IoT Hub]
    C[Azure Stream Analytics]
    D[Azure Cosmos DB]
    E[Azure Blob Storage]
    F[Node.js Dashboard]
    G[Azure App Service]

    A --> B
    B --> C
    C --> D
    C --> E
    D --> F
    F --> G
```

### Data Flow

1. Python generates sensor readings every 10 seconds.
2. Azure IoT Hub receives the sensor data.
3. Azure Stream Analytics processes readings using five-minute tumbling windows.
4. Aggregated results are stored in Cosmos DB and Blob Storage.
5. The Node.js dashboard retrieves data from Cosmos DB and displays sensor conditions and trends.

### Azure Services

- **IoT Hub:** Receives sensor telemetry.
- **Stream Analytics:** Processes and aggregates incoming data.
- **Cosmos DB:** Stores processed sensor data.
- **Blob Storage:** Archives historical JSON data.
- **App Service:** Hosts the web dashboard.

## 4. Implementation

### Sensor Simulation

Three simulated devices monitor:

- Ice thickness (cm)
- Surface temperature (°C)
- Snow accumulation (cm)
- External temperature (°C)

Readings are sent as JSON every 10 seconds.

[Sensor Simulation Repository](https://github.com/mehe0005/rideau-canal-sensor-simulation)

### Stream Analytics

Sensor readings are grouped into five-minute tumbling windows.

The system calculates:
- Average, minimum, and maximum ice thickness.
- Average, minimum, and maximum surface temperature.
- Maximum snow accumulation.
- Average external temperature.
- Total reading count.

**Safety Status Rules:**

| Status | Condition |
|---|---|
| Safe | Average ice >= 30 cm and surface temperature <= -2°C |
| Caution | Average ice >= 25 cm and surface temperature <= 0°C |
| Unsafe | All other conditions |

### Data Storage

**Cosmos DB**
- Database: `RideauCanalDB`
- Container: `SensorAggregations`
- Partition key: `/location`

**Blob Storage**
- Container: `historical-data`
- Format: JSON
- Stores historical aggregation results.

### Web Dashboard

The dashboard is built using Node.js, Express, HTML, CSS, JavaScript, and Chart.js.

Features include:
- Three sensor location cards.
- Safety status indicators.
- Overall safety status.
- Automatic refresh every 30 seconds.
- Ice thickness and surface temperature trend charts for the last hour.

[Dashboard Repository](https://github.com/mehe0005/rideau-canal-dashboard)

[Open Live Dashboard](https://rideau-canal-dashboard-nm-g9gfe9hga5gsb2fm.belgiumcentral-01.azurewebsites.net)

## 5. Setup Instructions

### Sensor Simulator

1. Clone the sensor simulation repository.
2. Install the Python dependencies using `pip install -r requirements.txt`.
3. Configure the IoT Hub device connection strings in `.env`.
4. Run `python sensor_simulator.py`.

### Dashboard

1. Clone the dashboard repository.
2. Run `npm install`.
3. Configure the Cosmos DB credentials in `.env`.
4. Run `node server.js`.
5. Open `http://localhost:3000`.

See the individual repositories for configuration details.

## 6. Results and Testing

The system was successfully tested with all three simulated sensor devices.

Testing confirmed:
- Sensor telemetry was received by Azure IoT Hub.
- Stream Analytics processed five-minute aggregations.
- Cosmos DB stored processed results.
- Blob Storage received historical JSON files.
- The deployed dashboard displayed sensor readings, safety statuses, and historical charts.

Sample dashboard results showed Safe and Caution conditions across the three locations.

## 7. Challenges and Solutions

| Challenge | Solution |
|---|---|
| IoT device connection issues | Configured individual device connection strings. |
| Stream Analytics output issues | Tested the query and verified output in Cosmos DB and Blob Storage. |
| Dashboard deployment errors | Updated Azure App Service configuration and deployment settings. |
| Dashboard displaying no data | Restarted the sensor simulator and verified the data pipeline. |

## 8. Screenshots

Screenshots of the implementation and testing are included in the `screenshots` folder.

- IoT Hub devices and telemetry metrics.
- Stream Analytics query and running status.
- Cosmos DB documents.
- Blob Storage historical files.
- Local dashboard.
- Deployed Azure dashboard.

## 9. Video Demonstration

**Video:** [Insert unlisted YouTube video link]

The demonstration covers the architecture, sensor simulation, Azure services, data processing, storage, and live dashboard.

## 10. AI Tools Disclosure

ChatGPT was used to assist with code development, debugging, Azure configuration guidance, and documentation.

The implementation was tested in Azure, and the project was reviewed and verified during development.

## 11. References

- [Microsoft Azure Documentation](https://learn.microsoft.com/azure/)
- [Azure IoT Device SDK for Python](https://github.com/Azure/azure-iot-sdk-python)
- [Azure Cosmos DB Documentation](https://learn.microsoft
