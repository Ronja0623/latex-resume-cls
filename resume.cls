%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% resume.cls — A minimal LaTeX class for single-page résumés
%
% Based on the resume class by Trey Hunner
% Original source : https://github.com/treyhunner/resume 
%
% This file has been further modified by Ronja0623 with the following changes:
%   - Replaced \address with a flexible \contactinfo system
%   - Added xcolor and hyperref support
%   - Improved inline documentation
%
% Original license (Trey Hunner):
%   Copying and distribution of this file, with or without modification,
%   are permitted in any medium without royalty provided the copyright
%   notice and this notice are preserved.  This file is offered as-is,
%   without any warranty.
%
% Further modifications are released under the MIT License.
% See LICENSE for details.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/04/08 v0.10.0 Resume class]

%% Usage:
%%   \documentclass{resume}
%%
%% This class is built on top of the standard 'article' class (11pt, letterpaper).
%% It provides helper commands and environments for typesetting a professional
%% résumé with consistent formatting.

\LoadClass[11pt,letterpaper]{article}

%----------------------------------------------------------------------------------------
% PACKAGES
%----------------------------------------------------------------------------------------

\RequirePackage[left=0.55in, right=0.55in, top=0.45in, bottom=0.45in]{geometry} % Page margins
\RequirePackage[parfill]{parskip}   % No paragraph indentation; blank line between paragraphs
\RequirePackage{array}              % Extended column definitions in tables
\RequirePackage{ifthen}             % Conditional logic (\ifthenelse)
\RequirePackage{xcolor}             % Colour support (available for user customisation)
\RequirePackage[hidelinks]{hyperref}% Clickable hyperlinks with no visible boxes

%----------------------------------------------------------------------------------------
% HYPERLINK STYLE
%----------------------------------------------------------------------------------------

\hypersetup{
  colorlinks = true,
  urlcolor   = blue,
}

%----------------------------------------------------------------------------------------
% PAGE STYLE
%----------------------------------------------------------------------------------------

%% Remove headers and footers — resumes rarely need page numbers.
\pagestyle{empty}

%----------------------------------------------------------------------------------------
% NAME & CONTACT COMMANDS
%----------------------------------------------------------------------------------------

%% \name{Full Name}
%%   Store the applicant's name; printed in the document header.
\def\name#1{\def\@name{#1}}
\def\@name{}

%% Separator placed between successive contact items.
\def\contactinfosep{\quad$\diamond$\quad}

%% Internal token list that accumulates all contact items.
\def\@contactitems{}
\newif\if@contactfirst
\@contactfirsttrue

%% \contactinfo{<item>}
%%   Append one contact item (e.g. email, phone, URL).
%%   A diamond separator is automatically inserted between items.
%%   Call this command once per item in the preamble or before \begin{document}.
\def\contactinfo#1{%
  \if@contactfirst
    \g@addto@macro\@contactitems{#1}%
    \@contactfirstfalse
  \else
    \g@addto@macro\@contactitems{\contactinfosep #1}%
  \fi
}

%% \printcontactinfo — Render all collected contact items in a centred block.
\def\printcontactinfo{%
  \begin{center}
    \@contactitems
  \end{center}
}

%% \printname — Render the applicant's name in large, bold, uppercase text.
\def\printname{%
  \begin{center}
    \MakeUppercase{\namesize\textbf{\@name}}
  \end{center}
  \nameskip
}

%----------------------------------------------------------------------------------------
% DOCUMENT HEAD
%----------------------------------------------------------------------------------------

%% Automatically print name and contact info at the start of the document.
\AtBeginDocument{%
  \printname
  \printcontactinfo
}

%----------------------------------------------------------------------------------------
% SECTION ENVIRONMENT — rSection
%----------------------------------------------------------------------------------------

%% \begin{rSection}{Section Title}
%%   …content (typically one or more rSubsection environments)…
%% \end{rSection}
%%
%% Produces an uppercase, bold heading followed by a horizontal rule.
%% Content is wrapped in a list for consistent left/right indentation.

\newenvironment{rSection}[1]{%
  \MakeUppercase{\textbf{#1}}
  \sectionlineskip
  \hrule
  \begin{list}{}{%
    \setlength{\leftmargin}{0.5em}%
    \setlength{\rightmargin}{0.5em}%
  }
  \item[]
}{%
  \end{list}
}

%----------------------------------------------------------------------------------------
% SUBSECTION ENVIRONMENT — rSubsection
%----------------------------------------------------------------------------------------

%% \begin{rSubsection}{Title}{Organisation}{Location}{Date}
%%   \item Description line …
%% \end{rSubsection}
%%
%% Arguments:
%%   #1 — Title (bold)         e.g. "Research Intern", "M.S. in Computer Science"
%%   #2 — Organisation/Link    e.g. "NICT", "\href{…}{Company}" (omitted when empty)
%%   #3 — Location (italic)    e.g. "Tokyo, Japan" (right-aligned, omitted when empty)
%%   #4 — Date range           e.g. "Aug. 2025 -- Oct. 2025" (omitted when empty)
%%
%% Any argument can be left empty ({}) and will be silently skipped.
%% Body items are typeset as a compact bulleted list (centred dot).

\newenvironment{rSubsection}[4]{%
  \noindent
  {\textbf{#1}}%
  \ifthenelse{\equal{#2}{}}{}{\hspace{0.5em}{#2}}%
  \hfill
  \ifthenelse{\equal{#3}{}}{}{\textit{#3}}%
  \ifthenelse{\equal{#4}{}}{}{\hspace{0.5em}{#4}}%
  \begin{list}{$\cdot$}{\leftmargin=1em \rightmargin=0em}
    \itemsep -0.5em \vspace{-0.5em}
}{%
  \end{list}
}

%----------------------------------------------------------------------------------------
% SPACING DEFINITIONS
%----------------------------------------------------------------------------------------

%% Adjust these values to fine-tune vertical spacing throughout the resume.
\def\namesize{\huge}              % Font size for the applicant's name
\def\sectionlineskip{\vspace{0.5em}}  % Space between section title and rule
\def\nameskip{\vspace{0.25em}}        % Space below the name block
\def\sectionskip{\vspace{0.2em}}      % (Reserved) space before/after sections
\def\subsectionskip{\vspace{0.1em}}   % (Reserved) space before/after subsections