// const express = require("express");
// const multer = require("multer");
// const { google } = require("googleapis");
// const fs = require("fs");
// const cors = require("cors");

// const app = express();
// app.use(cors());

// app.get("/", (req, res) => {
//     res.send("Backend working");
// });

// const upload = multer({ dest: "uploads/" });

// const auth = new google.auth.GoogleAuth({
//     keyFile: "credential.json",
//     scopes: ["https://www.googleapis.com/auth/drive"],
// });

// const drive = google.drive({
//     version: "v3",
//     auth,
// });

// const MAIN_FOLDER = "1aFFgClng4Xnygj4xkMcJJ9W0hyXel9Pk";

// app.post("/upload", upload.single("video"), async (req, res) => {
//     try {

//         const fileMetadata = {
//             name: req.file.originalname,
//             parents: [MAIN_FOLDER],
//         };

//         const media = {
//             mimeType: "video/mp4",
//             body: fs.createReadStream(req.file.path),
//         };

//         const response = await drive.files.create({
//             requestBody: fileMetadata,
//             media: media,
//         });

//         const link =
//             "https://drive.google.com/file/d/" +
//             response.data.id +
//             "/view";

//         res.send(link);

//     } catch (error) {
//         console.log(error);
//         res.status(500).send("Upload failed");
//     }
// });

// app.listen(3000, () => {
//     console.log("Server running on port 3000");
// });



// // 1aFFgClng4Xnygj4xkMcJJ9W0hyXel9Pk



// working version with folder creation and token management
// const express = require("express")
// const multer = require("multer")
// const fs = require("fs")
// const cors = require("cors")
// const { google } = require("googleapis")

// const app = express()
// app.use(cors())

// const upload = multer({ dest: "uploads/" })

// // const auth = new google.auth.GoogleAuth({
// //     keyFile: "credential.json",
// //     scopes: ["https://www.googleapis.com/auth/drive"],
// // })
// const readline = require("readline");

// const SCOPES = ["https://www.googleapis.com/auth/drive"];
// const TOKEN_PATH = "token.json";

// const credentials = JSON.parse(fs.readFileSync("credentials.json"));

// const { client_secret, client_id, redirect_uris } =
//     credentials.installed;

// const oAuth2Client = new google.auth.OAuth2(
//     client_id,
//     client_secret,
//     redirect_uris[0]
// );

// // const drive = google.drive({
// //     version: "v3",
// //     auth: auth
// // })
// const drive = google.drive({
//     version: "v3",
//     auth: oAuth2Client
// });

// const MAIN_FOLDER = "1aFFgClng4Xnygj4xkMcJJ9W0hyXel9Pk"

// async function getOrCreateFolder(name) {

//     // const res = await drive.files.list({
//     //     q: `name='${name}' and mimeType='application/vnd.google-apps.folder' and '${MAIN_FOLDER}' in parents`,
//     //     fields: "files(id, name)",
//     //     supportsAllDrives: true,
//     //     includeItemsFromAllDrives: true,
//     // });
//     const res = await drive.files.list({
//         q: `name='${name}' and mimeType='application/vnd.google-apps.folder' and '${MAIN_FOLDER}' in parents`,
//         spaces: "drive",
//         fields: "files(id, name)",
//     });

//     if (res.data.files.length > 0) {

//         console.log("Folder already exists:", name);

//         return res.data.files[0].id;
//     }

//     console.log("Creating new folder:", name);

//     const folder = await drive.files.create({
//         requestBody: {
//             name: name,
//             mimeType: "application/vnd.google-apps.folder",
//             parents: [MAIN_FOLDER],
//         },
//         supportsAllDrives: true,
//     });

//     return folder.data.id;
// }

// app.post("/upload", upload.single("video"), async (req, res) => {

//     try {

//         const folderName = req.body.folderName;
//         const fileName = req.body.fileName;

//         const folderId = await getOrCreateFolder(folderName);

//         const fileMetadata = {
//             name: fileName + ".mp4",
//             parents: [folderId],
//         };

//         const media = {
//             mimeType: "video/mp4",
//             body: fs.createReadStream(req.file.path),
//         };

//         const file = await drive.files.create({
//             requestBody: fileMetadata,
//             media: media,
//             supportsAllDrives: true,
//             fields: "id",
//         });

//         const link =
//             "https://drive.google.com/file/d/" +
//             file.data.id +
//             "/view";

//         res.send(link);

//     } catch (err) {

//         console.log("UPLOAD ERROR:", err);

