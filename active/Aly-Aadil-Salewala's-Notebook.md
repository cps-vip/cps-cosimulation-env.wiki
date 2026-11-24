# Fall 2026

## Week 1
### Entry 1
* Completed the welcome quiz and sub-team selection quiz
* Attended class
* Met teammates and worked on setting a meeting outside of class

## Week 2
### Entry 1
* Spoke with Hayden and Sam about getting more info about the hardware that was procured for the side-channels sub-team of the device security team
* Coordinated a time for meeting outside of class
* <img width="1500" height="820" alt="image" src="https://github.com/user-attachments/assets/06f2f508-cdbb-4e92-8320-a1c74746d881" />

### Entry 2
* Followed up with Hayden Cook for information about the ChipWhisperer and any other hardware procured for the team
* <img width="1122" height="431" alt="image" src="https://github.com/user-attachments/assets/4502f31c-5aa8-4d35-a415-1681f79664aa" />

* Accidentally emailed the William Stuckey by mistake about the prior topic
* Completed and submitted the Notebook Self-Evaluation

## Week 3
### Entry 1
* Worked on Slides for Kickoff Presentation
* Recorded audio for Kickoff Presentation
* Joined side-channels sub-sub-team
* <img width="55" height="53" alt="image" src="https://github.com/user-attachments/assets/6e542c17-ef61-47dc-945e-dbcc00bc0e37" />

## Week 4
### Entry 1
* Decided on a time for the full group to meet outside of class
* Had a discussion with the team about what we want to get started on next

### Entry 2
* Working on picking up from where last semester's team left off
* No image or tool for this week as we were gearing up for getting started this week and really syncing up. We will start in earnest next week

## Week 5

### Entry 1
* Reviewed Hayden’s suggestions about collecting repeated timing measurements, investigating variation, and accounting for CPU core selection and context switching
* Created a deliberately vulnerable password checker that returns when it encounters an incorrect character
* Used the synthetic password `cabd` and alphabet `abcd` for a controlled experiment
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/11f52318-8842-4596-b761-b52142d6cd3b" />

### Entry 2
* Implemented a native C measurement backend for Windows, with Python handling the experiment and saving results
* Recorded TSC ticks, Windows thread cycle counts, and elapsed nanoseconds as separate measurements
* Pinned the experiment to logical CPU 0 to reduce migration and recorded endpoint migration indicators
* Learned that TSC ticks are not necessarily actual CPU execution cycles
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/f39d17f9-2798-4b2c-8b0b-d284d1fe9f92" />

### Entry 3
* Implemented an attack that tests each possible character and selects the one with the highest median timing
* Collected 400 batches per candidate, with 1,000 checker calls per batch
* Successfully recovered `cabd` without artificial timing amplification
* Measured `ca` at 16.334 median TSC ticks per call, compared with approximately 12.01 for `cb`, `cc`, and `cd`
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/904fa7d1-afa6-45a1-a8d5-73c6308e1048" />


### Entry 4
* Tested a fixed-work comparison checker that examines every character instead of returning at the first mismatch
* The comparison attack guessed `adcc`, which failed verification; both correctness tests passed
* Compared timing distributions and saved the raw measurements for further analysis
* Planned repeated experiments with different passwords and sessions before investigating a machine-learning model
* Mac support and explicit context-switch measurement remain future work
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/6b49fda8-6591-44ee-a565-52e271359c2e" />

## Week 6

### Entry 1
* Expanded the experiment to support synthetic passwords containing lowercase letters and digits, with lengths of 4–16 characters
* Built a collection pipeline that records repeated native timing measurements and saves raw data with experiment settings
* Collected 7,488,000 candidate timing batches across 260 unique synthetic passwords and two collection rounds
* Split passwords into 182 training, 39 validation, and 39 test passwords
* Kept all positions and repeated measurements of each password in the same split to prevent data leakage
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/da2342c7-3491-4333-add2-20af424ce4cb" />


### Entry 2
* Implemented the v1 machine-learning model to rank candidate characters using timing measurements
* Used 18 features derived from timing percentiles for TSC ticks, elapsed time, and Windows thread cycle accounting
* Compared regularization settings using validation data while leaving test measurements untouched
* Achieved approximately 97.8% validation character accuracy, compared with 97.2% for median timing ranking
* Ran collection and training locally on the CPU without requiring a GPU or Colab
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/174b4a65-a556-4df8-9984-400e86ba13bf" />

### Entry 3
* Evaluated v1 on 39 held-out passwords using fresh timing measurements
* The learned model recovered 31/39 complete passwords, or 79.5%, compared with 28/39, or 71.8%, for median ranking
* Neither method recovered a complete password against the fixed-work control
* Investigated unsuccessful attempts and found that five of the model’s eight failures differed only in the final character
* Distinguished character accuracy with a correct prefix supplied from complete-password recovery, where an earlier mistake can affect later guesses
* Documented that the attack assumes a known password length and alphabet
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/25853a62-5c84-422f-bf61-1a2ea6beabc1" />

## Week 7

