# Postmortem: the AI assistant as a partner

Maximiliano Acosta · BUAN 314

Ratings: **strong partner**, **useful with supervision**, or **left more to be desired**. Evidence comes from the prompt log.

## Task table

| Task | Rating | Evidence | What I had to supply or catch |
|---|---|---|---|
| Brainstorming research questions | Strong partner | [14] I asked which question fit best; the assistant recommended one. [15] I chose my question. | I chose the research question so the analysis had a clear focus from the start. |
| Refining the problem statements | Strong partner | [16] My draft: problems listed with target, missing drivers, unit and objective. [17] Revised version passed. | I wrote the three problem statements to frame the core issues the project needed to address. |
| Searching for data | Strong partner | [4] My three files were unsuitable. [5] I asked for the built-in browser and the files were downloaded. | I initially downloaded three files that turned out unsuitable, then asked to use the built-in browser so the right files could be retrieved. |
| Checking data viability | Useful with supervision | [8] The "rate will increase" target failed (0.12). [12] The script could not find the data file (wrong working directory). | I ran the R script in RStudio, worked through the folder path fix, and confirmed the dataset and correlation numbers matched. |
| Collecting data and recording provenance | Strong partner | [6] Repeated Census downloads under one file name. | I set up the project in RStudio (noting Overleaf for the PDF report), shared the course instructions, and saved the FBI, BLS, and Census files on my Mac. |
| Cleaning and preprocessing | Left more to be desired | [23] The audit showed an earlier claim about missing 2025 data for Florida and North Dakota was wrong. [24] I asked why other crimes appeared when the research is only about robbery. | I asked why other crimes showed up in the dataset, which helped flag what needed checking or cleaning. |
| Building the codebook | Strong partner | [26] The assistant wrote the codebook and wrangling log. | I supplied the underlying data sources and project context that shaped the codebook and wrangling log. |
| Exploratory analysis | Useful with supervision | [28] I gave my expectations and the assistant computed the tables. No problem is recorded in the log. | I wrote 12 pre-analysis guesses before looking at the data so we had expectations to test. I wrote 12 findings summarizing what the data showed once the EDA ran. |
| Prototyping the visualizations | Strong partner | [30] The assistant made six figures. No problem is recorded in the log. | I provided the research question, variables, and analytical goals that guided which figures were needed. |
| The interactive HTML report | Strong partner | [41] The page was built; rounding and label problems were fixed in testing. | I published the interactive report with GitHub Pages, setting it to use the main branch and the docs folder. |
| Regression models | Useful with supervision | [32] I wrote my four expectations first, then both models were fitted. | I predicted the direction of each model factor ahead of time before seeing the fitted results. |
| Version control and GitHub | Useful with supervision | [20] The upload was refused for lack of access. [21] It worked after I fixed access. | I created the public GitHub repository and connected it. |
| The replication package | Useful with supervision | [20] I had the assistant remove an AI-use statement written in my name. | I asked to remove the draft AI-use line from the README. |
| The static report in LaTeX | Strong partner | [36] I asked for a more professional format. [38] Table 3 was not mentioned in the text and was fixed. | I asked for a more professional format and reviewed the report, where the missing mention of Table 3 was caught and fixed. |
| Preparing the presentation | Not needed anymore | Announcement posted December 9: no asynchronous recorded presentation for project deliverables. | Not needed anymore |

## Six questions (about 500 to 800 words in all)

### Where was the assistant the strongest partner, and what about that task made it so?

The AI was strongest in gathering the data, condensing it, and providing feedback aligned with the project’s instructions. It was quick to generate code and troubleshoot screen errors when I ran into trouble. It also helped me navigate tools, explaining how to use applications and structure data inputs properly. Checking whether the files I downloaded matched my research question worked especially well because the assistant could quickly compare file contents against what the project needed, helping me spot early mismatches before spending hours building on unsuitable data.

### Where did it leave the most to be desired, and what did that cost you: time, a wrong turn, an error that nearly reached a report?

It left the most to be desired during file downloads and data setup, especially when getting the right files and bringing them into the workflow. Downloading files, saving them without overwriting earlier ones, and passing them through the chat took a lot of time before I could get to the core analysis. While it did not cause massive errors that wrecked everything, that back-and-forth cost valuable time and patience during setup and required extra effort to keep track of which version of a file I was working with.

### Describe one mistake by the assistant that you caught, and how you caught it. Then describe one you nearly missed.

When I ran the script in RStudio after following the setup steps, I saw an error on my screen saying the path did not exist for `data/raw/estimated_crimes_1979_2025.csv`. Instead of assuming the script had run cleanly, I noticed the missing-path error right away, sent the error back, and followed the working-directory steps to point RStudio to the right project folder so the script could run properly.

One mistake I nearly missed involved Table 3 (`[38]`), where the drafted text never actually mentioned the table. I did not catch that missing reference on my own at first, and it showed how easy it is for a text section to leave out a connection to a table unless you check both the prose and the tables side by side.

### Show one prompt from early in the project and one from late, for similar tasks. What changed in how you ask?

Early prompt (`[3]`): "continue, my class has been using r studio, in the instructions it also said to use leaf platform"

Late prompt (`[36]`): "make sure the format of it looks professional, and that ist is easy to read and understand. Be straight to the point [...]"

For a closer comparison of similar project tasks, look at how I directed formatting and report presentation earlier versus in [36]: earlier in the project ([3]), I asked to continue with RStudio and Overleaf ("leaf platform") for the class workflow, and later in [36], I asked for a more professional format that is easy to read and straight to the point. While [3] was about getting the right tools and platforms in place, [36] focused more specifically on how the written output should look and read. What changed in how I ask is that I now state clearer expectations about tone, readability, and polish for the deliverable itself rather than just setting up the workflow or moving to the next step.

### Which part of this project could you now do without an assistant? Which part could you not?

Without an assistant, I could now set up my research question, check whether data fits the topic, use RStudio with less hand-holding, and work across tools like GitHub and Overleaf for basic project organization and writing. I still could not easily do the heavy multi-script coding, complex statistical modeling, and full interactive HTML report generation on my own without much more time and technical practice. Relying on an assistant still helps speed up repetitive code writing, formatting, and catching small presentation gaps while I continue building independence.

### In three sentences, what would you tell a student starting this project next term?

Rely on AI for the heavy lifting, but always double-check that it is actually doing what you asked. Make sure you understand your research question and read relevant work so you can guide the AI with clear decisions. Keep your folders, data files, and chat notes organized from day one so nothing gets lost later.
