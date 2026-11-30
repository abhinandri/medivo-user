import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class ReviewScreen extends StatefulWidget {

  final String doctorId;
  final String doctorName;

  const ReviewScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
  });


  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}



class _ReviewScreenState extends State<ReviewScreen> {

  int _rating = 0;

  final TextEditingController _commentController =
      TextEditingController();

  bool _loading = false;



  Future<void> _submitReview() async {

    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select rating"),
        ),
      );
      return;
    }


    setState(() {
      _loading = true;
    });


    try {

      final user =
          FirebaseAuth.instance.currentUser;


if(user == null) {
  setState(() {
    _loading = false;
  });
  return;
}

if (widget.doctorId.isEmpty) {
  debugPrint("❌ Doctor ID missing");
  return;
}
      await FirebaseFirestore.instance
          .collection('doctors')
          .doc(widget.doctorId)
          .collection('reviews')
          .add({

        "userId": user.uid,

        "rating": _rating,

        "comment":
            _commentController.text.trim(),

        "createdAt":
            Timestamp.now(),

      });



      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Review submitted successfully",
          ),
        ),
      );


      Navigator.pop(context);



    } catch(e){

      debugPrint(
        "Review error: $e",
      );

    }


    setState(() {
      _loading = false;
    });

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          "Review ${widget.doctorName}",
        ),
      ),


      body: Padding(

        padding: const EdgeInsets.all(20),


        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,


          children: [


            const Text(
              "Rate Doctor",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 20),



            Row(

              children: List.generate(
                5,

                (index){

                  final star =
                      index + 1;


                  return IconButton(

                    onPressed: (){

                      setState(() {

                        _rating = star;

                      });

                    },


                    icon: Icon(

                      Icons.star,

                      size: 40,

                      color: star <= _rating
                          ? Colors.amber
                          : Colors.grey,

                    ),

                  );

                },
              ),

            ),



            const SizedBox(height: 30),



            TextField(

              controller:
                  _commentController,


              maxLines: 4,


              decoration:
                  InputDecoration(

                hintText:
                    "Write your experience...",


                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(12),

                ),

              ),

            ),



            const SizedBox(height: 30),



            SizedBox(

              width: double.infinity,


              height: 50,


              child: ElevatedButton(

                onPressed:
                    _loading
                        ? null
                        : _submitReview,


                child:

                    _loading

                    ? const CircularProgressIndicator()

                    : const Text(
                        "Submit Review",
                      ),

              ),

            )

          ],

        ),

      ),

    );

  }



  @override
  void dispose(){

    _commentController.dispose();

    super.dispose();

  }

}