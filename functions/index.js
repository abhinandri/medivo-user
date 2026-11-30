// const functions = require("firebase-functions");
// const express = require("express");
// const cors = require("cors");
// const stripe = require("stripe")(process.env.STRIPE_SECRET_KEY);
// require("dotenv").config();
require("dotenv").config();

const functions = require("firebase-functions");
const express = require("express");
const cors = require("cors");
const stripe = require("stripe")(process.env.STRIPE_SECRET_KEY);
const { RtcTokenBuilder, RtcRole } = require("agora-token");

const app = express();

app.use(cors({ origin: true }));
app.use(express.json());

app.post("/create-payment-intent", async (req, res) => {
  try {
    const { amount } = req.body;

    const paymentIntent = await stripe.paymentIntents.create({
      amount: amount, // amount in cents
      currency: "inr",
      payment_method_types: ["card"],
    });

    res.status(200).send({
      clientSecret: paymentIntent.client_secret,
    });
  } catch (error) {
    console.error(error);
    res.status(400).send({ error: error.message });
  }
});

app.post("/agora-token", (req, res) => {
  try {
    const { channelName, uid } = req.body;

    if (!channelName || uid === undefined) {
      return res.status(400).send({
        error: "channelName and uid are required",
      });
    }

    const appId = process.env.AGORA_APP_ID;
    const appCertificate = process.env.AGORA_APP_CERTIFICATE;

    if (!appId || !appCertificate) {
      return res.status(500).send({
        error: "Agora credentials are not configured",
      });
    }

    const expirationTimeInSeconds = 3600;
    const currentTimestamp = Math.floor(Date.now() / 1000);

    const privilegeExpiredTs =
      currentTimestamp + expirationTimeInSeconds;

    const token = RtcTokenBuilder.buildTokenWithUid(
      appId,
      appCertificate,
      channelName,
      Number(uid),
      RtcRole.PUBLISHER,
      privilegeExpiredTs,
    );

    res.status(200).send({
      token: token,
      appId: appId,
      channelName: channelName,
      uid: Number(uid),
    });
  } catch (error) {
    console.error("Agora token error:", error);

    res.status(500).send({
      error: error.message,
    });
  }
});

exports.api = functions.https.onRequest(app);
