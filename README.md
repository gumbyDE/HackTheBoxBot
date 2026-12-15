# AntiSec HackTheBox bot.

Automatically creates channels for upcoming boxes.

Needs a .env file with two entries:

```
HACKTHEBOX_TOKEN=hacktheboxtoken
DISCORD_TOKEN=discordtoken
```

Run as docker using:
```commandline
sudo docker build -t hacktheboxbot .
sudo docker run --env-file /path/to/your/.env -d hacktheboxbot
```

If you don't know how to setup a bot, follow this tutorial:
https://realpython.com/how-to-make-a-discord-bot-python/