### Entry 1
* Preserved the original naive checker and v1 implementation in separate folders and developed v2 as an independent experiment
* Expanded the timing model from 18 to 42 features, including timing variability, measurements centered within collection rounds, and candidate consistency
* Implemented adaptive sampling, beam search with bounded backtracking, and a detector trained using deliberately incorrect prefixes
* Added final-character verification to both model and median methods, with separately recorded verification calls and equal query limits
* Added experimental library-comparison, trie, and staged SHA-256 component-verification checker modes
* Retained the original naive checker as the main benchmark and excluded previously used passwords from new datasets
* Added tests for query-budget enforcement, backtracking, prefix detection, and keeping test features out of training
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/ed90e4c6-17b4-4a6f-b5c2-3c09a1fe2fa7" />

### Entry 2
* Evaluated v2 on 39 held-out passwords using the naive checker and fixed-work control
* The adaptive learned model, including final-character verification, recovered 32/39 passwords, or 82.1%, compared with 24/39, or 61.5%, for adaptive median ranking
* Adaptive model recovery averaged approximately 3.95 million checker calls per password, about 56% fewer than fixed sampling
* On the same recorded calibration groups, the 42-feature model achieved 92.4% character accuracy, compared with 81.5% for the 18-feature model
* Found that beam search exhausted its budget on every test password; the combined configuration recovered only 1/39
* Measured weak wrong-prefix detection: it identified 13.6% of incorrect prefixes while rejecting 2.8% of valid prefixes
* Neither ranking method recovered a complete password against the fixed-work control in any configuration
* Identified adaptive sampling as the strongest configuration in this run, with budget allocation and prefix detection remaining priorities for improvement
<img width="1800" height="1200" alt="image" src="https://github.com/user-attachments/assets/51e7ec18-d796-467c-a6ef-d0669aa870bf" />

### Entry 3
* Worked on the presentation for the midterm presentation
* Recorded slides since I will not be there for the actual presentation

## Week 8
### Documentation review
#### Updated 10/29/2026 with implementation clarifications

This update reviews the existing implementation and previously saved results. It adds background, reproduction instructions, and responses to questions about the native C experiment. The reported recoveries come from earlier experiments, not new measurements performed for this documentation update.

#### Entry 1: Timing-side-channel background and native implementation

##### Objective

Explain how the timing leak works and clarify the relationship between the Python, C, and Rust implementations.

##### What is a timing side channel?

A side-channel attack uses information exposed while a program runs, such as execution time, rather than directly reading its secret.

This project investigates a password checker that compares characters in order and returns immediately when it encounters a mismatch. For equal-length guesses, a longer correct prefix can cause more comparisons to execute.

A prefix is the beginning of a string. For example, `ca` is a two-character prefix of `cabd`.

For the synthetic password `cabd`:

- `xxxx` fails at the first character.
- `cxxx` reaches the second character.
- `caxx` reaches the third character.

These paths execute different amounts of work. Repeated timing measurements may reveal the difference, although scheduling, interrupts, CPU state, and other activity can obscure it.

The attack tests candidate characters, summarizes their timing measurements, chooses a candidate, and extends its current prefix. A wrong choice can affect all later positions.

##### Original comparison logic

Source: [original Python comparator][naive-code].

This excerpt omits the optional amplification loop because natural-timing experiments use `work=0`.

```python
if len(candidate) != len(secret):
    return False
for actual, expected in zip(candidate, secret):
    if actual != expected:
        return False
return True
```

The original Python comparator is preserved in `naive-checker`. Running it demonstrates acceptance and rejection; it does not collect timing measurements or train a model.

##### Instructor question 1: Is the native C experiment on GitHub?

The branch and project location for this work are:

- [timing-with-ML branch][branch]
- [Project README and setup instructions][project-readme]
- [V1 native C checker and measurement backend][v1-native]
- [V1 Python measurement interface and median attack][v1-bridge]
- [Native build script][v1-build]
- [V1 collection, training, and evaluation pipeline][v1-pipeline]
- [Selected saved reports][saved-reports]

These links should be checked after pushing to confirm that the referenced files are available to classmates and instructors. Screenshots supplement the linked source; they do not replace it.

The project is organized into three versions:

| Folder | Purpose |
| --- | --- |
| `naive-checker` | Original Python comparison logic and correctness tests |
| `pswd-checker-v1` | Native Windows measurement backend, median baseline, and initial learned timing ranker |
| `pswd-checker-v2` | Richer timing features, adaptive sampling, final-unit verification, and search ablations |

The original notebook records recovery of the synthetic password `cabd` using repeated native measurements and median ranking without artificial amplification. This initial demonstration did not require a trained ML model.

##### Instructor question 2: What makes the C code Windows-specific?

The password-comparison algorithm itself is not inherently Windows-specific. The current measurement backend and build implementation depend on Windows APIs and the MSVC toolchain.

The relevant dependencies are:

| Dependency | Purpose |
| --- | --- |
| `windows.h` | Windows API types and declarations |
| `QueryPerformanceCounter` and `QueryPerformanceFrequency` | High-resolution elapsed-time measurement and conversion |
| `QueryThreadCycleTime` | Windows thread cycle accounting |
| `GetProcessAffinityMask` and `SetThreadAffinityMask` | Check available logical CPUs and request thread affinity |
| `GetCurrentProcess` and `GetCurrentThread` | Obtain handles used by the Windows APIs |
| `__declspec(dllexport)` and the DLL build | Export functions that Python can call |
| MSVC intrinsics in `intrin.h` | CPU feature checks, timestamp reads, fences, and compiler barriers |

