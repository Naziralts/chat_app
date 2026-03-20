const {onDocumentCreated} = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendNotification = onDocumentCreated(
  "messages/{messageId}",
  async (event) => {

    const data = event.data.data();

    const payload = {
      notification: {
        title: "New Message",
        body: data.text || "📷 Image message",
      },
      topic: "chat"
    };

    await admin.messaging().send(payload);

  }
);