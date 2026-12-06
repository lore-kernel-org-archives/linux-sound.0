Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575601;
	b=0/uZR9oltkRzp+ORYOeeT/5IHLkDybQmchFcL+G1KNt+aTeTp+GlPtD568sfRQRMoB03
	 I7+03L1jBHOqcgjTVzcQEDhCETII8qiDB/fpUl4AY9fD+afR1XIf/K+CBtdHr66t9XMa7
	 qjbeAmMtQA7ppZ+vzWbAb+thUJNLgawR0YhalKOtYp+Tty/GwO3So/zQLB3/RJY2HcoWl
	 7Y07qcuZohDDqy1YWTTEO5qo7PMvEyDV6VUfd2T1hzOfwfjeMScDNZgv8fFX3TixngnVQ
	 pK1DQ8rUerEyt8+q9h8yiCwuBmZIHvZOXXdc9IVy78eCV+XVJwe5duguz5q2jYtjSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
	b=1hf0rENt75trbex2L4BJMNT9SSZsmRtOuaG8nqFrC0lPW8jmxfpu6LCVRP3ZimumvXCc
	 i+gK1dlol5NhfWf/UVge/v0gNOkEKiA4xxG4bE0AMEzlSNQ7egzqKJaJsGEpYG68i5Umt
	 t75KTYKnxGb40KGPA6pll64Yd9GuTnaFTHlkuEMLWbdg6gdX+piGdGetbxajgWJSGdJlM
	 9z30eCRCW6OSNBF6LWwQ7BvufdEdjmAQWZwVFpDdfd/wSlIDpAc17KfRqA2rPIBnoZAPa
	 s3oQvweQ9kyDxzCfwCY1aiZe52xb+pPEGXacxmAx1dOoY0C8fIh86vgmF7nS6yushIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muATQOzL;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F5B606A339
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F5B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muATQOzL
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad5f20016so1528961eaf.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575600; x=1797180400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=muATQOzLzkY9jwMn4SD4HCUGj3dSlgSjVVKFmpofE9vIgPbcIcA/v+9rFBAOP/j0Sq
         9X2YgRbrTMbxT12IwzL7p5QH4bQ9jxZewCB2edieyGe88vGs68U6CfjdIcri/c+HUpur
         UvTszF3DzTmBivOfBH0z8307hj9XY8nRrf7f35+yhFuvnUsbI3jGMgzb1FAM3imXKgnS
         bgHN+SJ8iPVI5jLQ+QwAslCWHgw9RRD53Kki/zI4DTnp0HFpjnU/ALcfKZtFcC9W6NxZ
         +vQ+2UI2e8RGxCuvU1U7i49qLEx9RfdD/kwYRDkIeIhDnV8b91Rq/ZEIZk47wtszpL6C
         EPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575600; x=1797180400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=U85sryIXFLFP1fluFZsyPS5eDjRbPQ7PsqQXC0hFo4LTbEMxxQOBJGRBopif2+kfzE
         Kuhr8+Gi9D82H0SMPwLDuVlsIEk7ZlIJok+Cfx0eewpdK3abLe1Gz34qT+wugp+So/KW
         CQk8WgXt3ngB4djAMoKtxvLXFqLTBe8tykNSfx49bpB1ZbgqXYKwp114c8sqtXPHgeiV
         VreYs0rCwrL5R7t2BTOIdYmCVjfRc3iKU08voJnZBFdJqNcISPy/75E5PqOGK68TYeO2
         WeCnjcxn92dQpBDMgp47IdHdWgFXMxJqUFAj6r1cWc33Z692JKuEUWxvw/rpa7RoS8r3
         b2cw==
X-Forwarded-Encrypted: i=1; AL+hErG8BHknf+3iNQWC/8SQjBhZD60SzgEF5NTG+I1Y4Xg0TTD9K+r7QXowvHVaG5YXUYUFiUMZ30shcOKb+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7NAJxFvl1sT//0eG18x/6c0OhQQDNMiOWRHD2CDGD11bEb6Br
	MZHHZ4SacgYUH2HGpBZmO6aXTxd03q64JmSfw6bUDXMFm9gCCQr10iNy
X-Gm-Gg: AZFdTZcqHMaVCCDT/NqNUvYaQSooQD9QPT72kXhq8rFGQuFK5Lx43s79dXszuU0vk+U
	R3qyvXy4lCa+2U/CjT+8RTG4eqVQNS9UQ2UigeNb0h0ARxIMk2rKGeWNL8Y0692YpwNyunrxMRK
	ck3bV8B2gXJloMKIFJZiDScMDjvNzfdiOVzCzwxQvIZCX8yunj0I3j93hhOIb2nnL7UcRCHyRlt
	RqNt3Kt5DQUcVFFIktLqV5bzQMksZeSzK7B41+AAE7exXXAi6ATOMfSbph8IWlAG6yjtl+OpYeA
	qxpMM7uuk/6DBNLCiBzNN5lEjWsA7UJGc7/yW9sISAwiCYPd+u3x7kklr6wieBV/WynIN5W2xTG
	GGVSyXvGkdTbu2aj5mJjtKtxAfK8jnlfC12k8pcOY39s2jRscdbuYkztbCs1Z/5iFtdL2v0PI5I
	zX5+wVtWOvAN7eckHo12ZUvBpp4K0/86Ox5X66u/udPRrub97rCmWr//WCCz/9DUICxFds/CnaN
	Iz9ZZoJSxIgtxE4vZYlZWA4/k0ijddKak8vLEDwthgvSsrW0W8kVKEpFXtxVryXxccsXHk/ZinY
	aAK+qPk+IgvHBW/2xEILYBVAVavS2oqosOBhvEdIXnuqqQ==
X-Received: by 2002:a05:6820:809:b0:71a:f0a6:e2e4 with SMTP id 006d021491bc7-71bf1acf21bmr6169118eaf.8.1796575599980;
        Sun, 06 Dec 2026 08:46:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:38 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 07/21] ALSA: mixer_audient: clarify USB control message definition
Date: Sun,  6 Dec 2026 10:45:51 -0600
Message-ID: <20261206164605.3509988-8-mrwillporter@gmail.com>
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

