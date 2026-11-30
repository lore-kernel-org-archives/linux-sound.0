Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057112;
	b=Xa/7/Aaoer9/B1ZPxKKKvJoINz6wnY3hXflDOxHS+wy3LT1RRzo2kGYdZuY2NysA2E/j
	 TFWuyCzi3bXFNAliJKHi46SLho7sdnJwvkUL/kTRWGSb1oDuzQeAP3Fvuf3oRH888p+jT
	 0K1xtaXkDxkET/tN4w+jmcLwBfPZazrbPL/gtDLu2TAFlJMlO2SjVytPLpw8WSAMZZMPy
	 c1rxchG6LMxrxWynCEwnQNTC6qPx1Uect/ipQ/4Y5IfimVpPAIb9Ke0cXTNK+MS49fRlB
	 P4NSKz8yxpQkODmN2PtvX966VGMLGDsMne4rePmRxxK/MQWQbZ5HmpX2+wsnDeXefqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
	b=KLmZgpOvrGIE5s2kq1QILOmMKP/ccQCrAQTieoYSDowtOVb1Dappq3jiGD1+culwKlYt
	 UAfxWqKBO9YSspn7KZ0ofoI7QlIkyLTfxuSRyd/Je0Z+h/gkQe6H/lf4w3TogiQIa/gxc
	 QHcUsxnlQe+fVCxml2fra/K0MYcmttIOBnBM3feCJNYMR9tZ0PsYQPfuXA+Rrxi8kf8IH
	 tEcTsVbhEqQVELiW6SRs9KVWtVzVlYiB7gQknMFRmZBAFm+/hTAeFcw7sRLK41WS3ioqp
	 br8VZyqZ8VUrxYQpn3Ep1HpOJ2+hjxwuwN3Dd8l3XJBmAURwMK+peki7triCJ/Qipiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0hTCJw9;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EA6606A689
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08EA6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0hTCJw9
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e9476e26aso3714899fac.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057111; x=1796661911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=a0hTCJw9RXVBFABmpXkYPRs831bRiAaJimccuiVW++IVIFnen4pykGWglXrkdaxGbl
         SorrWDdWCnHmXYOY8gD4LlqGAS5vgy+1U8JZ35tb32SJYnr9w+iN2WWwE+S59/+yOgxN
         zzChJmxAPdOPdjBfCqHST9ce/4SxLh4AfGNwyh9dUfOzOybRv8ZCKLmA0IgwyEPdCg49
         ndhSW3sPqZGssm85k6knyqhDHOSjfcgWTEv4a+t+pmEAa0LHE0eBq6hND0tRuATgWjWd
         2BD9V33Gti+VczF/dMIVExLnXrV9mXzQRXmOzm8FyZw7b9Pex/6xN0NVuGm9Jsac/5Lv
         JfKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057111; x=1796661911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=Gbi2sYDa7XucANZphI78Se3fUNrhtyXA0MNQ/7Vqzr5Q1457FVqUyuo4mZhnDflqcD
         H09R5TRLXPKp9Qv0Whc2Vh7Gh33TDug+oqVC3CUYOXdbP9Rrs11pGaJAWWDNPHu5b4ku
         aiPm+EXahIw2V/Oj/5wbT6+Bmb/OFUwVgIjEUznSWsLKwW9jm/inW9sXahnv3lohKwLf
         qXz7OtrTeAVilSdJae+ZbxddOZid5Sk4iSxByMgTU4jWoCyKMskMDKUjVaGqDCK3wZjs
         f1fzAwfpBC39RvilLZMe59Y68DDJsElmADaepsTzLFtASQj886LknvT3o/IH+/ieOam9
         SgcA==
X-Forwarded-Encrypted: i=1; AL+hErFQIPmLmR8rt/DXorhPBezw8f+2eTvvCpvYNv9dGg8melP26L6H6LEOzPZcNB5FWMfnqBM9eNjw/86THg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUKtAy/suEsb8cP2bMROYzokZ80dpt5XZuLyXASyqTRWqvHtu
	CmnFVn0hTteHejMJv3jDFwUPCXLP2ieHX+PIDphCh3OlJY5VBdMA/0cS
X-Gm-Gg: AZFdTZdarTxN6ogjzzZ6SYjK+eVhCkH1EdNvJMzsGLVkcfrRl5W9BbbZrQo6MkmVvUw
	59OzinpzMi8iTmnvTCAKogZn5JUjBO5xIotqzZ/DsPr3N8jRfJkR1oxsmbzjrHbGTdI4U4F8c3L
	dNm2Q0/UMFPfB7OjlCOXeRd1Y3eBH8HwIIzuBK4pmfSgXrcBdafT3KTBE5/tgWF92Ec+712py99
	wrEdovkE2R87VbFJI8cFD5shtODmrD5bW2Md/fOhswd1+//jXRH96IsoVnHwNh+ta5Npe4ehVBO
	eIL2CCr1e1GIhutoFkPGZlav+h3AxOj3bzd1jtUXgdQXuxRz7T3fzLWWe39d4KZGBNVTh7iI3Wt
	ACn5MfQQNPcerbnaSOT+1QDASXBbfjBHRJRjX6rbwkB696OiUcNwKpiw9aM646E5rbEExMYFYz9
	ZCtC2Pdmi7iNPGX+TuBgMrhketFBwHpIp6TMxizbaiDR7tfm2fAYeAyJ7P0WwfQ8Fc6aX6fJnJM
	uKy9t5r83RbIjSYFrJPG2AFAN6F9rUmqaA7ov1XoYdcWGmS0rz+WasMj+/QEHwQE8uAZLwCDbKj
	B4iWSottnIYX+R9unQc/6UO0cYWV6jpO/kYtUVQC73GEWw==
X-Received: by 2002:a05:6870:e191:b0:494:84a6:cd6f with SMTP id 586e51a60fabf-4bc8434fa44mr31263275fac.41.1796057110905;
        Mon, 30 Nov 2026 08:45:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:10 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 07/21] ALSA: mixer_audient: clarify USB control message definition
Date: Mon, 30 Nov 2026 10:44:14 -0600
Message-ID: <20261130164428.2930348-8-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

