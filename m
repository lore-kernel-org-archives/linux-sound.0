Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138276;
	b=vSP3NTjycgq2i0ZTEP9NFh2ykgFLPovjwvhBoBbuS6opdPFWVqwdMBIeoQIPyKFARAs4
	 pftw3wMdmynHVkojtc0K3CGJftPS/L2zTvqOETsdTFM6BZVtghy1Zcgq13M1Oz596zqVU
	 RH5m1E9Re6OV34gIhtLZo5nx31hrM8856f8GeApyFui9YfPop63nUZj4aAn5ERA34cZEL
	 lC9KeAlwkrxWVErOm1L+3ODkcv/YIHnZU3mH1cgYPZsEASrVCuNwSfil1ikMsWbwymF8Q
	 nNv025t8J68dgZV3FXOH4pBPzi1BvcT1JMrwM0BkI8lGOwK/mFRyVb4nLA7/MfzFIqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
	b=S/661vvx3l5w14MpXNUGN5jTMBTuANz3fAARea0+bGA66V41a+FkLkxnuH/5tR73bD3Z
	 otK6tkbfwbYv/Fn3wDyE3Fy3NLjAolyZo9clFcfQQPOziPL38OdaRQwOiThLwQ4ylLjgr
	 ukV8TK6lsnTRJU5aPtrV0zyF7/56yRTClmNKCgfHOzRX25bJRzAB3UnF8bjvNim8legAU
	 uORzVPBQ7S25o3pAXTSies7TE0pDV3DApHYmb+mTD5P//uelJIavgepIlizV2KwMaBuPk
	 gbm8FjzymgzNhgDO+4cdeLMjx39Uimamvt2A1g889s7eUmNIWEoKCOfibzTuD61UAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9mMMde9;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0712606A336
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0712606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9mMMde9
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716c0217635so2984083eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138275; x=1797743075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=k9mMMde9IxyDHZ/f7jgtgz67M4plZ5BO2WglP6PdAFlPkgp2jEugAMyDIrBllhryDD
         N9VGfUDS+nU0MwtojAnsVoFWm9Grq7SmS4VlEce2EXe2r4qwESMTNeW5IbTmUdXXXPu8
         QuofO3pnSnKlJdsixV7zkl/3gT5NbeWR12RY1lIJhwxGSOQy4hfsl1cPNUC/siT5so1+
         Ht/6ZA/aIXmWeSoOt+PTHPOOTFXSyaw1j0qfdo5JukkQpWwbbucJniQJDWCJI3hpvzZq
         hl4+oD/ZInwHyoYiE/a9KSd+uIemImE/avhgzqrFQp/6q6rgu5/EVimkSGN0U7IdWnuG
         JWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138275; x=1797743075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=f+vXYQMqDyjwGqz6AtqIV7ucgWhD+Uqnk+wVCGlgp6pRBLxZfBQUIJ+zA8FuuPW68x
         MyDV2OVLvBBd1V9tOFrdmPWa0cANXMzT7ufubnu2kcMseJGWZkPb6ZxUZSWjwIyrqNgT
         UKpCPekEa3yPy0In+dqRvpd6HAfrB67rFZYVRJoV7gsO+itV6t1Jkvz4/VCWlq/C+BD8
         mIyudwySgG6iR24QmdRm/zR/qdq3VWWM+RsCx/d5sxoc163tY1ppmrEQrsiBHQ5kBXP/
         +L6J2pdWSC06f/J2+qdnjiaFgMCGvJs0rK9Q8infCNn00nHH3LQydV4CrT46GMDd1xCq
         hhUw==
X-Forwarded-Encrypted: i=1; AL+hErHB2xL2G9o8rnxi9ybolLfvPoO+DoPDHnfL7fxWLOw/9/aNL8z0P4ZYSY9SEPLdh558ApU1ABzEFRtvmg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BGPJZKEDOH9+jz/QBk8EsK9fHgSXsFe0ARKKKWqxg46jJbGwS
	AdJoEXENPYfKSTVSqi6wojtonlbtONTkpMBg2ofuVKpDNS9SVzsjgc+e
X-Gm-Gg: AZFdTZf+jSuQPPqd9ZgmgspBfqc1T2qxs8JecFzvR9io2BMJwiYrWKd9Vhn8iLvhwRJ
	b51YFyE4m30OCKRzxGoWoeQ3HuXufElBFAdUJrBqTQEHSCTVdUoVA2RD4C/8uo/GgPVIacvC2G9
	RRAq+E46NUzVG4kF0FX+0oGusfas8z6Qe13Cuqte3GAMSe7f09EMCYDCi/34fkVGqt78nHEVEzp
	z75B2aLyiR54xHGwg6fwXum0PP08nFErYRSnLQk7JSiiLzquwoYze5jYqhAaS8/rhpgutaT+KQa
	VOhIgD2BAs6ZTuMze/4x+lsttI6Lt8a4PUd+CkKfxFdGZF9pP3AwubYBt++b0VHBQIBs005ZnKh
	/xTqhsNMklVehDjBi0kdsW+nxbgjGAyd5mFDTZlStz9P9xnL48zt5Q1fxhZVwMV/WEL6fQ6CvRY
	VyrebgJ31X+ziOLYIFsnhFHFz+WW7ZZC+xFbRMLu0DaWJ2gUPjywitjNLGCrNmThsBLKPPMVXHJ
	Hj8DYY8TOVYYWXrf8IZdhLT3YCAA7a3QTqgxiTm1p32FZWRm04H+OoLcqa4xcKqqj7kA5uDHrjP
	J+Wd176YNuE8K1ntKws34L6XkJuaxjkIKEjiFLyG8s/9Eh0=
