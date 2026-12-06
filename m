Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575624;
	b=fLyT5FlCdMcNwGCTiK2x2Of8IwBeu/4DxJHVMZOIJqDRYQcfUsFdwgqwq5Rqzq6Fzg3u
	 HkGI5fQnwdEcdU1Id6cT5muJBxg6UmUqfs8pEDgKXRmF3s3A7YkPNTzXgVGF5X0V5Y8lH
	 Sqra+nuqLQxrdfu4KqKeB4Dk6TqvKaupC8bZyvmhAnJOG8sBu1INqYVkxhsNs4jLgvr4R
	 fE7IROiKq1CSCrsg25PK9fxa26lhm81ve8q+tO8nqBdBFhZB0EkaH1av5pLpp3h25lu0c
	 IkegE4qii65yYUTjLWXR9agOtsa+JBIzUMJ99ymkWKi5LUq0HRSvsehDttKfc8Kiayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
	b=U2KUV9xwnp1nXzW+Bnj9m+gu80ndU61vwCGh7IayZrGvjdEz0TVFuvfuNCubdM3XI9ao
	 l0Au602YIhNHeDa4g/MI/pLiXliFbW93MJVr4BdkqhG+UhxvQWbb4axRDsbjBn718zokT
	 LYr0NU5GtJ4akudZmiivhyqz9Dw8UF66UqeGuMhQ5nHnSmWY5fSN4/GcyLhLM/3hw4i5c
	 Kq4edM2UeA2mHLPENYl3h55gJsXPPTD1rF63z2qoFQlAIHrtNZd1eOcey1EITfCVg36lr
	 yoUtfbNPcK26y1ZWIrix0sZM8v4kzyQvvFZ1Dkw7nlUIXeBTHY4nq7BWHGvbxtb4Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls5WXbey;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417F160A2605
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 417F160A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls5WXbey
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bb0f27587so1508569eaf.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575623; x=1797180423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
        b=ls5WXbeyv87hJSgKt+6z3AmdFzgY4HU/lzm4B7Ccm/ZsAjC6ugMWTVbLCVBClZPt7L
         iM2cTktW7QR6XNucHdlQeECFcYFidEw0p+Vay6IydFk2nUNCD/M1CQDt4FSqdbM3lIOB
         voMc/4Cee45/bwTkjEff+LbLkXkBhUj8v7Gplz+++qD3mvfG8TG26ETmfbyUgYd+Vo5C
         1Xp3nuK/bWfUTdTXwo8weqMIkAjNEUfpNlsJU9hOvz5G70I0tNPTlzXYXEaEaSwSAlBR
         Ttnh2TFVXKrePMZdxyGNre9ix8SicxccbLOXm57OKk6W/g3K1sXbkcxR1DKevDShSNyR
         b+Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575623; x=1797180423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
        b=fmgt/udfphNOUxBIOBIhedHjHSZD9/6tflpbGbzAOuhSjdGvEKtsClNdeqQQOyUKnY
         K0J2tPcOJBEAkqC3cpwq6h0ImUJap8IxbC7hAx/8GVejF0c5VlPXqx9Q9kEKI0PmvrJM
         Y6bE01IGfnYNZvFpl2vDVAmkcmU3S9+jA6/KTC3o94sdZ9YK6ZQ/ULGiBsjdHRqC3/h/
         ogV6IVr+LmLHiY5ypwC1Bs6IFgnE9VkL7BbduAnJjKDbjzZegh+UlD7mci0jXNZTiUiX
         yfYTkM0tauhsXWO4LiWjQ4IANxvEDMl6SeJ1u3H/+I9ThzfQPfRfN4KNbk/zKT35A+QX
         YNWg==
X-Forwarded-Encrypted: i=1; AL+hErHAVecvvcaPxGJQco4798lqs++TTpbaGqVU2dHGOLozncdi0cySe2Rn2znYcs2pAYyGoqN/C7/nJIVwDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xs9M1hxZpd4O5rrElya+PGvKMVeGI8Dey2z/lZyUNtXHPlG/D
	AbK5Qj3/vR0JgjEWFs3cZGNIiqEshnHD1/521KJvmHGNpU1B1e2xDCR6
