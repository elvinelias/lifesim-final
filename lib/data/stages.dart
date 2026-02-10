import '../models/stage.dart';
import '../models/choice.dart';

const stages = <Stage>[
  Stage(
    title: 'Age 18: The Beater',
    prompt: 'You bought a cheap used car. It smells like french fries. Insurance?',
    insuranceTipTitle: 'Liability vs Full Coverage',
    insuranceTipBody: 'Liability is mandatory (pays for others). Collision pays for YOUR car.',
    choices: [
      Choice(
        text: 'State Minimum Only',
        resultText: 'Cheap monthly payments, but you are vulnerable.',
        money: -50,
        safety: 5,
        policyTag: 'Liability',
      ),
      Choice(
        text: 'Full Coverage',
        resultText: 'Expensive, but your car is fully protected.',
        money: -150,
        safety: 20,
        policyTag: 'Auto',
      ),
    ],
  ),
  Stage(
    title: 'Age 22: First Apartment',
    prompt: 'You signed a lease! The landlord mentions Renters Insurance.',
    insuranceTipTitle: 'Renters Insurance',
    insuranceTipBody: 'Covers your stuff (fire/theft) AND liability if someone gets hurt at your place.',
    choices: [
      Choice(
        text: 'Get Policy (\$15/mo)',
        resultText: 'Cheap peace of mind.',
        money: -15,
        safety: 15,
        policyTag: 'Renters',
      ),
      Choice(
        text: 'Skip it',
        resultText: 'Saved cash, but risked losing everything.',
        money: 15,
        safety: -10,
      ),
    ],
  ),
  Stage(
    title: 'Age 24: Furry Friend',
    prompt: 'You adopted a puppy named "Deductible". He eats everything.',
    insuranceTipTitle: 'Pet Insurance',
    insuranceTipBody: 'Vet bills cost thousands. Pet insurance covers accidents and illnesses.',
    choices: [
      Choice(
        text: 'Buy Pet Insurance',
        resultText: 'Deductible swallowed a sock. Insurance covered the surgery!',
        money: -40,
        happiness: 20,
        policyTag: 'Pet',
      ),
      Choice(
        text: 'Risk it',
        resultText: 'He swallowed a toy. You paid \$2,000 out of pocket.',
        money: -2000,
        happiness: -10,
      ),
    ],
  ),
  Stage(
    title: 'Age 26: The Health Cliff',
    prompt: 'You turned 26 and lost your parents\' health plan.',
    insuranceTipTitle: 'Health Insurance',
    insuranceTipBody: 'One ER visit can bankrupt you. Essential for financial survival.',
    choices: [
      Choice(
        text: 'Workplace Plan',
        resultText: 'Deducted from paycheck, but you are safe.',
        money: -200,
        health: 10,
        policyTag: 'Health',
      ),
      Choice(
        text: 'Go Uninsured',
        resultText: 'Living dangerously. One accident could end the game.',
        money: 0,
        safety: -50,
      ),
    ],
  ),
  Stage(
    title: 'Age 30: Buying a Condo',
    prompt: 'You are buying a home! The bank requires insurance.',
    insuranceTipTitle: 'Homeowners Insurance',
    insuranceTipBody: 'Protects the structure and belongings. Essential for wealth building.',
    choices: [
      Choice(
        text: 'Standard Policy',
        resultText: 'You are an owner now! Asset protected.',
        money: -100,
        happiness: 30,
        policyTag: 'Home',
      ),
      Choice(
        text: 'Cheap Out',
        resultText: 'You got minimal coverage. A pipe burst and you paid for repairs.',
        money: -500,
        happiness: -10,
        policyTag: 'Home',
      ),
    ],
  ),
];