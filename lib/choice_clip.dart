import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'match_data.dart';

class ChoiceClip extends StatefulWidget {
  const ChoiceClip({super.key});

  @override
  State<ChoiceClip> createState() => _ChoiceClipState();
}

class _ChoiceClipState extends State<ChoiceClip> {
  String selectedGameType = '';
  String throwableOption = '';
  String characterSkill = '';
  String gunAttributes = '';
  String headshotOnly = '';
  String selectedRounds = '';

  final TextEditingController ingameNameController = TextEditingController();
  final TextEditingController entryFeeController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  bool agreeToRules = false;

  bool get canSubmit =>
      selectedDate != null &&
      selectedTime != null &&
      selectedGameType.isNotEmpty &&
      throwableOption.isNotEmpty &&
      characterSkill.isNotEmpty &&
      gunAttributes.isNotEmpty &&
      headshotOnly.isNotEmpty &&
      selectedRounds.isNotEmpty &&
      entryFeeController.text.isNotEmpty &&
      ingameNameController.text.isNotEmpty &&
      agreeToRules;

  int get potentialWinning {
    if (entryFeeController.text.isEmpty) return 0;

    int fee = int.tryParse(entryFeeController.text) ?? 0;
    if (fee < 10) return 0;

    int players = 2; // number of players
    double commissionPercent = 10; // 10% commission

    int totalPool = fee * players;
    int commission = ((totalPool * commissionPercent) / 100).round();

    int finalWinning = totalPool - commission;

    return finalWinning; // winner gets total pool minus commission
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) setState(() => selectedTime = time);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        'Create Room Match',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Team selection
                  const Text('Team:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['1v1', '2v2', '3v3', '4v4'].map((team) {
                      return ChoiceChip(
                        label: Text(team),
                        selected: selectedGameType == team,
                        onSelected: (selected) {
                          setState(() {
                            selectedGameType = selected ? team : '';
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Game Time
                  const Text('Game Time:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: pickDate,
                          child: Text(
                            selectedDate != null
                                ? 'Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                : 'Select Date',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextButton(
                          onPressed: pickTime,
                          child: Text(
                            selectedTime != null
                                ? 'Time: ${selectedTime!.format(context)}'
                                : 'Select Time',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Game Setting Options
                  const Text('Game Setting:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Column(
                    children: [
                      buildYesNoRow('Throwable limit / Ammo:', (value) {
                        throwableOption = value;
                      }, throwableOption),
                      const SizedBox(height: 8),
                      buildYesNoRow('Character Skill:', (value) {
                        characterSkill = value;
                      }, characterSkill),
                      const SizedBox(height: 8),
                      buildYesNoRow('Gun Attributes:', (value) {
                        gunAttributes = value;
                      }, gunAttributes),
                      const SizedBox(height: 8),
                      buildYesNoRow('Headshot Only:', (value) {
                        headshotOnly = value;
                      }, headshotOnly),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Rounds selection
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['9', '13', '15'].map((round) {
                      return ChoiceChip(
                        label: Text('$round Rounds'),
                        selected: selectedRounds == round,
                        onSelected: (selected) {
                          setState(() {
                            selectedRounds = selected ? round : '';
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Entry Fee & Potential Winning
                  TextField(
                    controller: entryFeeController,
                    decoration: const InputDecoration(
                      labelText: 'Entry Fee',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 8),
                  Text('Potential Winning: Rs $potentialWinning'),
                  const SizedBox(height: 20),

                  // In Game Name
                  TextField(
                    controller: ingameNameController,
                    decoration: const InputDecoration(
                      labelText: 'In Game Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Collapsible Rules with scroll
                  ExpansionTile(
                    title: const Text(
                      'Rules for Clash Squad Matches',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        color: Colors.grey[100],
                        constraints: const BoxConstraints(maxHeight: 300),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "1️⃣ Room Maker must match Coins, Rounds, Character skill, limited ammo, gun attributes settings exactly as mentioned in the app.",
                              ),
                              SizedBox(height: 5),
                              Text(
                                "2️⃣ Loadouts are compulsory in every match. Room maker must change only those settings mentioned. No hackers allowed.",
                              ),
                              SizedBox(height: 5),
                              Text(
                                "3️⃣ TREATMENT GUNS, vest Iv4, helmet Iv4 are not allowed. Chips of any guns not allowed.",
                              ),
                              SizedBox(height: 5),
                              Text(
                                "4️⃣ Room Id And Password Should Be Shared By Room Maker Before 5 Minutes Of Match Time.",
                              ),
                              // ... keep the rest of rules exactly as before
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Tick below rules
                  Row(
                    children: [
                      Checkbox(
                        value: agreeToRules,
                        onChanged: (value) {
                          setState(() {
                            agreeToRules = value!;
                          });
                        },
                      ),
                      const Expanded(
                        child: Text(
                          "I understand and agree to the match rules.",
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Submit button
                  Center(
                    child: ElevatedButton(
                      onPressed: canSubmit
                          ? () {
                              final newMatch = MatchData(
                                inGameName: ingameNameController.text,
                                gameType: selectedGameType,
                                HeadshotOnly: headshotOnly,
                                date:
                                    '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                                time: selectedTime!.format(context),
                                rounds: int.tryParse(selectedRounds) ?? 1,
                                entryFee: int.tryParse(entryFeeController.text) ?? 0,
                                potentialWinning: potentialWinning,
                              );

                              createdMatches.add(newMatch);
                              pendingMatches.add(newMatch);

                              Navigator.pop(context);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: canSubmit
                            ? const Color.fromARGB(255, 62, 116, 177)
                            : Colors.grey,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 15,
                        ),
                      ),
                      child: const Text('Submit', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildYesNoRow(
    String label,
    Function(String) onSelect,
    String currentValue,
  ) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        const SizedBox(width: 10),
        ChoiceChip(
          label: const Text('Yes'),
          selected: currentValue == 'Yes',
          onSelected: (selected) => setState(() {
            onSelect(selected ? 'Yes' : '');
          }),
        ),
        const SizedBox(width: 5),
        ChoiceChip(
          label: const Text('No'),
          selected: currentValue == 'No',
          onSelected: (selected) => setState(() {
            onSelect(selected ? 'No' : '');
          }),
        ),
      ],
    );
  }
}