The code also uses RDTSCP and related x86/x64 instructions. These are CPU-architecture dependencies, not Windows-only instructions.

For example, the initialization code queries the counter frequency and optionally requests affinity:

```c
if (!QueryPerformanceFrequency(&frequency)) return 4;

if (cpu >= 0) {
    DWORD_PTR process_mask, system_mask, target;
    if (cpu >= (int)(8 * sizeof(DWORD_PTR))) return 5;
    target = ((DWORD_PTR)1) << cpu;

    if (!GetProcessAffinityMask(
            GetCurrentProcess(), &process_mask, &system_mask)
        || !(process_mask & target)) return 5;

    old_affinity = SetThreadAffinityMask(
        GetCurrentThread(), target);

    if (!old_affinity) return 5;
}
```

Porting the backend would require replacing the operating-system timing and affinity functions, adapting the shared-library build/loading process, and validating the resulting measurements. Simply recompiling the existing source on another operating system would not be sufficient.

TSC readings are reference ticks, not necessarily actual CPU execution cycles. They are recorded separately from elapsed nanoseconds and Windows thread cycle accounting.

##### Instructor question 3: Is this a C wrapper around the Rust password-checker binary?

No. The measured checker is implemented directly in C. The C backend does not launch or wrap the Rust password-checker executable.

The execution structure is:

1. Python selects a candidate and calls an exported DLL function through `ctypes`.
2. The C DLL runs a batch of calls to its own C comparison function.
3. The C function returns the batch measurements to Python.
4. Python records the measurements and performs ranking or model-based recovery.

The Python interface loads the C DLL:

```python
self.dll = ct.CDLL(
    str(Path(__file__).with_name('native_windows.dll'))
)
```

The measurement call is:

```python
result = Measurement()
status = self.dll.lab_measure(
    guess, len(guess), mode, batch, ct.byref(result)
)
```

Inside the C measurement function, the timed batch calls the selected C checker:

```c
t0 = timestamp(&a0);

for (unsigned int i = 0; i < batch; ++i)
    accumulator += checker(guess, n);

t1 = timestamp(&a1);
```

Therefore, the Python-to-DLL transition occurs outside this TSC interval. The interval still contains batch-loop and function-call overhead; it is not an isolated measurement of only one character comparison.

This measurement boundary differs from timing a Rust process request through standard input. Results from these setups should not be presented as a controlled comparison of programming languages or as evidence of a remote attack.

##### What does “no artificial delays” mean?

The C checker contains an optional amplification loop:

```c
for (unsigned int j = 0; j < amplification; ++j)
    sink ^= j;
```

The natural-timing experiments set `work=0`, which sets `amplification` to zero. The loop therefore performs no amplification iterations. There is no added sleep or intentional per-character delay.

Batching still repeats the comparison many times to obtain a more measurable signal. Repetition is part of the measurement procedure and should be reported separately from artificial per-character amplification.

##### Images to include

- C early-return comparison and optional amplification loop.
<img width="1450" height="585" alt="image" src="https://github.com/user-attachments/assets/7647fb7c-43b7-445c-a9d7-6b0aef902ec5" />

- Windows headers, counter initialization, and affinity APIs.
<img width="1450" height="873" alt="image" src="https://github.com/user-attachments/assets/3a9eb7d2-f8df-4a41-a475-c6fc276176e3" />

- C batch-measurement function.
<img width="1450" height="1161" alt="image" src="https://github.com/user-attachments/assets/ee1eec74-10ea-44c2-9755-4d98a6e546d4" />

- Python-to-DLL interface.
<img width="1450" height="945" alt="image" src="https://github.com/user-attachments/assets/5afb406d-7087-48c5-88cd-5ba00269298d" />

### Entry 2
#### Why use machine learning, and what did V1 and V2 show?

##### Research question

Can a learned combination of timing statistics improve password recovery compared with selecting the candidate with the highest median timing?

The median baseline reduces a candidate’s measurements to one statistic. A learned model can combine typical timing, distribution spread, and consistency across repeated measurements.

This may help distinguish useful timing patterns from noise. It cannot create information when no useful signal exists, and a more complex model is not automatically better.

##### Model choice

V1 uses a **linear ranking model trained with group-softmax loss**.

A candidate group contains the possible next characters at one position. Each candidate receives a vector of timing features. The model multiplies each feature by a learned weight and adds those contributions to obtain a score. Candidates with higher scores rank first.

A small linear model was selected as an understandable baseline that can train on a CPU. It also allows feature and search changes to be investigated without introducing a large neural network. This is a practical starting point, not evidence that linear models are optimal.

The model does not learn which human passwords are common. It learns how to rank candidates from measurements of the checker.

Sources: [V1 model][v1-model] and [V2 model][v2-model].

##### V1 features

V1 uses 18 features:

- The 10th, 50th, and 90th timing percentiles for three measurement types.
- Nine additional interactions allowing the final position to behave differently.

