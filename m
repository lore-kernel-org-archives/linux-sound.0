Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138271;
	b=0iyMiaDfMfDj09Bc06WNleM4koTN/eR/mv2aVUFY5/QGroQuiv0KS6ymjcshxGADck3g
	 WItyPXtTYPm+kklVXCtRKzUdjJVLz+mtFiR7TwiwhF2p3T2k+tSHtRmLpCLI2ba9gcKC2
	 XjywUlxY1m2Q/ACoddvrqQdxd6BofMlxbQcEKlt2W7oTFY0fgj6X7SFUIvhsncIhaFccO
	 3tYqflB1bt8U1tXl10KOxkenT0mOva0xqUP66tukNVsO+5zmHPMsEofcYR2s7J7FZTH91
	 jzZgwQS5deql0Ez074+6SIk4F0ou8dQUv5fMnO1N9jLRvhE8SbMbDbcLhx6k1l6N5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
	b=nI7T5x9yJECfhwDz3D23DkeW5rPAseZGN97i1pleMl5vf4w3vJHaJP1n6mMJ9sg/xhsJ
	 yCKV7z9hqYnbbJvWj+lEkZRD+aZh+i5vSvR6WsGbcVGywyWnpGxjymf+VToHL9EXTMiR5
	 L0Pzw15HVfl6ZrvhjsdCWodd+Cp/FEZnLRhQUOQtqyfhu+p1mPt9G7cP6sweXRbqIJnkS
	 /cdHqj7A4wKccBqt+FY/CBFfdAVmphpBYMWD8uM1QyYAXGmyhLnuYzsKTUllSn3cI/de0
	 XRxZCcXDA60MgZ2CnvJOwE5ujGfYke7/0+HXZV7MZBfRGjNcWg9MtDrfVqnfVcjS3Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJk79RKL;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B70D606A688
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B70D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJk79RKL
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71c590bc244so648886eaf.3
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138269; x=1797743069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=HJk79RKLE4UevwtHOyuHkJJCc/WTSDG7dCUJSmYg2UenNbR+xag+8OV/tWRfAmQaSX
         Y6ClBzERt7u2IA6i72p97f+8NsB6jQ1fpq8LShBjWr4S/pNS7fps3tHxFdpI8ZblrXLf
         JoVfnkA1/OE1hwHkw8B6PpxUYSdmudSKK1euNNzShk6gJQNP2FGcGTJO/qPreAqAOkYP
         vjeBbwJ0eDIg89nFyvHG/YpqcCY80qEsQ1lXJVps+7tfXLAIiC9TvRKaCWVDcav6Jzab
         5FP0g0RUtgkSSh5EZP6weQyaROOob3qDb7Amo3K9fLqHpfrgqilrTzQbG1NcuSmwqVb2
         4EQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138269; x=1797743069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=kxwVRqOV6zzqGd7GPj9ffXXtzAnJhqTLWZ+b79TtSTczKMwf8vw3LklmN+A1QNKI69
         LSjC1fRmg01mpGAw9GvZ7VqUjhSvCk2voO5JAKHz+7JN6BPW30CHvxsZHU7JHyCs+iys
         TyynR3EyR/7D8eqevzQpoUYXFCIxPo7YKUzJr+z6azfQQFzwWPjRJUk/zzSTR9XV3lmF
         szFjtbD9IILtnFE0yrX57MTwgS1WiA6tnhDmUwn8JbpKRquB/2+7TYRvrzul7qEcpoH9
         RZVfpku9z7rwquo9cuJsLoLX9ZTeB6lh4ksT8jeejfa1kGComUuG6c/QQcDb/WYkXv/3
         TcVw==
X-Forwarded-Encrypted: i=1; AL+hErHsdARvt7UAjU5vT4GMD/ZkpCq6nMN8CkFaDtbLaPcstdU14LaI18SKJuac8DF2nO0gINop5p5aHBjKEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QDJsv3nFGgn5PzYFFRiyY0AqMYT0eqDqZvhF820ttemE18rUp
	NcQsuKKv4zF0dc0IHf6oC45TP87k4PakIi2QGUIFnNKdchAqEjF5RKqj
X-Gm-Gg: AZFdTZeTimOy70RekEe6XtCMWgjx034Av0ChcsNiHiPlsaYhBBWDG3weJ6+RvXUIUVL
	dbzARe25NUlZ+1YXU7Ej8bMM2Lkxes/aNEx+Pf/ZsuUZRKV2hTfr2i0LfZTz0HH/tTLi1u+fOP7
	WdrwamjtZ7H31sbzQMlrVYnkbFHuYnDz2EciCKhIJkrrKIWngdW5DO+Qeo8mCUT60oO1TXeXEYI
	hr0TZHmbEQDgbdpjW/iHSq17N78JQMliITOFll0dxTOhU19d5LcTWB2WI/w1Gq9Q/WOmydev1lY
	w2amwkzI5E2uhJkEoI/Z94DW2T966xzxmRYpcI0rwDQfPX8G11NzZgJG+tKoeehHUebvMQgl9fS
	zVDKHGd3RPQSMVUHOtqUMi0P+fndE6wug1Ei/bYWx/ByOhLwcMzaBZWX+R9jVHGw6wnLGbXdm6L
	wzbYN+lCJhDrx2Pz/lBxRMR1AYBdeKnuzhAx5fp+WJm4sIl1+BV40luS4AUA51NL/ZbHJiNRqJd
	8S+Y5uAcLdyHnzvdWaaF0t8M0bg2sR/urafEH18apMCC+GTm29eG6UMhny4oYL2qxrSmIb8PB8E
	+P251pzHwsC6ZWgGLIVrJg6WIb7s8NQ5VGcz41STHkoU2XCN9VIKNH0dqCjuNkT0rGBj
X-Received: by 2002:a05:6820:221a:b0:71b:8c9:8653 with SMTP id 006d021491bc7-71c623ae4damr2663824eaf.51.1797138269139;
        Sat, 12 Dec 2026 21:04:29 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:27 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 15/22] ALSA: mixer_audient: Create matrix programmatically
Date: Sat, 12 Dec 2026 23:03:27 -0600
Message-ID: <20261213050334.4145299-16-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