X-Gm-Gg: AZFdTZe46dgJ+oqn4i53uIRFZ8G43tdym90jVxOa2aCQH9DOhFeeVOezzCKACahVtq+
	lf3lozr2rjsa4GdaL6tpQHyE9FucraxNDo9a8veqtG8srBsY1D+DRuyc8sX8p0WlpKJBRDPOTnF
	IkbBl+Esmyv0E4ZJjFFJ0BE2PfjklH7dHbXBVyOL0DM5FmQot0pATpqM4XPGopqy/SrzPcpZR4R
	RiH3S5XWo7HISFkNvmIJYHFkGklmk1o4dzO5oFN+js4dVnOb3A5agKVctSDhB9OBDFmFsuuOeji
	LRUnTgjCLuox3TAooVQjcVPpdweqnpbYu8EZ+uFL+4sAhQ87Whv4dsJI2yy/ot6lTVCk9rFcfbv
	jTxjLKzzZLhq+mFlN4KOM46eLsJTXQNxT+BhZR0e82QoFV8J39kmhOPHwRSJzb0p1N46WTRfR4f
	y7idje1U/6b2ceFj2Gc/8JigNcXIAQKFBx6b8NCXXGR+rM/L+3A7j6hHVPYCNtjQszzRv66QmQT
	zlCMoAeyDJA0sqpY9diQ2iKdjzf27kozQGshjwZNiBU11dNQ3798NGc8TwoJRmCPRbOc+GOMAEg
	vmZbXKHL37jZlRtflyeFN6YjIIJujx/84UAP2ZjAL2OB+A==
X-Received: by 2002:a05:6820:a289:20b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-71bf2089ca6mr4379835eaf.45.1796575623246;
        Sun, 06 Dec 2026 08:47:03 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:01 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 15/21] ALSA: mixer_audient: Create matrix programmatically
Date: Sun,  6 Dec 2026 10:45:59 -0600
Message-ID: <20261206164605.3509988-16-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Christian Ruppert <arc@gmx.li>

Most Audient devices seem to have a similar mixer matrix with many
identical channels. The only difference between devices seems to be
the matrix' dimension. Create it programmatically in a loop rather
than from the controls table.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 77 +++++++++++++++++----------------------
 1 file changed, 34 insertions(+), 43 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 6c625b4734c47..56a9b9c04b369 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -105,7 +105,7 @@ static const struct snd_audient_ctrl_type {
 
 
 struct snd_audient_ctrl {
-	char *name;
+	const char *const name;
 	enum snd_audient_type type;
 	unsigned int channels;
 	unsigned int hwchannels;
@@ -134,48 +134,6 @@ static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 		.hwchannels = 1,
 		.val_offs = 0,
 	},
-	{
-		.name = "Mic 1 Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 0,
-	},
-	{
-		.name = "Mic 2 Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 2,
-	},
-	{
-		.name = "Master Left Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 4,
-	},
-	{
-		.name = "Master Right Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 6,
-	},
-	{
-		.name = "Loopback Left Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 8,
-	},
-	{
-		.name = "Loopback Right Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 10,
-	},
 	{
 		.name = "Mic 1 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
@@ -193,13 +151,27 @@ static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 	{ 0 }, /* sentinel */
 };
 
+static const char *const snd_audient_evo4_matrix[] = {
+	"Mic 1 Capture Volume",
+	"Mic 2 Capture Volume",
+	"Master Left Capture Volume",
+	"Master Right Capture Volume",
+	"Loopback Left Capture Volume",
+	"Loopback Right Capture Volume",
+	NULL
+};
+
 static const struct audient_devinfo {
 	u32 usb_id;
 	const struct snd_audient_ctrl *controls;
+	const char *const *const matrix_names;
+	const unsigned int matrix_channels;
 } audient_devinfo[] = {
 	{
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = snd_audient_evo4_controls,
+		.matrix_names = snd_audient_evo4_matrix,
+		.matrix_channels = 2,
 	},
 	{ 0 } /* sentinel */
 };
@@ -645,6 +617,8 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 	const struct audient_devinfo *info;
 	const struct snd_audient_ctrl *ctrl;
 
+	int i;
+
 	for (info = audient_devinfo; info->controls; info++)
 		if (info->usb_id == mixer->chip->usb_id)
 			break;
@@ -659,5 +633,22 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 			return ret;
 	}
 
+	if (info->matrix_names) {
+		for (i = 0; info->matrix_names[i]; i++) {
+			const struct snd_audient_ctrl c = {
+				.name = info->matrix_names[i],
+				.type = SND_AUDIENT_TYPE_MIXER,
+				.channels = info->matrix_channels,
+				.hwchannels = info->matrix_channels,
+				.val_offs = i * info->matrix_channels,
+			};
+
+			const int ret = snd_audient_add_ctrl(mixer, &c);
+
+			if (ret < 0)
+				return ret;
+		}
+	}
+
 	return 0;
 }
-- 
2.47.3