//         res.status(500).send("Upload failed");
//     }

// });

// app.listen(3000, () => {
//     console.log("Server running on port 3000")
// })

// function getAccessToken(callback) {

//     const authUrl = oAuth2Client.generateAuthUrl({
//         access_type: "offline",
//         scope: SCOPES,
//     });

//     console.log("Authorize this app by visiting:", authUrl);

//     const rl = readline.createInterface({
//         input: process.stdin,
//         output: process.stdout,
//     });

//     rl.question("Enter the code: ", (code) => {

//         rl.close();

//         oAuth2Client.getToken(code, (err, token) => {

//             if (err) return console.error("Error retrieving token", err);

//             oAuth2Client.setCredentials(token);

//             fs.writeFileSync(TOKEN_PATH, JSON.stringify(token));

//             callback(oAuth2Client);
//         });
//     });
// }



const express = require("express")
const multer = require("multer")
const fs = require("fs")
const cors = require("cors")
const readline = require("readline")
const { google } = require("googleapis")

const app = express()
app.use(cors())

const upload = multer({ dest: "uploads/" })

// ============================
// GOOGLE DRIVE AUTH
// ============================

const SCOPES = ["https://www.googleapis.com/auth/drive"]
const TOKEN_PATH = "token.json"

// load oauth credentials
const credentials = JSON.parse(fs.readFileSync("credentials.json"))

const { client_secret, client_id, redirect_uris } = credentials.installed

const oAuth2Client = new google.auth.OAuth2(
    client_id,
    client_secret,
    redirect_uris[0]
)

const drive = google.drive({
    version: "v3",
    auth: oAuth2Client
})

const MAIN_FOLDER = "1aFFgClng4Xnygj4xkMcJJ9W0hyXel9Pk"

// ============================
// AUTHORIZATION
// ============================

function authorize() {

    if (fs.existsSync(TOKEN_PATH)) {

        const token = JSON.parse(fs.readFileSync(TOKEN_PATH))
        oAuth2Client.setCredentials(token)

        console.log("Token loaded")

    } else {

        getAccessToken()

    }

}

function getAccessToken() {

    const authUrl = oAuth2Client.generateAuthUrl({
        access_type: "offline",
        scope: SCOPES
    })

    console.log("\nAuthorize this app by visiting this url:\n")
    console.log(authUrl)

    const rl = readline.createInterface({
        input: process.stdin,
        output: process.stdout
    })

    rl.question("\nEnter the code from that page here: ", (code) => {

        rl.close()

        oAuth2Client.getToken(code, (err, token) => {

            if (err) {
                console.error("Error retrieving token", err)
                return
            }

            oAuth2Client.setCredentials(token)

            fs.writeFileSync(TOKEN_PATH, JSON.stringify(token))

            console.log("\nToken stored to token.json\n")

        })
    })
}

// run authorization when server starts
authorize()

// ============================
// FOLDER CHECK
// ============================

async function getOrCreateFolder(name) {

    const res = await drive.files.list({
        q: `name='${name}' and mimeType='application/vnd.google-apps.folder' and '${MAIN_FOLDER}' in parents`,
        spaces: "drive",
        fields: "files(id, name)"
    })

    if (res.data.files.length > 0) {

        console.log("Folder already exists:", name)

        return res.data.files[0].id
    }

    console.log("Creating folder:", name)

    const folder = await drive.files.create({
        requestBody: {
            name: name,
            mimeType: "application/vnd.google-apps.folder",
            parents: [MAIN_FOLDER]
        },
        fields: "id"
    })

    return folder.data.id
}

// ============================
// VIDEO UPLOAD
// ============================

app.post("/upload", upload.single("video"), async (req, res) => {

    try {

        const folderName = req.body.folderName
        const fileName = req.body.fileName

        const folderId = await getOrCreateFolder(folderName)

        const fileMetadata = {
            name: fileName + ".mp4",
            parents: [folderId]
        }

        const media = {
            mimeType: "video/mp4",
            body: fs.createReadStream(req.file.path)
        }

        const file = await drive.files.create({
            requestBody: fileMetadata,
            media: media,
            fields: "id"
        })

        const link =
            "https://drive.google.com/file/d/" +
            file.data.id +
            "/view"

        console.log("Upload success:", link)

        res.send(link)

    } catch (err) {

        console.log("UPLOAD ERROR:", err)

        res.status(500).send("Upload failed")

    }

})

// ============================
// START SERVER
// ============================

app.listen(3000, () => {
    console.log("Server running on port 3000")
})