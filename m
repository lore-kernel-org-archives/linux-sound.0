Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138252;
	b=FrE8n8e5PGhrJpA24F4k63ZaBvHH96cmRjgXpwolJwibf7n+aF/gwpaw2jcT+c4tlkE9
	 3lcXy9o6f7bFuIxaEt338F0tUWeMFlQA8d6W8awbXW+sa8NHDQXhLpRV0BjXoL8Bw1ZkG
	 F9jmESHjfLT1eaScSfTJMD/VtvPuOdgPnllzcoI+MO7ngPUWN0aJ9HLA/EuZdWHIkXYM7
	 rRDMb5mkI0potBs62klwm8qaoM0/ph/b+eiERYzOWDT5+5cNje/4K6pysd2tW3tfP/Sf0
	 fHEo12ey78SEH198moEmfmT6lNUSGmr9emqjtEVGZHEgAoygSCV1LxtVzF8kdiCwBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
	b=J5i5hpOjugM4u7uhsrRGB+yk1lGUcT5uB6DiP620LD8cDxnyM8RNN5P7rXgOtZba24HX
	 GNzggZDcVbCJwJg/HdkDTKym/c1pEYvpJsnS2BrPztGfOrkaIREFK1/ZfHvi/s6P+P8of
	 HmMPZcdzTjhSmUWHaxKMVizo6FPLEpvs8bxI96AYwOmkEMlcbp9mrkDMuVahBwVRJLR0W
	 6J4TGk2R7WxxHUksdkLxvMZbqLTMZVD1vX3WeoxHJ4OAzMCitmac+aqZtu6GZk7F2bnBC
	 t5nuFOK+fY7qmqSn3D6OohxKRQptnPgMNzzyDPA4jqysubb2e9cfp9IJrt02OxMgUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7hs7giQ;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21735606A338
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21735606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7hs7giQ
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ae5389c00so1527744eaf.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138251; x=1797743051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
        b=G7hs7giQq+Dq7XWj0fssEaXmH9TXe2VQ2g58TDNsM/8oRIjxx3bP78uOqCk6rSlcGk
         Tqmr/9nvmf+AkxhnFaY4cF7RIEbgZeZHveL0jFdA+dXkErxDPX8ycyeQ1V78M+rQDPT8
         X3mtyKshsbhiZKsYQInyV7uBFY/pIv2D1M1MBPKYv+yfYlRAkcvyJ6q9SdCdXHCST4sL
         HZX+xrNm6IlP5j5MN9h4rv8cDHLzgobaNiUlLBWjbHHAPAbf5bombPZBH8LDsfo/XwYE
         wqKYPrhfI2ZvHJg2A8TpcBhe+JEdeMc8baBJZCpwAYU1c6arNI0ukeA4bhJsVAHYkSmC
         6WJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138251; x=1797743051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
        b=0FcwB3WV7XUbAuvIRG5xEO82ijQ9cvb76jCXRZLJz/Nf90idMazEA14ZjRyvZIPeyZ
         r3mHILp619QH6lAEErZoufIMm6qxQT4rmGyag5YQ0JWxRIO5DmwyZvswd+odrwfYCyPd
         /WIDnLVWrn7xTH924m0nWej5tNRiW6UAR2YbEhAv1P411IXjqSLQaS1MzP5x+8hASqPB
         Pto4mGVe/ydn1Ncsh/rs+zg1ZsTMzalnCO+KfmjjIS3ZMzHkXmaEtNV5lgy60BuQ5xjw
         zZbJ/gEl0kyG9SUVLL3rf06xCcUek4AeaLPaXHDXGQiXnADEPYAmBqG55rPs2nQNEroe
         L8IA==
