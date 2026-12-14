require('dotenv').config();
const { REST, Routes } = require('discord.js');

const commands = [
    {
        name: 'whoami', description: 'Shows Linux current user'
    },
    {
        name: 'panel', description: 'Shows Administrator panel'
    },
    {
        name: 'useradd', description: 'Tworzy nowego uzytkownika', options: [
            {
                name: 'username', 
                description: 'Nazwa uzytkownika', 
                type: 3, //string
                required: true
            },
            {
                name: 'password',
                description: 'Haslo dla uzytkownika',
                type: 3,
                required: true
            }
        ]
    },
    {
        name: 'deluser', description: 'Usuwa uzytkownika', options: [
            {
                name: 'username', 
                description: 'Nazwa uzytkownika', 
                type: 3, //string
                required: true
            },
            {
                name: 'odp', 
                description: 'czy usunac tez jego katalog? [t/n]', 
                type: 3, //string
                required: true
            }
        ]
    },
    {
        name: 'report', description: "Tworzy raport od Linuxa"
    },
    {
        name: 'logs', description: "Pokazuje co zrobil ostatnio administrator"
    },
    {
        name: 'groups', description: "Tworzy,usuwa jak i dodaje do grupy", options: [
            {
                name: 'group',
                description: 'wybieranie grupy',
                type: 3,
                required: true
            },
            {
                name: 'number',
                description: ' 1. Dodac uzytkownika do grupy 2. Usunac uzytkownika z grupy 3. Dodac grupe 4. Usunac grupe',
                type: 3,
                required: true
            },
            {
                name: 'username', 
                description: 'Nazwa uzytkownika', 
                type: 3, //string
                required: false
            },
        ]
    },
    {
        name: 'sshstatus', description: 'Menu zarzadania SSH', options: [
            {
                name: 'number',
                description: 'podaj numer zadania (w razie potrzeby skorzystaj z /panelssh)',
                type: 3,
                required: true

            },
        ]
    },
    {
        name: 'ufw', description: 'Menu zarzadania UFW', options: [
            {
                name: 'opcja',
                description: '1. allow 2. deny 3. delete 4. enable 5. disable 6. status',
                type: 3,
                required: true

            },
            {
                name: 'port',
                description: 'Podaj port na ktorym ma wykonac sie operacja',
                type: 3,
                required: false
            },
        ]
    },
    {
        name: 'chmod', description: 'Uprawnienia dla folderow', option: [
            {
                name: 'sciezka',
                description: 'sciezka do pliku',
                type: 3,
                required: true
            },
            {
                name: 'nazwa',
                description: 'nazwa pliku',
                type: 3,
                required: true
            },
            {
                name: 'upr',
                description: 'Uprawnienia do nadania np(750)',
                type: 3,
                required: true
            },
        ]
    },
    {
        name: 'panelssh',
        description: 'Wyswietla panel dla Uslugi SSH',
    },
    {
        name: 'backup', description: 'Robi Backup... wow co?'
    },


];

const rest = new REST({ version: '10'}).setToken(process.env.TOKEN);

(async () => {
    await rest.put(Routes.applicationGuildCommands(process.env.CLIENT_ID, process.env.GUILD_ID),{ body: commands});
    console.log('Slash command registered');
})();
