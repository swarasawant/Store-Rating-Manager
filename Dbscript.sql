CREATE TABLE storeRatingManager (
    listName VARCHAR2(100),
    email_id VARCHAR2(100) PRIMARY KEY,
    password VARCHAR2(100),
    last_password_modified DATE,
    role VARCHAR2(50),
    ratings_given NUMBER,
    store_name VARCHAR2(100),
    address VARCHAR2(200)
);

CREATE TABLE stores (
    storeName VARCHAR2(100) PRIMARY KEY,
    storeAddress VARCHAR2(200),
    overallRating NUMBER(3,2),
    storeNumber VARCHAR2(20),
    storeEmailId VARCHAR2(100),
    typeOfStore VARCHAR2(50),
    noOfYearsOfStore NUMBER
);


INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Jhanvi Lala', 'ulata@tandon-badal.net', '%#^H7LrMM7', TO_DATE('2025-04-12', 'YYYY-MM-DD'), 'Store Owner', 24, 'Sampath, Sarna and Shetty', '78, Krishnan, Deoghar 776561');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Rania Kibe', 'kadehiran@rattan.info', 'a2WMEg_u&e', TO_DATE('2025-04-23', 'YYYY-MM-DD'), 'System Administrator', 85, 'Chandran, Kannan and Devan', 'H.No. 91, Sahota Path, Ambala 028961');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Drishya Sur', 'vaidyaishaan@thakur.com', 'HC+9MdDirO', TO_DATE('2025-01-06', 'YYYY-MM-DD'), 'System Administrator', 29, 'Loyal PLC', '04/093, Shankar Road, Jorhat-598953');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Faiyaz Mani', 'rameshaarush@yahoo.com', ')%LQx&)mg2', TO_DATE('2025-03-01', 'YYYY-MM-DD'), 'Normal User', 56, 'Sandal LLC', '16, Baria Road, Danapur-857883');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Mohanlal Madan', 'vidur71@khanna.net', 'S)91Bkmoh_', TO_DATE('2024-04-20', 'YYYY-MM-DD'), 'Normal User', 79, 'Soman Group', '76/65, Vaidya Marg, Allahabad 277473');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Gokul Deshpande', 'vivaan89@mall-mall.info', 'zei0MtDr$0', TO_DATE('2024-02-03', 'YYYY-MM-DD'), 'Store Owner', 59, 'Bumb, Korpal and Koshy', '67/775, Apte Nagar, Dindigul 325791');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Kanav Kumer', 'kanav18@wagle-hayer.com', 'XylN7TUsV(', TO_DATE('2024-07-12', 'YYYY-MM-DD'), 'Normal User', 23, 'Batta-Rana', 'H.No. 01, Sankar Chowk, Tinsukia 983174');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Tiya Basak', 'rthakur@basu.com', 'A5JW7rdv+F', TO_DATE('2024-03-31', 'YYYY-MM-DD'), 'System Administrator', 64, 'Ramaswamy, Kota and Bajaj', '05/926, Babu Path, Chandigarh 730341');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Fateh Kuruvilla', 'iviswanathan@hotmail.com', '&+W2KW$fKr', TO_DATE('2024-07-27', 'YYYY-MM-DD'), 'Normal User', 14, 'Basu-Balay', '008, Chaudhry, Ghaziabad 855601');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Umang Ramanathan', 'kabiruppal@hotmail.com', '()rHcM4g+9', TO_DATE('2024-11-19', 'YYYY-MM-DD'), 'System Administrator', 86, 'Saraf Inc', '93/30, Saraf Marg, Motihari 128186');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Aarna Warrior', 'ishaanbarman@vasa.com', 'Q8@MiU@x%0', TO_DATE('2024-08-31', 'YYYY-MM-DD'), 'System Administrator', 2, 'Walia, Barad and Kale', '66/16, Anand, Durgapur-385368');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Zara Babu', 'fchoudhary@vora.com', '6h5iNQzh*L', TO_DATE('2024-04-17', 'YYYY-MM-DD'), 'System Administrator', 21, 'Contractor-Bhagat', 'H.No. 87, Loyal Street, Bilaspur-399093');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Ishaan Sanghvi', 'trisha87@hotmail.com', 'U7lKukfh_T', TO_DATE('2025-04-23', 'YYYY-MM-DD'), 'Normal User', 96, 'Rajagopal, Dash and Wagle', '63/39, Khalsa Nagar, Jaunpur 990449');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Myra Chaudhry', 'xkashyap@gmail.com', 'VSF6SHd2$8', TO_DATE('2025-06-23', 'YYYY-MM-DD'), 'System Administrator', 67, 'Hari Inc', 'H.No. 377, Bobal Street, Pudukkottai-586789');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Jayesh Barad', 'raunak38@hotmail.com', '5D7Fydkj_H', TO_DATE('2024-10-12', 'YYYY-MM-DD'), 'Store Owner', 44, 'Sood-Savant', '61/96, Roy Nagar, Bhimavaram 961230');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Indranil Mangat', 'bbala@gera-kar.org', 'd@0F1miH8$', TO_DATE('2025-03-17', 'YYYY-MM-DD'), 'Store Owner', 78, 'Doctor-Sagar', 'H.No. 93, Saran Nagar, Surendranagar Dudhrej 185942');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Tara Chacko', 'shraydey@gmail.com', '7Fc5FIzDg@', TO_DATE('2025-05-02', 'YYYY-MM-DD'), 'Normal User', 51, 'Sheth, Apte and Bahl', '24, Dube, Ongole-445029');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Manikya Kaur', 'upadhyaypiya@gmail.com', 'y^Z2Qh3+%1', TO_DATE('2025-02-18', 'YYYY-MM-DD'), 'Normal User', 28, 'Varty, Chand and Bajaj', '616, Talwar Street, Bidar-991149');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Zeeshan Saini', 'dhayre@rama-walla.com', '%T25M*p^sD', TO_DATE('2024-07-13', 'YYYY-MM-DD'), 'Normal User', 100, 'Dyal-Dube', 'H.No. 09, Batta Chowk, Raipur 364586');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Darshit Venkatesh', 'advik43@hotmail.com', 'm#5VxLjB$h', TO_DATE('2024-09-03', 'YYYY-MM-DD'), 'Store Owner', 45, 'Sanghvi-Hayer', 'H.No. 912, Kannan Chowk, Guntakal 878181');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Oorja Ramachandran', 'vritikadoshi@gmail.com', 'V0p^v2RyS6', TO_DATE('2025-08-27', 'YYYY-MM-DD'), 'System Administrator', 88, 'Shenoy-Dyal', 'H.No. 14, Bhavsar Nagar, Morena 111996');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Anahi Din', 'aradhyadhawan@yahoo.com', '&zK3TlRn3E', TO_DATE('2024-06-06', 'YYYY-MM-DD'), 'Store Owner', 9, 'Varghese LLC', 'H.No. 546, Bir Marg, Faridabad 552859');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Elakshi Toor', 'tarinireddy@chana.org', '(52I^Hyp^S', TO_DATE('2025-08-21', 'YYYY-MM-DD'), 'System Administrator', 78, 'Chada, Korpal and Dugar', '08, Sama Ganj, Mirzapur 686908');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Trisha Lall', 'gshenoy@yahoo.com', '(7kVhu9C8m', TO_DATE('2025-03-28', 'YYYY-MM-DD'), 'Store Owner', 60, 'Andra-Dhaliwal', 'H.No. 51, Bhandari Marg, Nagpur 081941');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Ranbir Kashyap', 'lavanya84@dhawan.org', 'WPNIODeT$5', TO_DATE('2024-02-15', 'YYYY-MM-DD'), 'Store Owner', 42, 'Sha, Thaker and Wali', '108, Rajagopal Zila, Kirari Suleman Nagar-728352');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Nakul Dara', 'bainsraghav@gill-karnik.com', '2^8o1#orhZ', TO_DATE('2024-02-12', 'YYYY-MM-DD'), 'System Administrator', 94, 'Verma, Sethi and Kothari', '63/39, Karan Road, Pallavaram 200358');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Samar Kuruvilla', 'comareva@gmail.com', '2sSDgh7d_B', TO_DATE('2025-02-05', 'YYYY-MM-DD'), 'Store Owner', 54, 'Rana, Rajagopalan and Kota', '908, Bobal Road, Raebareli 483271');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Lakshit Jha', 'amani54@balay.net', '^QKU3GTocY', TO_DATE('2025-02-04', 'YYYY-MM-DD'), 'Normal User', 24, 'Dani Group', '651, Badal Marg, Saharanpur 423435');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Kartik Mane', 'deoljiya@tandon.com', 'p*^5D@mj#+', TO_DATE('2025-08-04', 'YYYY-MM-DD'), 'Normal User', 36, 'Khalsa Group', 'H.No. 21, Deshpande Street, Kulti-884403');
INSERT INTO storeRatingManager (listName, email_id, password, last_password_modified, role, ratings_given, store_name, address)
VALUES ('Parinaaz Balay', 'ryangarde@gmail.com', '+6CCm231i1', TO_DATE('2025-07-04', 'YYYY-MM-DD'), 'Normal User', 60, 'Borde, Suresh and Tata', '52/400, Mannan Nagar, Pali-917217');

INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Salvi-Kamdar', '88, Kannan Circle, Allahabad 767998', 1.38, '9544931204', 'jsaxena@tandon.info', 'Clothing', 27);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Contractor LLC', 'H.No. 901, Gour Nagar, Kottayam-272226', 1.37, '5963261757', 'nganesh@verma.org', 'Pharmacy', 14);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Soni Group', '84, Banik Ganj, Junagadh-430060', 4.5, '2301484040', 'raonavya@dar.com', 'Restaurant', 17);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Divan-Ganesh', '80/592, Chaudry Marg, Gurgaon-821858', 3.62, '+915263286587', 'viswanathandishani@wali-virk.info', 'Grocery', 30);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Barman Ltd', '15/181, Sheth Zila, Aurangabad-060416', 3.14, '+917027892635', 'skhurana@basu-varghese.net', 'Bookstore', 34);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Mander-Kohli', '246, Datta Nagar, Ajmer-054152', 3.69, '+914418542478', 'bhardwajbaiju@lanka.biz', 'Clothing', 26);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Ramesh-Acharya', '918, Arora Nagar, Ongole 426381', 1.35, '+912361337169', 'manikya03@dara-master.com', 'Electronics', 32);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Mani, Viswanathan and Shenoy', '24/18, Sampath Circle, Ongole 753044', 3.47, '+916941502331', 'tdua@kari-ramachandran.com', 'Pharmacy', 11);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Sankaran Ltd', 'H.No. 821, Date Circle, Nanded 446475', 1.68, '+916294582009', 'charvisinha@kumer.com', 'Pharmacy', 35);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Ganesh-Seshadri', '624, Brar Nagar, Aizawl-497345', 2.37, '+914234306041', 'dubeymannat@bhatt.com', 'Bookstore', 20);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Bhattacharyya-Dass', '29/257, Krishnamurthy Chowk, Kavali-471504', 4.95, '+912132577367', 'lalasahil@hegde.com', 'Restaurant', 40);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Hans, Saini and Shan', '95/260, Dutta Nagar, Sri Ganganagar-756104', 1.65, '8873864343', 'shalv11@sathe.net', 'Grocery', 7);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Loke, Apte and Chowdhury', 'H.No. 85, Rout Zila, Noida 849373', 4.83, '03952384985', 'edar@bansal.com', 'Clothing', 47);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Kashyap, Mand and Sundaram', '54, Dayal Chowk, Cuttack 317411', 1.1, '02416214487', 'nirvi07@seshadri-dey.com', 'Grocery', 50);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Soman-Koshy', '779, Tata Ganj, Nanded 199142', 3.44, '03760199131', 'piya33@date.net', 'Electronics', 32);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Kaul, Vohra and Madan', '679, Chaudhuri Street, Kolkata-465523', 4.18, '5708229774', 'nitya87@magar.org', 'Clothing', 41);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Ghosh Group', 'H.No. 831, Loyal, Junagadh-124033', 2.23, '+911961393426', 'sekhonseher@taneja-chander.com', 'Restaurant', 8);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Rau Group', '338, Bir Path, Nangloi Jat 687535', 1.15, '04942001626', 'esaxena@badal.com', 'Grocery', 50);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Edwin, Kapadia and Bawa', '11, Saraf Zila, Chennai 633333', 3.96, '0655918219', 'myadav@kapur-goyal.com', 'Clothing', 25);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Raja PLC', '049, Bir Chowk, Guwahati-603759', 1.68, '1565149844', 'yakshit36@gopal.com', 'Grocery', 21);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Ramanathan-Balay', '920, Jhaveri Marg, Katihar-401111', 4.49, '+913731142572', 'aarush70@setty.com', 'Grocery', 26);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Din Ltd', '114, Shukla Road, Kozhikode 964665', 4.91, '+912624586273', 'aainabadami@kade.net', 'Restaurant', 21);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Badami, Talwar and Sachar', 'H.No. 727, Kurian, Muzaffarpur-085764', 2.73, '05241594020', 'wadhwayuvraj@babu.org', 'Grocery', 28);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Setty-Srinivas', '457, Ghose Marg, Ramagundam 087449', 1.87, '7367180011', 'mehul06@sachar.biz', 'Hardware', 5);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Saha PLC', 'H.No. 59, Bhagat Path, Silchar 684491', 2.09, '6835769162', 'zoya48@divan.com', 'Grocery', 15);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Dubey-Kashyap', '98/720, Rajagopalan Ganj, Bokaro 316712', 4.93, '03530636378', 'indranilvarma@doctor.com', 'Restaurant', 45);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Shanker-Soni', '35/956, Taneja Road, Bahraich-906025', 3.05, '+914422883247', 'sarkarehsaan@malhotra.com', 'Electronics', 12);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Gola and Sons', '841, Sachdeva Road, Malegaon-216020', 1.46, '+914200701886', 'sastrydarshit@bali-date.info', 'Bookstore', 26);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Johal, Lad and Aggarwal', '69/70, Raman, Morena 648443', 3.21, '2519645836', 'kvohra@mannan-dhar.info', 'Bookstore', 50);
INSERT INTO stores (storeName, storeAddress, overallRating, storeNumber, storeEmailId, typeOfStore, noOfYearsOfStore)
VALUES ('Sagar Ltd', '18/04, Char Marg, Saharanpur 970978', 1.22, '+915308884569', 'miraan21@konda.biz', 'Pharmacy', 2);

commit;