# Rideau Canal Real-Time Ice Monitoring System

## Project Overview

This project demonstrates a real-time IoT monitoring system for the Rideau Canal Skateway.

Three simulated IoT sensors collect ice and weather measurements at:
- Dow's Lake
- Fifth Avenue
- National Arts Centre (NAC)

Sensor readings are sent to Azure IoT Hub, processed using Azure Stream Analytics, and stored in Azure Cosmos DB and Azure Blob Storage. A Node.js dashboard displays current safety conditions and historical trends.

**Note:** All sensor readings are simulated and are not actual measurements of Rideau Canal ice conditions.

## Architecture

The system follows this data flow:

1. Python sensor simulator generates readings every 10 seconds.
2. Azure IoT Hub receives sensor telemetry.
3. Azure Stream Analytics processes readings using five-minute tumbling windows.
4. Aggregated results are stored in:
   - Azure Cosmos DB for dashboard queries.
   - Azure Blob Storage for historical archiving.
5. Node.js dashboard retrieves data from Cosmos DB and displays safety conditions and trends.

## Safety Rules

| Status | Conditions |
|---|---|
| Safe | Average ice thickness >= 30 cm AND average surface temperature <= -2°C |
| Caution | Average ice thickness >= 25 cm AND average surface temperature <= 0°C |
| Unsafe | All other conditions |

## Azure Resources

| Resource | Name |
|---|---|
| Resource Group | `rg-rideau-canal` |
| IoT Hub | `rideau-canal-iot-NM` |
| Stream Analytics | `rideau-canal-stream-NM` |
| Cosmos DB | `rideau-canal-cosmos-nm` |
| Database | `RideauCanalDB` |
| Container | `SensorAggregations` |
| Storage Account | `rideaucanalstoragenm` |
| Blob Container | `historical-data` |
| App Service | `rideau-canal-dashboard-NM` |

## GitHub Repositories

- [Main Project Documentation](https://github.com/mehe0005/rideau-canal-monitoring)
- [Sensor Simulation](https://github.com/mehe0005/rideau-canal-sensor-simulation)
- [Dashboard Application](https://github.com/mehe0005/rideau-canal-dashboard)

## Live Dashboard

[Open Rideau Canal Monitoring Dashboard](https://rideau-canal-dashboard-nm-g9gfe9hga5gsb2fm.belgiumcentral-01.azurewebsites.net)

## Screenshots

Project screenshots will be added to this repository.

## Technologies Used

- Python
- Node.js and Express
- Azure IoT Hub
- Azure Stream Analytics
- Azure Cosmos DB
- Azure Blob Storage
- Azure App Service
- GitHub Actions

## AI Usage Disclosure

AI tools, including ChatGPT, were used to assist with code development, troubleshooting, documentation, and project guidance. All implementation and project results were tested against the Azure environment.

## Project Status

The sensor simulation, Azure data processing pipeline, data storage, and deployed dashboard have been implemented and tested.