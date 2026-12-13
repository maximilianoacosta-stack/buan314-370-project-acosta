# Postmortem: the AI assistant as a partner

Maximiliano Acosta · BUAN 314-370

Ratings: **strong partner**, **useful with supervision**, or **left more to be desired**. Evidence comes from the prompt log.

## Task table

| Task | Rating | Evidence | What I had to supply or catch |
|---|---|---|---|
| Brainstorming research questions | Strong partner | [14] I asked which question fit best; the assistant recommended one. [15] I chose my question. | I chose the research question so the analysis had a clear focus from the start. |
| Refining the problem statements | Strong partner | [16] My draft: problems listed with target, missing drivers, unit and objective. [17] Revised version passed. | I wrote the three problem statements to frame the core issues the project needed to address. |
| Searching for data | Strong partner | [4] My three files were unsuitable. [5] I asked for the built-in browser and the files were downloaded. |  |
| Checking data viability | Useful with supervision | [8] The "rate will increase" target failed (0.12). [12] The script could not find the data file (wrong working directory). | I ran the R script in RStudio, worked through the folder path fix, and confirmed the dataset and correlation numbers matched. |
| Collecting data and recording provenance | Strong partner | [6] Repeated Census downloads under one file name. | I set up the project in RStudio (noting Overleaf for the PDF report), shared the course instructions, and saved the FBI, BLS, and Census files on my Mac. |
| Cleaning and preprocessing | Left more to be desired | [23] The audit showed an earlier claim about missing 2025 data for Florida and North Dakota was wrong. [24] I asked why other crimes appeared when the research is only about robbery. | I asked why other crimes showed up in the dataset, which helped flag what needed checking or cleaning. |
| Building the codebook | Strong partner | [26] The assistant wrote the codebook and wrangling log. |  |
| Exploratory analysis | Useful with supervision | [28] I gave my expectations and the assistant computed the tables. No problem is recorded in the log. | I wrote 12 pre-analysis guesses before looking at the data so we had expectations to test. I wrote 12 findings summarizing what the data showed once the EDA ran. |
| Prototyping the visualizations | Strong partner | [30] The assistant made six figures. No problem is recorded in the log. |  |
| The interactive HTML report | Strong partner | [41] The page was built; rounding and label problems were fixed in testing. |  |
| Regression models | Useful with supervision | [32] I wrote my four expectations first, then both models were fitted. | I predicted the direction of each model factor ahead of time before seeing the fitted results. |
| Version control and GitHub | Useful with supervision | [20] The upload was refused for lack of access. [21] It worked after I fixed access. | I created the public GitHub repository and connected it. |
| The replication package | Useful with supervision | [20] I had the assistant remove an AI-use statement written in my name. | I asked to remove the draft AI-use line from the README. |
| The static report in LaTeX | Strong partner | [36] I asked for a more professional format. [38] Table 3 was not mentioned in the text and was fixed. |  |
| Preparing the presentation | Not needed anymore | Announcement posted December 9: no asynchronous recorded presentation for project deliverables. | Not needed anymore |

## Six questions (about 500 to 800 words in all)

### Where was the assistant the strongest partner, and what about that task made it so?

The AI was strongest in gathering the data, condensing it and providing me feedback according to the project’s instructions. It was swift to provide me code and help with errors on my screen. It also helped me navigate the applications, explaining to me how to use and input data. It helped me figure out whether or not the data I downloaded was compatible with my research question.

### Where did it leave the most to be desired, and what did that cost you: time, a wrong turn, an error that nearly reached a report?

It took me a lot of time to download the files and then input them into the chat and have it figure it out and help me gather the important details of it. It didn’t have too many errors to be worried about that required a lot of time.

### Describe one mistake by the assistant that you caught, and how you caught it. Then describe one you nearly missed.

I caught an outlier that I then noticed and told it to clean the data per these expectations and it provided me a reason why I didn’t do it in the first place. Since the presentation was dropped, the AI was following the instructions about the presentations as well and was wasting time figuring that out.

### Show one prompt from early in the project and one from late, for similar tasks. What changed in how you ask?


### Which part of this project could you now do without an assistant? Which part could you not?

I could do the data analysis, and I could use RStudio with less help. I can use the other applications like GitHub and Overleaf. I can create my research question and identify if the data works well.

### In three sentences, what would you tell a student starting this project next term?

Rely on AI for all the heavy lifting; you just double-check that it is doing what you are asking it to do. Make sure you understand your research question and read research papers to help you understand so you can direct the AI. Keep everything organized from the very start, from the folders, the data, and the chats.
