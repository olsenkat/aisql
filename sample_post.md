# Art Business

My database project models an example art business organization. This is an organization that hosts art, artists, and clients at a one base store/location, so location data is not needed. The database includes clients and artists - including contact information for all parties, and address and payment information for clients. The database furthermore includes relevent information about the artwork including price and material costs for the work, and its sale information.

<img src="schema.png">


## Query I thought it did well on

**Question**: Which Acrylic artwork pieces are available?

**GPT SQL Response**:
```sql
SELECT a.title, a.description, a.date_created
FROM artwork a
JOIN medium m ON a.medium_id = m.medium_id
JOIN status_art s ON a.status_id = s.status_id
WHERE m.medium_name = 'Acrylic' AND s.status_name = 'Available';
```

SQL Result is: [('Sunset on the Beach', None, '2022-01-29'), ('Passing of a Butterfly', None, '2022-10-10')]

**Friendly Response**: Here are the available acrylic artworks: "Sunset on the Beach" and "Passing of a Butterfly".


## Question that it tripped up on
The SQL part was mostly correct, but I think the question asked more for the artists actual name, not alias, which makes the response less user friendly. The raw query and friendly response give artist aliases when they should have given artist names (because that matches the client name).



Question: Which artists are also clients?

**GPT SQL Response**:
```sql
SELECT a.artist_id, a.alias
FROM artist a
JOIN client c ON a.artist_id = c.client_id;
```

SQL Result: [(4, 'adaniels'), (2, 'adean'), (3, 'tbair')]

**Friendly response**: Sure! The artists who are also clients are adaniels, adean, and tbair.

THe response I would have expected would have included artist's/client's first and last names (instead of alias), such as the artists who are clients are Afton Daniels, Annika Dean, and Taylor Bair. The alias name makes it difficult to determine who the individuals we are querying about actually are, just their alias for selling art.

I think that if I could get a more user-friendly answer if I use another prompting strategy (I will use the single domain double shot) and include a working example question (which gets the alias, first name, and last name of an artist who has not created artwork).

## Single Domain Double-shot
Interestingly enough, when the provided example working query returned only the alias of the artist, the single domain double shot strategy returned the same result as before, returning the alias name of the artist
However, when I added a working statement querying specifically for the artist's name from the person table (as well as the alias), the strategy learned that the artist name is important in artist queries, and returned more user-friendly results. Not only were the real names of the artists included, but it phrased the response nicer, specifying that these individuals are both artists and clients.

**Question (multi-shot)**: Which artists are also clients?

**GPT SQL Response**:
```sql
SELECT a.alias, p.first_name, p.last_name
FROM artist a
JOIN person p ON p.person_id = a.artist_id
JOIN client c ON c.client_id = p.person_id;
```

SQL Result: [('adean', 'Annika', 'Dean'), ('tbair', 'Taylor', 'Bair'), ('adaniels', 'Afton', 'Daniels')]

**Friendly response**: Annika Dean, Taylor Bair, and Afton Daniels are both artists and clients.

The single-domain double-shot prompt improved the response of the question significantly, but only when helpful queries were given. When an unhelpful query was given, the response was the same, but when the query taught the strategy that the artist name was important, this prompt worked wonderfully!


## Conclusion
My findings were that chatgpt is pretty good at creating SQL queries, but does have some bugs. I found that there were difficulties when I capitalized certain words vs left them lowercase - in natural language, case should not matter, but the query didn't check for different cases when provided with a string. My database also had various prices associated with the artwork, like listed_price and price_sold. Chatgpt had a difficult time determining what each one meant, and would sometimes return listed prices when prompted to return actual prices. Overall though, chatgpt is fairly good at providing relative data, but is not something that should be relied upon for complete truth, as it  gives erroneous answers at times