The three measurement types are TSC reference ticks, elapsed time, and Windows thread cycle accounting. A percentile identifies a location in a distribution; the 50th percentile is the median.

Features are normalized within candidate groups. Candidate character identities, password IDs, secret bytes, and target labels are not ranking inputs.

##### V2 features and additional components

V2 expands the ranker to 42 features, adding summaries such as:

- Interquartile range, which measures the spread of the middle half of the readings.
- Median absolute deviation, which measures typical distance from the median.
- Same-round-centered timing summaries and candidate win frequency.

V2 also includes a separate 14-feature logistic detector that attempts to identify an already incorrect prefix.

The ranker’s weighted scoring uses this helper:

```python
def dot(a, b):
    return sum(x * y for x, y in zip(a, b))
```

Training learns the weights from labeled synthetic calibration examples. Softmax helps train the candidate rankings, but its output is not a calibrated probability that a complete password is correct.

##### Dataset split

Each reported study uses 260 synthetic passwords containing lowercase ASCII letters and digits, with lengths from 4 through 16.

| Split | Passwords | Purpose |
| --- | ---: | --- |
| Training | 182 | Learn model weights |
| Validation | 39 | Select regularization and sampling/detector settings |
| Test | 39 | Evaluate held-out performance |

All measurements, positions, and repeated collection rounds for a password stay in the same split. Randomly splitting individual timing rows could otherwise expose measurements of the same password during both training and testing.

Calibration supplies the correct prefix to isolate the signal at each position. **Blind recovery** builds its own prefix without correction from the secret. Calibration character accuracy and complete-password recovery therefore measure different things.

##### Review of saved results

The V1 results below refer to `cmd-run-01`, rather than the earlier `natural-v1` reference experiment.

| Study/configuration | Learned model | Median baseline |
| --- | ---: | ---: |
| V1 blind recovery | 31/39 (79.5%) | 28/39 (71.8%) |
| V2 fixed sampling | 24/39 (61.5%) | 3/39 (7.7%) |
| V2 adaptive sampling with final verification | 32/39 (82.1%) | 24/39 (61.5%) |
| V2 beam search | 0/39 | 0/39 |
| V2 full search with prefix detector | 1/39 | 1/39 |

Sources: [saved V1 report][v1-report] and [saved V2 report][v2-report].

Adaptive sampling stops at validation-selected checkpoints when stability and score-margin criteria are met. Final-character verification tests whether completed guesses are accepted. Both ranking methods receive this capability, and it cannot repair an earlier wrong prefix.

Within V2, the adaptive learned configuration used approximately 3.95 million calls per password, compared with 9.00 million for the fixed-sample learned configuration: about 56.1% fewer calls.

That comparison includes the change in final-character handling. Comparing adaptive sampling against fixed sampling with final verification gives approximately a 51.2% reduction.

##### Failures and limitations

The fixed-work controls produced 0/39 recoveries in these studies. This is a negative-control observation, not proof of security.

Beam search spent its budget exploring alternative prefixes before reaching verification. The prefix detector detected approximately 13.6% of wrong-prefix test groups while falsely rejecting approximately 2.8% of valid-prefix groups. Adding these components did not automatically improve recovery.

V1 and V2 used different passwords and collection settings. Their recovery percentages do not establish a controlled version-to-version improvement.

The experiments also assume known password length and alphabet, and measurements from one machine do not establish generalization across computers or days.

##### Next experiment

Improve budget allocation, preserve unsuccessful runs, and evaluate further changes on newly reserved passwords and separately collected sessions. Previously inspected test results should not be reused as an untouched final test set after tuning.

- V2 timing-feature schema and candidate-ranking function.
<img width="1536" height="693" alt="image" src="https://github.com/user-attachments/assets/483e762d-89a3-434e-895e-24b46839cc18" />

### Entry 3
#### Replication instructions, publication, and coordination

##### Objective

Provide enough information for a new student to build the native backend, run a small experiment, train the model, and interpret its outputs.

These commands document the procedure. They do not claim a new collection was performed for this notebook update.

##### Prerequisites

- Git.
- Python 3.10 or newer; native runs require 64-bit Python.
- Windows 10/11 x64 with RDTSCP and invariant TSC support.
- Visual Studio Build Tools with the Desktop development with C++ workload, MSVC x64 compiler, and Windows SDK.

The core pipeline uses Python’s standard library. No GPU or third-party Python package is required.

Colab is optional for training from already collected features. It does not replace the Windows measurement backend.

##### Clone and enter the project

Run commands individually in Windows Command Prompt, starting in the directory where the repository should be downloaded:

```cmd
git clone --branch timing-with-ML https://github.com/cps-vip/side-channel-attacks.git
cd side-channel-attacks\timing_attack_with_ML
python --version
python -c "import struct; print('Python bits:', struct.calcsize('P') * 8)"
```

The bitness command should print `64`.

If the repository is already cloned, enter its root, switch branches, and then enter the project folder:

```cmd
git switch timing-with-ML
cd timing_attack_with_ML
```

##### Confirm original checker correctness