X-Forwarded-Encrypted: i=1; AL+hErFm7479n+7QAb2upYzSWfRpINR5N1XXGMcD3Vu/bFzPVPx9HKp/WXqfXm8s/rueFKOpv1QAHdTaV40uDg==@vger.kernel.org
X-Gm-Message-State: APuU4Z88VMyAn8aY/vUvLlXwfD4xeb/rZPzVrYMDVwaZYgRrbmmgebA5
	F2hm8nYIHUvpezhd6Lp/Du/6ugCjg2rLQdJ9mMwj4k0wlwD9BCQVZIqd
X-Gm-Gg: AZFdTZce/gYd2LD2rq83fiOgsZMi9yWFPNFxux0PUjkgfTIV2TsgCfvEXr/gV0Gt1QV
	LW1CY0k79YBtpYBkcrfIZfUa/dAlAFcc8H0ovKpTfjlD8WLpOWXx6EhhbImXqgUtV0p+3scsx4T
	UCObco1dFcGahVfmGK19DLZJzLT80P9i3Rhy3UvpsCvYnlnQgaj7AptY9UPBL/4NZPyRRQ6o/Rt
	iIKwgF2xoLSaQQRtGZneuODnnbLRVweUm20u7rIffCP2udTDIravayVBF9QEiC0Pqd6ZO9CxYDp
	QizszIRu3F5nUzlyNz2gLKNt+ri6l91nlicLxJbU86KB4jXhswXO5wN6S6szkhTdxW6fVv87mB+
	YmOXRt1BwMOzT8n7dJCsKFvBU3k34gviYVfk0D9ZLxeHceVWUtp3ybUvRMMDCFmTZi24rV3y3+q
	nXcwZXdg5LQHDgRmPVvxUWaPD+LqOwcXVEixj9XtgFIobuqgVPJmKimyiRY8LXSCr1HacsxJ4b+
	v7xkNDCIQszKmH1I/2GEEoofIh8+hi7UuWdYVWnibZtSuxWN/+bjKGYU+kAZj5S2DkxKPXqf1kR
	tu99rexcyIT46tjjaktCEobjhDCJLq+YaFhce/4w+Mg75Tk=
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr2760997eaf.24.1797138250999;
        Sat, 12 Dec 2026 21:04:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:09 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 07/22] ALSA: mixer_audient: clarify USB control message definition
Date: Sat, 12 Dec 2026 23:03:19 -0600
Message-ID: <20261213050334.4145299-8-mrwillporter@gmail.com>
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

Previously, base values for wIndex and wValue were directly given in the
control type. Construct them from a unit ID and selector for clarity.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 76 +++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 35 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 2afef52a12d9a..63714d00592c7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -45,15 +45,15 @@ static const struct snd_audient_ctrl_type {
 		int integer;
 	} max;
 	const unsigned int *tlv;
-	u16 wValue;
-	u16 wIndex;
+	u8 unit;
+	u8 sel;
 } snd_audient_ctypes[SND_AUDIENT_TYPE_NCTYPES] = {
 	[SND_AUDIENT_TYPE_MONITOR] = {
 		.type = SNDRV_CTL_ELEM_TYPE_INTEGER,
 		.min.integer = 0,
 		.max.integer = 127,
-		.wValue = 0x0000,
-		.wIndex = 0x3800,
+		.unit = 0x38,
+		.sel = 0x00,
 		/* no TLV here because we can't describe the cross-fader */
 	},
 	[SND_AUDIENT_TYPE_PHANTOM] = {
@@ -61,31 +61,31 @@ static const struct snd_audient_ctrl_type {
 		.invert = false,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0000,
-		.wIndex = 0x3A00,
+		.unit = 0x3A,
+		.sel = 0x00,
 	},
 	[SND_AUDIENT_TYPE_MUTE] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
 		.invert = true,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0200,
-		.wIndex = 0x3A00,
+		.unit = 0x3A,
+		.sel = 0x02,
 	},
 	[SND_AUDIENT_TYPE_MUTE_OUT] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
 		.invert = true,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0100,
-		.wIndex = 0x3B00,
+		.unit = 0x3B,
+		.sel = 0x01,
 	},
 	[SND_AUDIENT_TYPE_MIXER] = {
 		.type = SNDRV_CTL_ELEM_TYPE_INTEGER,
 		.min.integer = -128 * 256,
 		.max.integer = 6 * 256,
-		.wValue = 0x0100,
-		.wIndex = 0x3C00,
+		.unit = 0x3C,
+		.sel = 0x01,
 		.tlv = snd_audient_tlv_mixer,
 	},
 };
