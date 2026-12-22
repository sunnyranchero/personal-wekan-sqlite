# Personal Wekan Sqlite Repo

I wanted to learn how to run a local docker compose version of the Wekan app, so I made one.
This is not meant to be a professional level project. This was simply a personal learning project.

I left my notes in the yaml to show that it was not AI generated but rather typed as I was learning it. However, I did use AI to help research things that were not as clear as I would have liked.
There are blocks that came directly from the Wekan docs for setting up the sqlite database connection.
I think this is also the first time I've interacted with ferretdb. At this time, I had no exposure to Mongodb so I did not really understand at first that ferretdb was used to convert the Mongo calls to sql usable calls.

I've included some images to showcase the working copy. This is to be used as a stepping stone for a personal homelab aimed at creating more portfolio type projects.

I've confirmed that I am able to do a `docker compose down` and a `docker compose up -d` without losing data.
I've also made sure that the bash scripts function as intended.

One of the biggest takeaways that I've learned here is that AI is a great tool to use but it does make mistakes. It is best to always follow the approach of understanding how the technology works manually so you can help guide it to do what you need it to: research, code alongs, iterating, etc. If you don't understand how the technology works, you can't expect AI to do what you want.


## Screenshots

### Demo Image 1
![Wekan Demo Image 1](docs/images/demoimage1.png)

### Demo Image 2
![Wekan Demo Image 2](docs/images/demoimage2.png)