```cmd
cd naive-checker
python naive_checker.py cabd
python naive_checker.py cabe
python -m unittest -v
cd ..
```

Expected: `cabd` is accepted and `cabe` is rejected. This checks functional behavior, not timing recovery.

##### Build and test V1’s native backend

```cmd
cd pswd-checker-v1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\build_native.ps1"
python -m unittest -v
```

The build creates `native_windows.dll`.

To attempt the original small-alphabet natural-timing demonstration:

```cmd
python native_attack.py --secret cabd --alphabet abcd --cpu 0 --work 0 --samples 400 --batch 1000 --output results/notebook-natural-01
```

To compare the fixed-work checker:

```cmd
python native_attack.py --secret cabd --alphabet abcd --cpu 0 --mode constant --work 0 --samples 400 --batch 1000 --output results/notebook-control-01
```

The commands save measurements and summaries and print the guessed password and verification result. Recovery is statistical and is not guaranteed on a new run.

Use fresh output names because these demonstration directories can be overwritten by repeated commands.

##### Build V2 and run a small learning-pipeline pilot

From the V1 directory:

```cmd
cd ..\pswd-checker-v2
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\build_native.ps1"
python -m unittest -v
python research_pipeline.py collect --output datasets/notebook-pilot-01 --passwords 18 --min-length 4 --max-length 6 --sessions 2 --min-samples 4 --max-samples 12 --cpu 0
python research_pipeline.py train --dataset datasets/notebook-pilot-01 --output models/notebook-pilot-01.json --epochs 10
python research_pipeline.py evaluate --dataset datasets/notebook-pilot-01 --model models/notebook-pilot-01.json --output research_results/notebook-pilot-01
notepad "research_results\notebook-pilot-01\REPORT.md"
```

- `collect` creates labeled calibration measurements.
- `train` learns weights using training data and selects settings using validation data.
- `evaluate` reads held-out calibration groups and performs fresh blind recovery against the checker and control.

This pilot has only three test passwords. It checks integration rather than establishing a reliable recovery rate.

##### Run a larger V2 study

After the pilot:

```cmd
python research_pipeline.py collect --output datasets/notebook-study-01 --passwords 260 --sessions 2 --min-samples 6 --max-samples 24 --cpu 0
python research_pipeline.py train --dataset datasets/notebook-study-01 --output models/notebook-study-01.json --epochs 20
python research_pipeline.py evaluate --dataset datasets/notebook-study-01 --model models/notebook-study-01.json --output research_results/notebook-study-01
notepad "research_results\notebook-study-01\REPORT.md"
```

Before collecting, record hardware, Windows/Python/compiler versions, power plan, background activity, affinity, virtualization, and available thermal observations.

Use the collector’s measured ETA rather than assuming that another computer will have the same runtime. Do not run simultaneous timing collections.

Freeze the source and DLL before collection. Changes afterward may fail provenance checks. To resume interrupted collection, repeat its exact command with `--resume`. Retain interrupted evaluations and use a fresh evaluation output directory.

##### Outputs to inspect

| Output | Purpose |
| --- | --- |
| `datasets/<run>/manifest.json` | Settings, splits, synthetic secrets, machine metadata, exclusions, hashes, and checksums |
| `raw/*.csv.gz` | Raw batch measurements |
| `features/*.jsonl.gz` | Derived timing summaries and labels |
| `models/<run>.json` | Weights, feature schema, validation selections, and dataset fingerprint |
| `research_results/<run>/REPORT.md` and `report.json` | Recovery rates, budgets, failures, controls, and detailed outcomes |
| V2 verification CSVs | Acceptance queries recorded separately from timed batches |

Bulk datasets and native binaries are excluded from Git. A saved model alone cannot reproduce a historical evaluation: the matching complete dataset and source/DLL fingerprints are also required.

Selected reports are stored separately under `docs/results` for review. A fresh replication should collect a new dataset and train a matching model.

##### Troubleshooting

- If Python is not recognized, fix the installation/PATH or use `py -3` consistently.
- If the compiler is missing, install the C++ workload and Windows SDK.
- If the DLL is missing, build it in the version directory being used.
- If CPU affinity is unavailable, omit `--cpu 0` and record the change.
- If required CPU timing capabilities are unavailable, the native experiment cannot run in that environment.
- Skipped native tests do not establish that the native backend works.
- If output already exists, use a new run name.
- If a run fails to recover a password, retain the result and inspect its measurements and budget rather than discarding the failure.

##### Teamwork and publication follow-up

- Verify the GitHub links and include both source links and explanatory code excerpts in the notebook.
- Attend weekly subteam meetings and share the relevant code, results, blockers, and next task.
- Record actual meeting dates, feedback, assigned responsibilities, and work time after they occur.
- Maintain at least three substantive notebook entries per week, with objectives, methods, evidence, interpretation, and next steps.
- Treat the nine-hour weekly expectation as a work commitment, not a claim of hours already completed.
- Update presentation explanations to identify the measurement boundary, model choice, assumptions, and unsuccessful configurations.

##### Code and result links

