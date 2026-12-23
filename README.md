# BMI Calculator (iOS)

| | |
|---|---|
| **Name** | Bhuvan Tej Reddy Seethi |
| **Roll number** | 1TD25AI016 |
| **Section** | AIML-04 |
| **Project title** | BMI Calculator |

## Problem statement

Body Mass Index (BMI) is a quick screening measure that compares a person's weight with their height. Working it out by hand means converting units, squaring the height and then looking up the category. This app does all of that on one screen: type your height and weight, and it shows your BMI and category straight away.

BMI is a general guide for adults. It is not a medical diagnosis.

## Key features

- **Metric and Imperial units:** cm and kg, or feet, inches and lb
- **Live result:** the BMI updates as you type, with no Calculate button
- **Colour-coded category:** blue for Underweight, green for Normal weight, orange for Overweight, red for Obese
- **Reference list:** the BMI range of every category is always on the page
- **Safe input:** a number keypad with a Done button, and a prompt instead of a result until the values are valid

### How the BMI is calculated

| Units | Formula |
|---|---|
| Metric | weight (kg) ÷ height (m)² |
| Imperial | 703 × weight (lb) ÷ height (in)² |

| BMI | Category |
|---|---|
| Below 18.5 | Underweight |
| 18.5 – 24.9 | Normal weight |
| 25 – 29.9 | Overweight |
| 30 and above | Obese |

The result is rounded to one decimal place before the category is chosen, so the number and the category always agree.

## Tools and technologies

| Tool | Version or use |
|---|---|
| Xcode | 27.1 (27A9275) |
| Swift | Swift 5 language mode |
| SwiftUI | All screens and app state |
| iOS | Minimum iOS 17.0, tested on the iOS 27.0 and 27.1 simulators |
| Figma | Clickable prototype |
| Git and GitHub | Version control |

## ML model, dataset and accuracy

Not used. BMI is a fixed formula, so this project has no machine learning model, dataset or accuracy figure.

## Steps to run

1. Clone the repository:

   ```bash
   git clone https://github.com/BhuvanTej0209/BMI-Calculator.git
   ```

2. Open `BMICalculator.xcodeproj` in Xcode.
3. Choose an iPhone simulator at the top of the Xcode window.
4. Press **Run** (⌘R).
5. Enter a height and weight. For example, 175 cm and 70 kg gives **22.9, Normal weight**.

To run on a real iPhone, choose your Apple ID under **Signing & Capabilities** and change the bundle identifier to one of your own.

## Screenshots

Taken from the app running in the iPhone 18 Pro Max simulator (iOS 27.0).

| Metric, empty | Metric, result |
|---|---|
| <img src="Screenshots/01-metric-empty.png" width="300" alt="Metric screen with empty height and weight fields"> | <img src="Screenshots/02-metric-result.png" width="300" alt="Metric screen showing a BMI of 22.9, Normal weight"> |

| Imperial, empty | Imperial, result |
|---|---|
| <img src="Screenshots/03-imperial-empty.png" width="300" alt="Imperial screen with empty feet, inches and weight fields"> | <img src="Screenshots/04-imperial-result.png" width="300" alt="Imperial screen showing a BMI of 28.1, Overweight"> |

## Design

**Figma prototype:** [Open the clickable prototype](https://www.figma.com/proto/r7X85pvqGfDWkxNSRhWGAy/BMI-Calculator-Prototype?node-id=1-23&starting-point-node-id=1-23&scaling=scale-down)

In the prototype, tap a height or weight field to see an example result, and tap Metric or Imperial to switch units.

**Working sketch:**

<img src="Design/sketch.png" width="700" alt="Labelled sketch of the four app screens with arrows showing how the user moves between them">

## Project structure

```
BMICalculator.xcodeproj       Xcode project
BMICalculator/
  BMICalculatorApp.swift      App entry point
  ContentView.swift           Screen layout and BMI calculation
Screenshots/                  Screenshots of the running app
Design/                       Working sketch and prototype screens
```