X-Received: by 2002:a05:6820:88b:b0:71a:d6ae:502f with SMTP id 006d021491bc7-71c5bf8f508mr2566928eaf.40.1797138275018;
        Sat, 12 Dec 2026 21:04:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:33 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 17/22] ALSA: mixer_audient: Add enumerated controls
Date: Sat, 12 Dec 2026 23:03:29 -0600
Message-ID: <20261213050334.4145299-18-mrwillporter@gmail.com>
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

The iD14 has selectors with a fixed set of device values: output
routing, mono mode, the iD key function, talkback source and the
digital input mode. Add an enumerated control type with a value list.

A get of a device value outside the list returns -EIO. Mapping it to
an item would show a wrong value: on the iD14, an unknown routing
value shown as Main Mix could hide a route that bypasses the speaker
volume, cut and dim. A write-only value that no transfer has
confirmed reads as the init value, as a write-only switch reads off.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 139 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 134 insertions(+), 5 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 0e0c3f3c052cd..dfb800289fb61 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -42,6 +42,25 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 #define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 #define SND_AUDIENT_CTYPE_FLAGS_CACHE		BIT(3)
 
+/*
+ * An enumerated control: item i sends values[i]. A get of a device value
+ * outside the list returns -EIO; it does not show a wrong item.
+ */
+struct snd_audient_enum {
+	const char *const *texts;
+	const u32 *values;
+	unsigned int items;
+};
+
+#define SND_AUDIENT_ENUM(name, texts_, ...)				\
+	static const u32 name##_values[] = { __VA_ARGS__ };		\
+	static const struct snd_audient_enum name = {			\
+		.texts = texts_,					\
+		.values = name##_values,				\
+		.items = ARRAY_SIZE(name##_values),			\
+	};								\
+	static_assert(ARRAY_SIZE(texts_) == ARRAY_SIZE(name##_values))
+
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
 	unsigned long flags;
@@ -54,6 +73,7 @@ static const struct snd_audient_ctrl_type {
 	} max;		/* for booleans holds physical int value for true */
 	u32 init;	/* hardware and cache are initialized to this value */
 	unsigned int res;	/* integers: device units per step, 0 = raw value */
+	const struct snd_audient_enum *enumeration;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -539,23 +559,128 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	return changed;
 }
 
+/* The item index of a device value, or -EIO if the value is not in the list */
+static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
+{
+	unsigned int item;
+
+	for (item = 0; item < e->items; item++)
+		if (e->values[item] == value)
+			return item;
+
+	return -EIO;
+}
+
+static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
+				    struct snd_ctl_elem_value *ctl_val)
+{
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
+
+	const unsigned int nchan = snd_audient_kctl_channels(kctl);
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+
+	unsigned int i;
+
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
+
+	for (i = 0; i < hwchan; i++) {
+		u32 val;
+		int item;
+		int ret;
+
+		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
+		if (ret == -ENODATA)	/* unknown write-only value: init */
+			val = ctype->init;
+		else if (ret < 0)
+			return ret;
+
+		item = snd_audient_enum_item(ctype->enumeration, val);
+		if (item < 0)
+			return item;
+
+		ctl_val->value.enumerated.item[i] = item;
+	}
+
+	for (; i < nchan; i++)
+		ctl_val->value.enumerated.item[i] = 0;
+
+	return 0;
+}
+
+static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
+				    struct snd_ctl_elem_value *ctl_val)
+{
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
+
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const struct snd_audient_enum *const e = ctype->enumeration;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+
+	unsigned int i;
+	int changed = 0;
+
+	for (i = 0; i < hwchan; i++)
+		if (ctl_val->value.enumerated.item[i] >= e->items)
+			return -EINVAL;
+
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
+
+	for (i = 0; i < hwchan; i++) {
+		const unsigned int item = ctl_val->value.enumerated.item[i];
+		int ret;
+
+		ret = snd_audient_raw_set_one(elem, ctype, base + i,
+					      e->values[item], false);
+		if (ret < 0)
+			return ret;
+
+		if (ret)
+			changed = 1;
+	}
+
+	return changed;
+}
+
 static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 			    struct snd_ctl_elem_info *uinfo)
 {
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
 
-	uinfo->type = ctype->type;
-	uinfo->count = snd_audient_kctl_channels(kctl);
-
-	if (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN) {
+	switch (ctype->type) {
+	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+		return snd_ctl_enum_info(uinfo,
+					 snd_audient_kctl_channels(kctl),
+					 ctype->enumeration->items,
+					 ctype->enumeration->texts);
+	case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
 		uinfo->value.integer.min = 0;
 		uinfo->value.integer.max = 1;
-	} else {
+		break;
+	default:
 		uinfo->value.integer.min = snd_audient_int_min(ctype);
 		uinfo->value.integer.max = snd_audient_int_max(ctype);
+		break;
 	}
 
+	uinfo->type = ctype->type;
+	uinfo->count = snd_audient_kctl_channels(kctl);
+
 	return 0;
 }
 
@@ -592,6 +717,10 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		knew.get = snd_ctl_audient_boolean_get;
 		knew.put = snd_ctl_audient_boolean_set;
 		break;
+	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+		knew.get = snd_ctl_audient_enum_get;
+		knew.put = snd_ctl_audient_enum_set;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

