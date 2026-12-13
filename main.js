require('dotenv').config();
const { Client, GatewayIntentBits, Events, EmbedBuilder } = require('discord.js');
const { exec } = require('child_process');

const client = new Client({
    intents: [GatewayIntentBits.Guilds, GatewayIntentBits.GuildMessages, GatewayIntentBits.MessageContent]
});

client.once('ready', () => { 
    console.log('Zalogowano jako ${client.user.tag}');
});

client.on(Events.InteractionCreate, async interaction => {
    if (!interaction.isChatInputCommand()) return;

    if (interaction.commandName === 'whoami') {
        exec('whoami', (err, stdout) => {
            console.log("STDOUT:", stdout);
            console.log("STDERR:", stderr);
            interaction.reply(stdout);
        });
    }

    if (interaction.commandName === 'panel') {
        const panel = new EmbedBuilder()
            .setColor(0x8000ff)
            .setTitle('Panel Administratora')
            .setDescription('Dostepne funkcje systemu Linux')
            .addFields(
                {name: 'UFW', value: '`/ufw` - zarzadzanie UFW'},
                {name: 'SSH', value: '`/ssh` - zarzadzanie SSH'},
                {name: 'Grupy', value: '`/groups` - Zarzadzanie grupami'},
                {name: 'Uprawnienia', value: '`/chmod` - nadawanie uprawnien'},
                {name: 'Kopie zapasowe', value: '`/backup` - tworzenie backup-u'},
                {name: 'Logi', value: '`/logs` - wyswietlanie logow'},
                {name: 'Raporty', value: '`/report` - raport systemowy'},
                {name: 'Kto jest zalogowany', value: '`/whoami` - mowi jako kto jestes zalogowany'},
                {name: 'Tworzenie uzytkownka', value: '`/useradd` - tworzy uzytkownika'},
                {name: 'Usuwanie uzytkownika', value: '`/deluser` usuwa uzytkownika'}
            )
            .setFooter({ text: 'Castellan Linux Administrator Bot'});
        await interaction.reply({ embeds: [panel]});
    };

    if (interaction.commandName === 'chmod') {
        const sciezka = interaction.options.getString('sciezka');
        const nazwa =  interaction.options.getString('nazwa');
        const upr =  interaction.options.getString('upr');
        exec(`./chmod.sh ${sciezka} ${upr} ${nazwa}`, (err, stdout, stderr) => {
            console.log("STDOUT:", stdout);
            console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(`\`\`\`${stdout}\`\`\``);
                }
        });
    };

    //if (interaction.commandName === 'backup') {
            // Tutaj ty musisz zrobic krycha
   // };

    if (interaction.commandName === 'ufw') {
        const opcja = interaction.options.getString('opcja');
        const port = interaction.options.getString('port');
        exec(`./ufw.sh ${opcja} ${port}`, (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(`\`\`\`${stdout}\`\`\``);
                }

    });
};
    
    if (interaction.commandName === 'report') {
        exec(`./report.sh`, (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    console.log(stdout.length);
                    interaction.reply(
                        `\`\`\`\n${stdout.substring(0, 1900)}\n\`\`\``
                    );
                }
                
            });
    };
    
    if (interaction.commandName === 'logs') {
         exec(`./logs.sh`,
            (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
            if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(stdout || 'logi zostaly udostepnione');
                }
            }
         );
    };
    
    if (interaction.commandName === 'useradd') {
        const username = interaction.options.getString('username');
        console.log('Dodanie:', username);
        exec(`./adduser.sh ${username}`,
            (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(stdout || 'Uzytkownik wlasnie zostal dodany... Nya :3');
                }
                
            }
        );
    };
    
    if (interaction.commandName === 'deluser') {
        const username = interaction.options.getString('username');
        const odp = interaction.options.getString('odp');
        console.log('Dodanie:', username);
        console.log('Dodanie:', odp);
        exec(`./deluser.sh ${username} ${odp}`,
            (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(stdout || 'Uzytkownik wlasnie zostal wyzucony... UwU');
                }
            }
        );
    };

    if (interaction.commandName === 'sshstatus') {
        const number = interaction.options.getString('number');
        console.log('Wykonywanie polecenia:', number);
        exec(`./ssh.sh ${number}`,
            (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(stdout || 'Polecenie SSH zostalo wykonane pomyslnie');
                }
            }
        );
    };

    if (interaction.commandName === 'groups') {
        const username = interaction.options.getString('username');
        const group = interaction.options.getString('group');
        const number = interaction.options.getString('number');
        console.log('Dodanie:', username);
        console.log('Dodanie:', group);
        console.log('Dodanie:', number);
        exec(`./groups.sh ${number} ${group} ${username}`,
            (err, stdout, stderr) => {
                console.log("STDOUT:", stdout);
                console.log("STDERR:", stderr);
                if (err) {
                    return interaction.reply(`Blad: ${err.message}`);
                } else {
                    interaction.reply(stdout || 'Polecenie zostalo wykonane pomyslnie');
                }
            }
        );
    };
});

console.log(process.env.TOKEN);
client.login(process.env.TOKEN);