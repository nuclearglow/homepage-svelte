import type { LinkItem } from '$lib/types';

/** Banner */
// Banner text
export const banner = `
\t _   _      _ _
\t| | | |    | | |
\t| |_| | ___| | | ___
\t|  _  |/ _ \\ | |/ _ \\
\t| | | |  __/ | | (_) |
\t\\_| |_/\\___|_|_|\\___/


> Nice to meet you!

> I'm Sven Vowe
\t* Principal Consultant (IT/AI)
\t* Software Engineer
\t* Full Stack Platform Developer

> Reach me here:`;

export const footer = `
> Have a nice day !\n
`;

export const contacts: LinkItem[] = [
  {
    text: '\t* email',
    link: 'mailto:svenvowe@gmail.com',
  },
  {
    text: '\t* github',
    link: 'https://github.com/nuclearglow',
  },
  {
    text: '\t* linkedin',
    link: 'https://www.linkedin.com/in/svenvowe/',
  },
  {
    text: '\t* xing',
    link: 'https://xing.to/svenvowe',
  },
];

export const prompt = `~ % `;
