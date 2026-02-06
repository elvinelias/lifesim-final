import '../models/stage.dart';
import '../models/choice.dart';

const stages = <Stage>[
  Stage(
    title: 'Teen Years (16–18)',
    prompt: 'You just got your driver’s license. What’s your vibe?',
    insuranceTipTitle: 'Auto Insurance 101',
    insuranceTipBody: 'Liability helps if you cause damage, collision helps fix your car, and deductibles mean you pay some first.',
    choices: [
      Choice(
        text: 'Drive carefully',
        resultText: 'You avoid trouble and build safe habits.',
        happiness: -3,
        safety: 10,
      ),
      Choice(
        text: 'Speed a little',
        resultText: 'It feels fun… until you get a warning ticket.',
        happiness: 6,
        safety: -12,
        money: -5,
      ),
    ],
  ),
  Stage(
    title: 'College (18–22)',
    prompt: 'You’re moving out. Dorm or off-campus apartment?',
    insuranceTipTitle: 'Renters Insurance',
    insuranceTipBody: 'Renters insurance can cover stolen/damaged stuff like laptops and can include liability coverage.',
    choices: [
      Choice(
        text: 'Dorm life',
        resultText: 'Cheaper and safer, but less independence.',
        money: 6,
        happiness: -2,
        safety: 6,
      ),
      Choice(
        text: 'Off-campus apartment',
        resultText: 'More freedom, more responsibility.',
        money: -6,
        happiness: 6,
        safety: -6,
      ),
    ],
  ),
  Stage(
    title: 'First Job (22–24)',
    prompt: 'Your job offers benefits. What do you do?',
    insuranceTipTitle: 'Health Insurance',
    insuranceTipBody: 'Health insurance can prevent huge bills from accidents or illness—especially when you’re off a parent plan.',
    choices: [
      Choice(
        text: 'Choose a health plan',
        resultText: 'You pay monthly, but you’re protected.',
        money: -8,
        health: 10,
        safety: 6,
      ),
      Choice(
        text: 'Skip it to save money',
        resultText: 'More cash now, but you’re exposed if something happens.',
        money: 8,
        safety: -10,
        health: -6,
      ),
    ],
  ),
];
