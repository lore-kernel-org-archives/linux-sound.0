Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575630;
	b=0MR1tN4+S0HQQqo7a1kY01HYO9jA0Jz/1H44YsB/l40giLoxrbYIUVgqLdd9re58POGl
	 F7Z0/8F9t4kf7wcd5KvSKEG7zpsFdR3ufxezzFqzZl3nOhq9pR0rcpJ/R7ZUMbpGa8RU3
	 Ms4uBJIwMWL2Mmcfko0ChezINUQDdSQTQr7IS9QTYgj265pturegmSoxAzEHP2sBgqemC
	 Tqln3GjDpxepoWtxvsfZfqXDHFS7kr2tvnm5dx+MCI2eiYO6IEvZy23kEqe5YfOpGEPU2
	 zxEc08JkOi2KKNpZao0tx4Jr+O0aeh/5f+A61K/9F1NPbCuEd4RWwXB7h/xLNWhmCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
	b=Unv3ussx2fhpfG4VSub1pTTtGSGyNcfqVkR9jx7JUmdtVrwWrJkEOSLDrjvXHA3weHIS
	 LlzipQ3Fy6RZVIV+yTjNh6a/+Yctp7qkGtFDIITotu/bDrUJUft5cvCshfSsCku8fjxXY
	 Ycs1J/cR8BDZkuf3UpcaR8UgPHrzkzk/HjncDK1PgfcpKf59iFQ63kf1cYzNdUqwMEbQx
	 56zKDExsxgOiHsGpG+uFBLwTMHLhhnUVSmz0ztggxn+RW7CcaFD09Q/d+ZEMoHIs/1Rs1
	 JvLg2nE4fsuky4Q9aQFvKdOw5XOsVQFIUT1cE6bB2K1+xIGA3EUPlKsW6f9e4K7+XQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpu4a1kK;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B22F60A261C
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B22F60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpu4a1kK
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-864199c81d2so78886a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575629; x=1797180429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
        b=Kpu4a1kKiDr8oOmTYZkMGO+OI68r4CHgi2lM3MEQP7CmqtqYyN5LEwQ2ZJZ7Kw504s
         9Y4fpIZZ/kbBrIStnb2wa9Bl+K1Y4IGB9y0KDItFtEGuGoouZ8kuZKsRBlvyd5JHc/sz
         i1QCouL0ribsd3DgMr4SJBqQW74etx25MADxFsXJ3sWATloGSUSI3vKg1olZ4GJV5V5b
         x+V0B+mX8ZLb9UYolOzpO3Odt9f3hhmVQmfr9ZWmsqjJChGeByJ2lt+ZjAEx7xrUsK+n
         0lIfzv8PAGCnCbX6Z1GKPXlTe1uLN62pjuqqL/uo6Fn0dsHEwv5Ss3N3TRweLeITOjWx
         0hCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575629; x=1797180429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
        b=Re0JEm3o7i4BP8MQvwA49NRUougldSxzNmkYBQC0syx1UXhvHNK06SUl0ByKwV8ARd
         N/49CMY1P9G/R+3eMucL3Q23ToGWf/QJr6m5McgWzOSF/9XSO52xBRaLP6Ela687+8xP
         CjEJPbAOVARGhaRf5m4ZlRVHMikWJNV+oPjKWbqHUtKt/kNwqFYKYhKHPuBySZtLFv+/
         tfCINwzgmx4cWwEPsvqcwznV80BX/B1006IQbB0IjDIrPzRKytmewpivNZb+VuR3Nw0r
         fb4SiVSupgcaTOdg0aY/LGyCwRRsHJr/h2CNXpN/u85NKVidmHs3NMQ2UPkihd0U6xuM
         OB6A==
X-Forwarded-Encrypted: i=1; AL+hErGvhDNELBC3l//EhIBSF+xr+BwPWuZL3aqCZAzWU/gt/bqNKmZR7JB/iCL6Z6/BwqIMrxYs7u+cms8Gcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Ljj7QbwcU3C4w102ASHzVnoIU9LFhvyBVSrPEXdE0a+Zkbfv
	d7lH1YJDZADPh0VAYh74AtZ8XtY9zzA0S1VwUiq/ZBLFOhuqNfiJJ3EQ
X-Gm-Gg: AZFdTZfPtVfFuK4rsMAjuL3OlvN71yg8iFTfwOzJsnZHJVh3FKbVc3IocngvUItuYBA
	Hkopumxdz84Zs15PiDSXVpq0UsuB9MyUES4W+ap3+qJbVyP05Sl4szEFlEm0tCoOQHu8TjYf7EV
	clsK3H7M0cAgmI6neXP7bFq1M+ajBFoRORgdDlVdSyc+FmN8XJ5LrveyqQ54FKjoQG1jZbZseqi
	+y62yjXvFNkFyp2Ty68TSIspL4qeeOPGhZ5ysvRa5XTBfKNiNqbWcywLDQDsjZpcinVb3fpl+5t
	FYZOBTpMhm7eAuzt7rEofpFMu+Tv9W9fC2a6bZetc8BC67gY+koyV6d6tI0Ccmu/GEocXfS2fb+
	Nt4HKnCqEbZKxNYOlj4PdJ3rSN7TZaLyb39r4kFFWIEh7t+loV0tlWQEpgE8PdbdCKQUQUyF1Ai
	2+R6SQePPJFRvGJbGZTQLEPiw0JtPYKXN9dFhfeJFyD7jV/mN1ruE5C0bO78VlEDMUg3LTg2pDS
	jC6fDbEsXyqpRMQvYnzFsvFerqIx+XJ7mNFR7R42ENfD29w6J9XhanEKzwvGWU0wBunfDMNmAYQ
	1HRV4acsLx3yrb06zIKL4HCP3pNzjrsbuRoIucFiY76Qtg==
X-Received: by 2002:a05:6830:310a:b0:862:c6cb:2e24 with SMTP id 46e09a7af769-863f884b67amr9197525a34.0.1796575629062;
        Sun, 06 Dec 2026 08:47:09 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:07 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 17/21] ALSA: mixer_audient: Add enumerated controls
Date: Sun,  6 Dec 2026 10:46:01 -0600
Message-ID: <20261206164605.3509988-18-mrwillporter@gmail.com>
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

The iD14 has selectors with a fixed set of device values: output
routing, mono mode, the iD key function, talkback source and the
digital input mode. Add an enumerated control type with a value list.

A get of a device value outside the list returns -EIO. Mapping it to
an item would show a wrong value: on the iD14, an unknown routing
value shown as Main Mix could hide a route that bypasses the speaker
volume, cut and dim. A write-only value that no transfer has
confirmed reads as the init value, as a write-only switch reads off.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 139 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 134 insertions(+), 5 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 12b430ebed9e3..77f48d9a74917 100644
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
 	unsigned int res;	/* integers: device units per control step, 0 = 1 */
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

