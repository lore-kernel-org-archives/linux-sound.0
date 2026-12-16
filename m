Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429937;
	b=XOTX3yefg2OBp4jBJwBJtj6NPD7LayJTa2JzHMbMYPdRiHr9Us25wfqlbGMTCXHDjFsE
	 f19F66cuFTyDt1Q3nebNtP5Rov35AEB0yrEZYumruCToIku6UXNjT/iS4LI0kFaci+CVz
	 KVKAE9yBSqEd3aRUctYixDGBwsk7AwZLrg8K33A1mwQa6LgNmfg5SB8kUpHRn68Lt1an+
	 D/AjU1P8kbucRxQcspYx9moFJO6KwNIUQ09tWWTrrBVi0j3X3r9z5Cxc9szArJntmq71M
	 pHOhO0ppL9IXEatBd7w0pyiyH/VIZej6AglzM+7zhIJYqbbv1uNpWuJn6U2Sy5gygNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
	b=aXVqO+1GolTKnFy4oLKKPGrnU/YCxCESQZt3b9i1zzq5uRikPg3mZsHziFxmztSvulAR
	 dgPeU2MycYJZV52skjeKNMTDaa+Y0vX9l+vqMiiDIWK7RNdt4Xe45Y4JoQfglWx3a+Hby
	 /8ZcLz+9GqUK613pwjf6CUPrlk7IGQjGoWCxwtgtRs6oQ29N2woim5VgTtfKNz4yq0MSL
	 5AMFposkHJesR6SccuKYX18d1LC7NHJnW2DKRLhPeQf52P1lIsn07r/+PFUczHlHchS4N
	 r6jAw1adsBteWgJucghWrw1Wx1FMMa7zmhP3vezEEmIHqqVZ8Z7+CknXy7A0+Q5RIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmrm+okO;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCF460A2616
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCF460A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmrm+okO
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8643d4fae53so829326a34.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429936; x=1798034736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
        b=Vmrm+okOkl9G6qzVcynAo8th5GNCIPnWs3DwR0RLg7Rn+Ar2jDqfqgxWLMTLlyj+AD
         yz0dPHEneqkWT/VzRgpkIM5I0+ZZe88rYqUAKjEuTiv6dCbG085/7VtlbEqB5lj+g/QD
         qIfVBcwNCW9C5+j8mANIrxZrIXl2liRgjwMYfcYuaC9Z4BRukw35sNwqlzQTJ47KCvPw
         CuwMGEfCO/6fhPFo+d9/94jwy9BUks6L6ktAVGxY3zy6zTd8sZrrS2/Qm0JhLqXrmjeS
         goEclm8a6G5Dv69KMuoS9s+yneoHYtBGeBDuHMJawjEuOwsJd8oLng6lOLzgPbMapEf9
         AiDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429936; x=1798034736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t0m1Ql8Y1cGsuDXS4SDkuAiZ35pa8Hbh0istorxYO0Y=;
        b=l+mfK8G9vUNpnboseWRe0VKDLQt6VwZolj9FycJT/PADyp/sv6O52EwPa6Guegds0E
         Wl7fKt1W5ev65BYvFCy8AiGxqC0tBXYvWapibEfm2vYKcSmRJisOF8ABXFEsDb6s94J3
         hxEQAvZ/hJ90sgmvuHm90JzR240szCHXehHI5ZowRggXdYXTd3vqwy9Tl00BWR3etmD9
         zdqbtYnkU8s2rvAT1EgCN/lMENXgZySrqXITZ9TgnQjJkzHTCPttx0ni4N3ePJ9QriGT
         n4PiXIUZu1qO5ArPfQLEkqeYYRPzfJvqzzoA2IGNi/Xc8YdJjcyyuuf+Q7e0EgOsI4PQ
         0m8g==
X-Forwarded-Encrypted: i=1; AL+hErHBr3UDoRg7rkLi9t18LkCA2rJcUzrmwveAOQ7anoWjxk2F6flGI8QjlCXtuS6D2Y2Sb4Lg75MR/cycXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFB/aEi3abDKlli4/MzbZnMMgPRFjsq2UW+3C0ZtL7HinsGA9fG
	GTIrATvrFkLi5xSG3Xw2aANK4NXnluzV2ParDniiOuAoPigsHuhYxPnp
X-Gm-Gg: AZFdTZd4Js8MUflqtfqXj3BG+IjV0bx3V+XJoeZ+e1wgcX89pK7/6Nmw6/MN4HuF7pi
	NlyjF8ZlT3AN8eEF3vWBmRa+hw6GpBPVpUBSPk0dgOJQPxEE/l4x+0GsTF2N8yb4im7iGAqRqnN
	sWjlbvurLw3rjv/CwUfy47osYICafdi29r+m/yoWQXgQiF/a4HNH03zKEKRHVxSnGDH8u6y3Ch1
	XmEGa9IQxaHeXI5fsk1lC6eH0ARWe2RfayVWIyHhRhK2KYAytjQsy/5fE3By8t+TQMFw/EQ8rPa
	6jKlaJElbnPsE1s57IBk+SLeMV/pnyXC9WOG+4e+VQ0AL2EaAVpizWkPHEJ0oNa0y6YDhLRAHwE
	7K60+AEz8vus4R+UQ4yulabHA1leim1Q6x9TJEixfviubXF2ZPz30UVW9gn71TUdqTem3GQNUwu
	YNsVeoZ1NOH23mine+jnDQGNPKX005qzFm6FssH5eSHfSBP30MRWU2Ohwr3NGHoeRoZtsEHKXX8
	yVw1HDpNWr3YwtlVPrKV0XZlrH6i6owPMMSy5StsADaIVM9UnYd48NnJauYFRmX5uu39pwh5Zgs
	bX/0S8Yd7dTeUcqn2d2tUklzXCpwtcYoPy9u7UlCfHneVhvSLSNrumpuVWm79rpDTGsHrpNyr2R
	4EE+U6UP4JO66Kw==
X-Received: by 2002:a05:6830:82ee:b0:864:4cf7:f4e9 with SMTP id 46e09a7af769-8661c9ca577mr1734157a34.2.1797429935746;
        Wed, 16 Dec 2026 06:05:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:35 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 07/22] ALSA: mixer_audient: clarify USB control message definition
Date: Wed, 16 Dec 2026 08:04:54 -0600
Message-ID: <20261216140510.908450-8-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