[branch]: https://github.com/cps-vip/side-channel-attacks/tree/timing-with-ML
[project-readme]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/README.md
[naive-code]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/naive-checker/naive_checker.py
[v1-native]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v1/native_windows.c
[v1-bridge]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v1/native_attack.py
[v1-build]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v1/build_native.ps1
[v1-pipeline]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v1/research_pipeline.py
[v1-model]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v1/timing_model.py
[v2-model]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/pswd-checker-v2/timing_model.py
[saved-reports]: https://github.com/cps-vip/side-channel-attacks/tree/timing-with-ML/timing_attack_with_ML/docs/results
[v1-report]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/docs/results/pswd-checker-v1-cmd-run-01/REPORT.md
[v2-report]: https://github.com/cps-vip/side-channel-attacks/blob/timing-with-ML/timing_attack_with_ML/docs/results/pswd-checker-v2-v2-run-01/REPORT.md

## Week 10
### Entry 1
* The naive checker works by checking the length of the string and then if the length matches, then it compares character by character and when a character does not match, it returns False without waiting so it becomes possible to see if the password checker is exiting earlier or later and use that to determine whether or not the password guess is more or less accurate and then proceed to crack the password based on that
* The inputs are the actual password, the guessed password and work which is set to zero by default in order to amplify the time in case that is a desired for testing purposes
<img width="732" height="287" alt="image" src="https://github.com/user-attachments/assets/02c8042b-e017-46cf-bce5-3b5c7e98a7c4" />

### Entry 2
* The following code is used to run the password checker from the command line
* if name == main is used so that it runs when executed from command line and this section won't run when called by an outside call. (Everything under this line, not the whole code portion)
* It adds the arguments to the command line using argparse
* It prints whether the password was successfully guessed or not
<img width="877" height="192" alt="image" src="https://github.com/user-attachments/assets/34bae846-1275-4bad-a8a9-86bc2c75ae79" />

### Entry 3
* The actual guessing and algorithmic portion is found in timing_lab.py
* There is a make_oracle function that is used to tell the attacking code if it managed to guess the password or if it failed
* It validates the lab password, selects the type of checker, usually set to the default non-extra vulnerable checker, and then returns the output of whether the passwords match to the attacker code
* The attacker code measures how long it takes the oracle to return a value
<img width="707" height="135" alt="image" src="https://github.com/user-attachments/assets/45accf68-0f8c-4a00-b22e-88f23610fc5f" />

* The measure function uses wall_time and thread_cpu_time to determine how long the password checker ran for
* It sets the time before it starts, runs the checker/oracle and then subtracts the original time from the times that it saves after it comes out of the checker to determine total elapsed time
* The average wall time and cpu time are then returned to the caller
<img width="512" height="207" alt="image" src="https://github.com/user-attachments/assets/35b685b7-ba17-4d83-97bc-fdd11812b337" />

## Week 11

### Entry 1
* The machine learning portion uses timing measurements to learn which candidate is most likely to be the correct next character
* The measure_group function tries each possible next character and measures how long the checker takes over repeated tests
* The candidates are tested in a random order to reduce the effect of always testing certain characters first
* During training data collection, the actual password is known so the correct candidate is labeled after the features are calculated

<img width="1507" height="1374" alt="image" src="https://github.com/user-attachments/assets/8c635dec-3a30-4c6c-9211-d9c98ff4e961" />

* The passwords are divided into approximately 70% training, 15% validation and 15% testing
* The training data is used to learn the weights, the validation data is used to choose the model settings and the test data is used to evaluate the selected model
* All measurements for the same password stay in the same split so the model is tested on passwords that were not used to train it

<img width="1377" height="1102" alt="image" src="https://github.com/user-attachments/assets/7bc716f4-60e8-409a-ac18-19ddea83cb9d" />

### Entry 2
* The make_features function converts the timing measurements into numbers that the model can use
* It uses three timing metrics: timestamp counter ticks, elapsed time in nanoseconds and thread cycle measurements
* For each metric, it calculates the 10th, 50th and 90th percentiles, which represent the lower, middle and upper parts of the measurements
* This gives nine features, and another nine are added that are only active at the last position so the model can treat the final character differently

<img width="1300" height="796" alt="image" src="https://github.com/user-attachments/assets/13123075-f2fc-42d3-b3f8-132a3822943f" />

* The features are normalized by subtracting the median across candidates and dividing by a value based on the timing spread
* This lets the model compare candidates relative to each other instead of relying on their raw times
* The values are limited to between -20 and 20 so an extreme timing measurement has less influence

<img width="1300" height="830" alt="image" src="https://github.com/user-attachments/assets/2013740c-7ff4-4b62-83cc-0017cfbbf706" />

### Entry 3
* The scores function multiplies each feature by its corresponding weight and adds the results to get a score for each candidate
* The weights determine how much each timing feature affects the score, and the same weights are used for every candidate
* The probabilities function uses softmax to convert the scores into values that add up to one, which are used during training to calculate the error
* The choose function returns the index of the candidate with the highest score, which is then used to select the next character

<img width="1300" height="694" alt="image" src="https://github.com/user-attachments/assets/0e05f482-0016-46b8-acb2-6702bbc29cae" />

## Week 12

