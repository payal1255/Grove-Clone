
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
  
}

class _HomepageState extends State<Homepage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _categoriesKey = GlobalKey();
  bool _isImageVisible = false;
  final GlobalKey _aboutKey = GlobalKey();//about

  final GlobalKey _shopKey = GlobalKey(); // For Shop section
  final GlobalKey _blogKey = GlobalKey(); // For Blog section
final GlobalKey _faqKey = GlobalKey(); // ✅ Defined in your class
final GlobalKey _reviewsKey = GlobalKey();//reviews..







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        bottom: PreferredSize(
          preferredSize: const Size(0, 5),
          child: Column(
            children: const [
              Divider(
                height: 1,
                thickness: 1,
                color: Colors.grey,
              ),
            ],
          ),
        ),
        title: Container(
          padding: const EdgeInsets.all(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Grove',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  width: 800,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
  onTap: () {
    Scrollable.ensureVisible(
      _aboutKey.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  },
  child: const Text(
    'About',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
  ),
),

                      const SizedBox(width: 20),
                      InkWell(
                        onTap: () {
                          Scrollable.ensureVisible(
                            _categoriesKey.currentContext!,
                            duration: const Duration(seconds: 1),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text(
                          'Collections',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(width: 20),
                      InkWell(
  onTap: () {
    Scrollable.ensureVisible(
      _shopKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  },
  child: const Text(
    'Shop',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
  ),
),

                      // const Text(
                      //   'Shop',
                      //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      // ),
                      const SizedBox(width: 20),
                      // const Text(
                      //   'Blogs',
                      //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      // ),
                                            InkWell(
  onTap: () {
    Scrollable.ensureVisible(
      _blogKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  },
  child: const Text(
    'Blogs',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
  ),
),

                      const SizedBox(width: 20),
                      // const Text(
                      //   'FAQs',
                      //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      // ),
                      
   InkWell(
  onTap: () {
    Scrollable.ensureVisible(
      _faqKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  },
  child: const Text(
    'FAQ',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
  ),
),


                      const SizedBox(width: 20),
                      // const Text(
                      //   'Reviews',
                      //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      // ),
                      InkWell(
  onTap: () {
    Scrollable.ensureVisible(
      _reviewsKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  },
  child: const Text(
    'Reviews',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
  ),
),

                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 11, 11, 11),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                'Contact Us',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white,),
              ),
            ),
          ),
        ],
      ),

      // MAIN BODY with scroll.................................................................
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  // width: 1000,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 300, right: 0, top: 0),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 50),
                            const Text(
                              'Bringing the beauty of nature \n to your doorstep',
                              style: TextStyle(
                                fontSize: 30,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 30),
                            Container(
                              width: 900,
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    child: Image.asset(
                                      'assests/images/img1.jpg',
                                      height: 200,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  SizedBox(
                                    width: 300,
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 20),
                                          child: Text(
                                            'What started as a small seed of an idea has blossomed into a thriving online oasis where plant enthusiasts & nature lovers alike can find inspiration, guidance.',
                                            style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 30),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 20),
                                          child: ElevatedButton(
                                            onPressed: () {},
                                            style: ElevatedButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                                              backgroundColor: Colors.black,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5.0),
                                              ),
                                            ),
                                            child: const Text('Shop Now'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 300,
                              width: 600,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _infoBox(' 940+\nHappy Customer'),
                                  _infoBox('  700+\nType of Plants'),
                                  _infoBox('  230+\nUnique Plants'),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Image.asset(
                            'assests/images/img2.jpg',
                            height: 700,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🟨 CATEGORY SECTION......................................................
                const SizedBox(height: 50),
                KeyedSubtree(
                  key: _categoriesKey,
                  child: Column(
                    children: [
                      const Text(
                        'Collection \n Our Products ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _collectionCard('collection1.jpg', 'Flowerpot Garden\n \$ 21.00 USD'),
                          _collectionCard('collection2.jpg', 'Monstera Deliciosa\n \$ 31.00 USD'),
                          _collectionCard('collection3.jpg', 'Orchid Opulence\n\$ 31.00 USD'),
                          _collectionCard('collection4.jpg', 'Houseplant Philippine\n \$ 21.00 USD'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                // 🟨 IMAGE SECTION..........................................................
Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // LEFT SIDE IMAGE (ss1.png)
    Expanded(
      flex: 1,
      child: Container(
        height: 400, // You can adjust height
        child: Image.asset(
          'assests/images/ss1.png',
          fit: BoxFit.cover,
        ),
      ),
    ),

    const SizedBox(width: 20),

    // RIGHT SIDE (ss2.png + ss3.png stacked)
    Expanded(
      flex: 1,
      child: Column(
        children: [
          Container(
            height: 190,
            child: Image.asset(
              'assests/images/ss2.png',
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 190,
            child: Image.asset(
              'assests/images/ss3.png',
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    ),
  ],
),
const SizedBox(height: 80),

                            // 🟨 PARAGRAPH SECTION.................................................
KeyedSubtree(
  key: _aboutKey, // <-- links with InkWell
  child: Center(
    child: Container(
      width: 900,
      height: 500,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.yellow[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Personalized guidance for your greenery\nneeds',
            style: TextStyle(
              fontSize: 30,
              color: Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'At Grove, we understand that every plant lover has unique needs and preferences. That\'s why we offer personalized guidance to help you choose the perfect plants for your space. Whether you\'re a seasoned gardener or just starting out, our team is here to assist you in finding the right greenery that suits your lifestyle.',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          ),
          SizedBox(height: 20),

          // Features list
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.safety_check),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(' Quality products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(' It is a long established fact that a reader.', style: TextStyle(fontSize: 16)),
                ],
              ),
            ],
          ),

          SizedBox(height: 20),
          Row(
            children: [
            Icon(Icons.safety_check),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Delivery to your door', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                   Text('Better mental wellbeing and happiness', style: TextStyle(fontSize: 16)),
                ],
              ),
        
            ],
          ),
          
          SizedBox(height: 20),
          Row(
            children: [
             Icon(Icons.safety_check),
              Column(
               mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
        
                  Text(' Supply seeds', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                   Text(' Vibrant flowers to flavorful herbs.', style: TextStyle(fontSize: 16)),
                ],
              ),
             
            ],
          ),
          
        ],
      ),
    ),
  ),
),

                
                // 🟨 EXPLORE PRODUCTS ..........SHOP....................................
const SizedBox(height: 50),
KeyedSubtree(
  key: _shopKey,
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      children: [
        Center(
          child: Text(
            'Explore Our Products\n Latest Products',
            style: TextStyle(
              fontSize: 30,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _collectionCard('Products1.jpg', 'Flowerpot Garden\n \$ 21.00 USD'),
            _collectionCard('Products2.jpg', 'Monstera Deliciosa\n \$ 31.00 USD'),
            _collectionCard('Products3.jpg', 'Orchid Opulence\n\$ 31.00 USD'),
            // _collectionCard('Products4.jpg', 'Houseplant Philippine\n \$ 21.00 USD'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _collectionCard('Products1.jpg', 'Flowerpot Garden\n \$ 21.00 USD'),
            _collectionCard('Products2.jpg', 'Monstera Deliciosa\n \$ 31.00 USD'),
            _collectionCard('Products3.jpg', 'Orchid Opulence\n\$ 31.00 USD'),
            _collectionCard('Products4.jpg', 'Houseplant Philippine\n \$ 21.00 USD'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _collectionCard('Products1.jpg', 'Flowerpot Garden\n \$ 21.00 USD'),
            _collectionCard('Products2.jpg', 'Monstera Deliciosa\n \$ 31.00 USD'),
            _collectionCard('Products3.jpg', 'Orchid Opulence\n\$ 31.00 USD'),
            // _collectionCard('Products4.jpg', 'Houseplant Philippine\n \$ 21.00 USD'),
          ],
        ),
      ],
    ),
  ),
),
                // 🟨 CONTACT US SECTION...............................................................

const SizedBox(height: 50),
Container(
  height: 190,
  width: 1500,
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage('assests/images/explore.jpg'), // ✅ replace with your actual image path
      fit: BoxFit.cover,
    ),
  ),
  // Optional: Add child widgets here if needed

  child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:[ Text(
        'Explore our curated collection of exotic plants',
        style: TextStyle(
          color: Colors.white,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
      ),
       SizedBox(height: 20,),
      Text(
        'The allure of exotic plants with their vibrant colors & captivating foliage. From tropical wonders to rare specimens.',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 20,),
      ElevatedButton(
        onPressed: () {
          // 👉 your action here (e.g., navigate, subscribe, etc.)
          print("Button Pressed");
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 240, 238, 235), // button color
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          textStyle: const TextStyle(fontSize: 18),
        ),
        child: const Text("Contact Us" ,style: TextStyle(color: Colors.black),),
      ),
    
    ] 
    ),
  ),
),

                     //Testimonial Section................................................
KeyedSubtree(
  key: _reviewsKey,
  child: Column(
    children: [
      const SizedBox(height: 50),
      const Center(
        child: Text(
          'What Our Customers Say',
          style: TextStyle(
            fontSize: 30,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(height: 20),
      Center(
        child: Container(
          width: 1100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 200,
                width: 400,
                child: Image.asset(
                  'assests/images/costmer.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                height: 200,
                width: 600,
                alignment: Alignment.center,
                child: const Text(
                  '“I recently purchased a Monstera Deliciosa from Grove, and I couldn\'t be happier! The plant arrived in perfect condition, and the customer service was exceptional. Highly recommend!”',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
),


                const SizedBox(height: 30),
                // 🟨 BLOGS  SECTION..........................................................

const SizedBox(height: 50),
KeyedSubtree(
  key: _blogKey,
  child: Column(
    children: [
      Container(
        child: Text(
          ' Blogs\nNews & Articles',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 30,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _collectionCard('news1.jpg', 'Troubleshooting common plant problems'),
          _collectionCard('news2.jpg', 'Lorem ipsum dolor sit.'),
          _collectionCard('news3.jpg', 'Lorem, ipsum dolor.'),
        ],
      ),
    ],
  ),
),

 //footer section images......................................................
const SizedBox(height: 10),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
   Container(
          height: 300,
          width: 380,
          child: Image.asset(
            'assests/images/footer1.jpg', // 👈 using your original path
            fit: BoxFit.cover,
          ),
        ),
         Container(
          height: 300,
          width: 380,
          child: Image.asset(
            'assests/images/footer2.jpg', // 👈 using your original path
            fit: BoxFit.cover,
          // width: 900,
          // height: 900,
          ),
        ),
         Container(
          height: 300,
          width: 380,
          child: Image.asset(
            'assests/images/footer3.jpg', // 👈 using your original path
            fit: BoxFit.cover,
          ),
        ),
         Container(
          height: 300,
          width: 380,
          child: Image.asset(
            'assests/images/footer4.jpg', // 👈 using your original path
            fit: BoxFit.cover,
          ),
        ),
         Container(
          height: 300,
          width: 380,
          child: Image.asset(
            'assests/images/footer5.jpg', // 👈 using your original path
            fit: BoxFit.cover,
          ),
        ),
  ],

),

//footer section............................................................
const SizedBox(height: 10),

KeyedSubtree(
  key: _faqKey,
  child: Container(
    padding: const EdgeInsets.all(20),
    color: Colors.black,
    width: double.infinity,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Column 1.......................................................
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Quick Links',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('About', style: TextStyle(color: Colors.white70)),
            Text('Categories', style: TextStyle(color: Colors.white70)),
            Text('Shop', style: TextStyle(color: Colors.white70)),
            Text('Blogs', style: TextStyle(color: Colors.white70)),
            Text('Reviews', style: TextStyle(color: Colors.white70)),
            Text('FAQ', style: TextStyle(color: Colors.white70)),
            Text('Contact Us', style: TextStyle(color: Colors.white70)),
          ],
        ),

        // Column 2.....................................................
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Categories',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Air Purifying Plants\nAquatic Plants\nTropical Plants\nFlowering Plants\nOutdoor Plants\nIndoor Plants', style: TextStyle(color: Colors.white70))
          ],
        ),

        // Column 3.....................................................
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Resources',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
       Text('Privacy Policy\nReturn Policy\nTerms & Conditions\nLicense', style: TextStyle(color: Colors.white70))
          ],
        ),
        //column 4.......................................................
      Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text(
      'Newsletter',
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    const SizedBox(height: 10),
    const Text(
      'Join our community of plant enthusiasts\nand elevate your greenery game today!',
      style: TextStyle(color: Colors.white70),
    ),
    const SizedBox(height: 15),

    // Email TextField
    Container(
      width: 300, // adjust as needed
      child: TextField(
        style: const TextStyle(color: Colors.white),
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: 'Enter your email',
          hintStyle: const TextStyle(color: Colors.white54),
          filled: true,
          fillColor: Colors.white24,
          prefixIcon: const Icon(Icons.email, color: Colors.white),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    ),

    const SizedBox(height: 10),

    // Optional: Subscribe Button
    ElevatedButton(
      onPressed: () {
        // handle subscribe action
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[400],
      ),
      child: const Text('Subscribe'),
    ),
  ],
)

      ],
    ),
  ),
),
            



                


              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ REUSABLE COLLECTION CARD
  Widget _collectionCard(String imageName, String text) {
    return Container(
      height: 430,
      // width: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assests/images/$imageName', width: 300,height: 300,),
          // const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ✅ REUSABLE INFO BOX
  Widget _infoBox(String text) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      
    );
    
  }
}