@@ -209,7 +209,7 @@ const struct snd_audient_ctrl_type *snd_audient_kctl_type(struct snd_kcontrol
 	return &snd_audient_ctypes[kctl->private_value & 0xFF];
 }
 
-static __always_inline u16 snd_audient_kctl_valoffs(struct snd_kcontrol *kctl)
+static __always_inline u16 snd_audient_kctl_cidxoffs(struct snd_kcontrol *kctl)
 {
 	return (kctl->private_value >> 8) & 0xFF;
 }
@@ -233,11 +233,16 @@ static inline u16 snd_audient_kctl_channels(struct snd_kcontrol *kctl)
 #define AUDIENT_REQTYPE_GET (USB_DIR_IN  | USB_TYPE_CLASS \
 					 | USB_RECIP_INTERFACE)
 
+#define U8_U8(HI, LO) ((((u16)(HI)) << 8) | ((LO) & 0xFF))
+
 static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
-				      u16 value, u16 index,
-				      void *buf, size_t len)
+				      const u8 unit, const u8 sel,
+				      const u8 cidx,
+				      void *const buf, const size_t len)
 {
 	struct usb_device *const dev = mixer->chip->dev;
+	const u16 value = U8_U8(sel, cidx);
+	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
 	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
 			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
@@ -245,10 +250,13 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
-				      u16 value, u16 index,
-				      void *buf, size_t len)
+				      const u8 unit, const u8 sel,
+				      const u8 cidx,
+				      void *const buf, const size_t len)
 {
 	struct usb_device *const dev = mixer->chip->dev;
+	const u16 value = U8_U8(sel, cidx);
+	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
 	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
 			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
@@ -266,8 +274,7 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int i;
 
@@ -279,8 +286,8 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 		u32 buf;
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &buf, sizeof(buf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &buf, sizeof(buf));
 		if (ret < 0)
 			return ret;
 
@@ -307,8 +314,7 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int changed = 0;
 	int i;
@@ -325,15 +331,16 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 		if (ctype->invert)
 			buf ^= cpu_to_le32(0x1);
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-				      &rbuf, sizeof(rbuf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &rbuf, sizeof(rbuf));
 		if (ret < 0)
 			return ret;
 
 		if (rbuf != buf) {
 			changed = 1;
 
-			ret = snd_audient_set_cur(mixer, value + i, index,
+			ret = snd_audient_set_cur(mixer, ctype->unit,
+						  ctype->sel, base + i,
 						  &buf, sizeof(buf));
 			if (ret < 0)
 				return ret;
@@ -353,8 +360,7 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int i;
 
@@ -367,8 +373,8 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		s16 val;
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &buf, sizeof(buf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &buf, sizeof(buf));
 		if (ret < 0)
 			return ret;
 
@@ -391,8 +397,7 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int changed = 0;
 	int i;
@@ -406,15 +411,16 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &rbuf, sizeof(rbuf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &rbuf, sizeof(rbuf));
 		if (ret < 0)
 			return ret;
 
 		if (rbuf != buf) {
 			changed = 1;
 
-			ret = snd_audient_set_cur(mixer, value + i, index,
+			ret = snd_audient_set_cur(mixer, ctype->unit,
+						  ctype->sel, base + i,
 						  &buf, sizeof(buf));
 			if (ret < 0)
 				return ret;
-- 
2.47.3