### Entry 1
* The fit function is where the model learns the weights used to score candidates
* The weights start at zero, and the training groups are shuffled and processed in batches of up to 32 groups
* Each complete pass through the training data is called an epoch
* The model compares its predicted probabilities with the correct candidate and uses the difference to calculate a gradient, which is used to adjust the weights

<img width="1300" height="1102" alt="image" src="https://github.com/user-attachments/assets/d064561b-a284-4531-b665-80da9e57dfe7" />

* Adam is used to update the weights by keeping track of previous gradients and squared gradients
* The learning rate controls the size of the updates
* L2 regularization discourages large weights so the model is less likely to rely too heavily on noise in the training data

<img width="1300" height="490" alt="image" src="https://github.com/user-attachments/assets/534babda-a308-4376-ae8a-336488327022" />

### Entry 2
* The train function trains models using three different L2 values: 0, 0.001 and 0.01
* Each model is evaluated using the validation data, and the model with the highest average character accuracy across passwords is selected
* Each password is counted equally in this average, and if two models tie, the one with the lower cross-entropy loss is selected
* The selected weights, feature names and training settings are saved in a JSON file so the model can be used later
* The test data is not used to choose the model

<img width="1442" height="1034" alt="image" src="https://github.com/user-attachments/assets/37e04fd1-f22f-43e9-bf3e-3ef5f5b5e49e" />

### Entry 3
* The recover_blind function uses the trained model to guess a password one character at a time
* It starts with an empty prefix, measures each possible next character and uses the saved weights to choose the candidate with the highest score
* The selected character is added to the prefix and the process repeats until the guessed password reaches the expected length
* The actual password is not passed into this function, so it has to make its choices using the measurements
* If it chooses an incorrect character, that character stays in the prefix and can affect the guesses at later positions

<img width="1403" height="626" alt="image" src="https://github.com/user-attachments/assets/b0a2bbc0-0d2b-416f-a945-0004cdc705aa" />

* The evaluate function tests the model on passwords that were kept out of training and validation
* It compares the model with a simpler method that chooses the candidate with the largest median timing
* Both methods are tested against the vulnerable checker and the fixed-work control to see whether the timing leak is helping them recover passwords
* It records both the number of correct characters and whether the complete password was successfully guessed, since getting most characters right is still an unsuccessful password guess

<img width="1728" height="932" alt="image" src="https://github.com/user-attachments/assets/5874a273-df50-4e5e-8699-eba0e1388392" />

# 04/23/2026
* Prepared for the final presentation.
* Made the slides. Practiced the slides.

# 04/16/2026
* I built a differential timing oracle in Rust that uses raw RDTSC cycle counting with _mm_lfence memory fences on both sides of the check, giving me cycle-accurate measurements instead of relying on system timers
* From there I implemented a z-score filter that throws out any samples beyond 3 standard deviations before taking the median, which strips out OS jitter and cache noise that would otherwise drown the signal
* I then built off that to do a character-by-character password recovery — for each position I measure every candidate in the charset against a baseline character, subtract the medians, and pick whichever character produces the largest positive timing delta, recovering the secret one byte at a time
<img width="665" height="418" alt="image" src="https://github.com/user-attachments/assets/ae11cf7e-8f07-474a-8d9f-03d568539345" />
* Alas it was not working correctly so I had to scrap it, but fortunately one of my other team members was able to get something similar working that we were able to use to get meaningful statistics from.

# 04/09/2026
* We discussed using the chip whisperer to work out another side channel attack. We weren't fully sure about what we would have to implement in order to pull off a side channel attack with the chip whisperer, so this meeting we decided that we would do research and then bring up the idea with the professors.
<img width="755" height="406" alt="image" src="https://github.com/user-attachments/assets/cb58414c-6455-41a3-814e-649d615f4577" />
* - ChipWhisperer is a fully open-source toolchain for hardware security research built around a capture board and a target board, made by NewAE Technology Inc.
- Focuses on power analysis using a device's power consumption as well as voltage and clock glitching attacks that briefly disrupt power or clock signals to cause unintended behavior like skipping a password check
- Primarily used to evaluate security of integrated circuits like microcontrollers and its open-source nature fosters collaboration across the hardware security community
- The Nano version uses a dedicated 8-bit ADC chip interfaced to a SAM4S microcontroller to sample the power rail and feed data back to the software for timing and frequency analysis while the target runs its algorithms
- A CPA attack on the Nano has been demonstrated to successfully extract a full AES 128-bit secret key by capturing power traces and correlating them with the Hamming weight of the S-box output, which ties directly into what we're doing with the code
- Ships with Jupyter-based documentation covering password bypass and AES attacks
- Modular design lets it run on other hardware like FPGA boards
- Power consumption model is based on Hamming distance of data being processed relative to a constant reference state
- SPA works when the leak is obvious enough for visual inspection, DPA and CPA use statistical analysis across many measurements
- Can also capture EM emissions from a target device which leak keys the same way power does
- Supports electromagnetic fault injection too where EM pulses are injected to induce faults
- The correlation attack in our code, computing SBOX[pt[i] XOR key_guess], grabbing Hamming weight, running Pearson correlation against timing — is the exact same methodology ChipWhisperer uses in hardware, just simulated in software instead of pulled physically off a real chip's power rail

