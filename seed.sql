USE kari;


INSERT INTO
    clients (
        nom,
        prenom,
        telephone,
        email,
        ville,
        date_permis,
        source,
        remarque
    )
VALUES
    (
        'El Amrani',
        'Karim',
        '0612345601',
        'karim.elamrani@exemple.ma',
        'Nador',
        '2015-06-12',
        'Facebook',
        NULL
    ),
    (
        'Benali',
        'Sara',
        '0623456702',
        'sara.benali@exemple.ma',
        'Nador',
        '2019-03-04',
        'bouche-a-oreille',
        NULL
    ),
    (
        'Ouazzani',
        'Mehdi',
        '0634567803',
        'mehdi.ouazzani@exemple.ma',
        'Selouane',
        '2012-11-20',
        'passage',
        NULL
    ),
    (
        'Haddou',
        'Nadia',
        '0645678904',
        'nadia.haddou@exemple.ma',
        'Nador',
        '2020-09-15',
        'Facebook',
        NULL
    ),
    (
        'Martin',
        'Julien',
        '0656789005',
        'julien.martin@exemple.fr',
        'Lyon',
        '2010-01-08',
        'Booking',
        NULL
    ),
    (
        'Ait Brahim',
        'Youssra',
        '0667890106',
        'youssra.aitbrahim@exemple.ma',
        'Zaio',
        '2018-07-30',
        'bouche-a-oreille',
        NULL
    ),
    (
        'Tahiri',
        'Omar',
        '0678901207',
        'omar.tahiri@exemple.ma',
        'Nador',
        '2016-05-22',
        'passage',
        'bon client'
    ),
    (
        'Rahmouni',
        'Imane',
        '0689012308',
        'imane.rahmouni@exemple.ma',
        'Al Hoceima',
        '2021-02-11',
        'Instagram',
        NULL
    ),
    (
        'Garcia',
        'Lucia',
        '0690123409',
        'lucia.garcia@exemple.es',
        'Malaga',
        '2014-10-03',
        'Booking',
        'visiteuse MRE amie'
    ),
    (
        'Bouzid',
        'Anas',
        '0601234510',
        'anas.bouzid@exemple.ma',
        'Nador',
        '2022-12-01',
        'Facebook',
        'jamais loue'
    );