* I have pasted my research into the wiki because that seemed like the easiest thing to do.

# 04/02/2026
<img width="649" height="407" alt="image" src="https://github.com/user-attachments/assets/63238efe-1bc5-4492-a3da-7e5b86ddae5d" />
* I looped over all 256 possible key byte candidates and for each one computed what the Hamming weight should be if that guess were correct.
* I then built off that to run a Pearson correlation between those predicted weights and the actual oracle timings I'd collected, scoring every guess.
* The guess with the highest correlation score I flagged as the recovered key byte — which collapses what would be a 2¹²⁸ brute-force search down to just 16 × 256 operations.

# 03/26/2026
* 
<img width="750" height="840" alt="image" src="https://github.com/user-attachments/assets/e90a572a-8e64-4229-9444-21a3d60219bc" />
* I built a timing oracle that XORs the plaintext byte with the key byte, then runs it through the S-box to extract the Hamming weight as my leakage signal.
* From there, I used that Hamming weight to construct a data-dependent timing delay, directly mimicking the cache-miss behavior you'd see in real hardware.
* I then layered in Gaussian noise on top of that to simulate CPU jitter, so the signal is realistic but still statistically recoverable with enough samples.

# 02/26/2026 - 03/19/2026
* I was busy with religious obligations in the month of Ramadan, I spoke with Sam about this in class briefly.

# 02/19/2026
* Met in the group meeting and discussed the possible side channel attacks against AES-128.
* We need to do some research into AES and how to compromise it and what we can do, as well as what would be an AES implementation that we can create that would be vulnerable to attack in a reasonable amount of time.
* Need to investigate black-box, block cipher, and other aspects of AES.

# 02/12/2026
* I ended up helping out for the Rust password checker. The Rust password checker was running and would assume that the password was a stored static string. It would check each character one after the next and would exit if there was anything that was not matching up. This was where the leak was present. 
<img width="539" height="399" alt="image" src="https://github.com/user-attachments/assets/bfe34009-70a0-438f-a0c3-20f44398eabf" />
* In the attack I helped in order to refine the attack script. The script generates a password based on the most likely character and appends it to the end of a best guess. The longer a password takes to return a fail means that more characters were correct. We ran into some issues with Rust types and updating variables in Rust since Rust variables are not mutable.
* The timer requires that after every check, the checker rest for several milliseconds (8 ms optimally) otherwise the attack executes on the order of nanoseconds and the timing implementation is unable to keep up. Future steps involve figuring out how to decrease the time, and possibly changing the implementation to counting clock cycles instead of measuring time elapsed.

# 02/05/2026
* We have decided to work on a password checker using a side-channel analysis of the time it takes to check a password and log in. We are splitting into two groups. One group, Carter and Estelle, will work on using Rust in order to execute this attack. Piper and I are using python to the same effect. The idea is to use a password checker that terminates when it finds a faulty character in a password. If we guess more correct values, it will take longer to terminate telling us that at least a few of our characters are correct.
* Did team-meeting to discuss preliminary ideas.

# 01/26/2026
* Finished up slides for Kickoff Presentation, divided the slides up and recorded the audio for the slides
* Set up meeting time for team and had our first meeting online, and decided on a time to meet in person each week
* Gave each person a responsibility to work on and started initial research

# 01/19/2026
* Divided into subteams and made a means of communications
* Worked on Kickoff Presentation

# 01/12/2026
* Did the Welcome Quiz and Team Selection quiz
* Went through the introduction presentation
* Joined the Security Team

# 08/21/2025
* Joined the Cyber-Physical Systems Discord
* Learned introductory information about power systems (i.e. substations, distribution systems)
* Learned about federates

# 08/28/2025
* Set up a time for the group to meet
* Submitted Welcome Quiz and Subteam Quiz
* Discussed initial plan for Security subteam

# 09/04/2025
* Presented kickoff presentation to class for network team
* Worked on Conclusions slide
* Listened to presentation of ROS/HELICS team

# 09/11/2025
* Met with Sam Litchfield regarding the future of the Security subteam

# 09/18/2025
* Began researching on existing device models in order to threat model.
* Initial step is to look at SEL-751 relay and find what exploits are currently in it

# 09/25/2025
* Researched on Masterpact MTZ circuit breaker. https://docs.google.com/document/d/1fMJtIl8VHr83QIbiypQGUMjSZ1i8g3dCZYMAzMZe8cg/edit?tab=t.0#heading=h.gdp9zy78n52o

# 10/02/2025
* Began to prepare for the Midterm Presentation and add slides

# 10/09/2025
* Was planning to present the slides, but was unable to due to personal circumstance

# 10/23/2025
* Spoke with Sam about different topics in cybersecurity to work on in the VIP project

# 10/30/2025
* Began research into DNP3 Secure and its applications
* Researched how it DNP3 is currently implemented in our project

# 11/13/2025
* Begin working on Final Presentation Slides
* Worked on making a script for the presentation

# 11/20/2025
* Presented the Final Presentation

# 11/27/2025
* Thanksgiving Break

# 12/01/2025
* Worked on and completed the Final Paper and ensured that it was submitted timely.