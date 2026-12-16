Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429948;
	b=RhOVTTssmVnzWUdXkKpm7tq5ZHgQJRACtjNc01DonkqT97RTz9tVGCYrJU7GsHANMg4d
	 9ZkTmWGvyC7mDXeCRWienfrw6Dlbgt8lckYEaEtwOISLt3rCmBoVkSvLfBjiCsxEECQut
	 67qdEQGtZJQmd7xlM45kENO4pzotapwOjzlQFVeSaVLI6arrG+gkQTV65P7Dm2YJhZXxd
	 HaTod+mJp2ZUXRvSkS3PPuZn4u1nWD2nGzrI5OVjVIKKQptTFsJ2xA+2SHkABiHXwJUbe
	 B/dGDXyg/DwKguq+CzdOOa9ZWo8Q9p0nMo+bc8AeAt1TEmMnYmVBAfL2Kg+j+0/3hjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
	b=wTiaNSDj9gqUCMeX1QZqEz6avGGvLhA0sjuu/4oeBZ/Bxy2zAdrQNXKadfQvsLCZ4e0A
	 ZM7PlI+zm8XXkqlOhYgok7Y+DqWT144nCf8YAxw9nury1Q69vJLGotyb1ga8KvFKPTL0i
	 u7l+viLuOqrZIPF+89ghdrRhem3BZxLuPkQkIlpWpbMRFUSoG3mzqoFIzzJalx1fWpHvb
	 ZhEbwUiC8gGZTAcr/gIxm8y5mQWslaqMELpotBT7oRFJuqYrs/FOfckU4oEdRNgFr5xF9
	 aQN+JYXvygacqW0jQ4H85BFYRlZEbYoOMZ2KkN7t/aWxjy5OEhaT5sjXjWO9smrwwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjYoigyB;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B431606A68B
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B431606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjYoigyB
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8654be80da9so1281634a34.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429947; x=1798034747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=IjYoigyBKVs/GLii04ZDJ1PGrO3lGncFk+pBcktOI0wf2ddQ65JYL9ArMs9zUy54Bn
         jPw5E/bA+t6R/i0UxFk8N9nCmXTJZrfJYqO3z8QuY3x5hREuwYRKtUvI7C8VNmnJvsVA
         wA0F0F6ezWgZq+FbRJ6fDmgjJD9ZYomQeI6PR6qKfw9qApHnMu72O/xuaMVQ7CJ2wRgA
         gcvjooSIbY/QKOvRuGxNA/4uunX5KBpisllQ7+RVIuMrcP3SFkY4cArCsE/O5NKFoFGk
         nDWSCPNgQKXC/YxK2D0HDZ/qdTypp/baEEBaFXr7dA/WlIOS1G5iX6c1AXPe1QeRdtsd
         mP0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429947; x=1798034747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=m/4Rzhz/yuo4y2HA5D3PDWK7Sigg99OMJJV2WfgTNMUcKarEE+OpuhWSZVFRSvsz++
         oVgECXfYz76LTTuGnqP+BS8dVVU/+Ev+/H8MUYPAw4O4sbefaV9tc4SjMxguhxXsIoLi
         NW0/QjvrooU+Am8pPbQV8nVj3uklQrrDb+R7RQiJstfpjKTgeo0XBo4lrbUb8qI1p0T3
         ZWfg8wTzAmX6EVUmEueMizOS4LV6XeMFzks9NVGSdfWhihUQ3KFj1E0Cq+NUDSbw9NNL
         rdYdLLFNVf5LZetpU4yh+SK1l8QIFMnUEAtZSWk4Ee+F65NZZfuIvZw/1p1K6jURa73k
         38mQ==
X-Forwarded-Encrypted: i=1; AL+hErHkL5nGRJkoVdmVDVac2RRbRCORRFiwplUoWsZdwkc/C57peWeD3MrupmN/NtTVUggpm2w878q/7dqlUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2p+k5lvDl2RQBLqHWFpX6LSvmlSaf5e1jA6wkuBDCJqWI7efu
	yDDVcJ9TC4imu6Y6S+VVzC4G8KlQX2P32d5xhM/elKMU6vOyIlBogdhI
X-Gm-Gg: AZFdTZcNPW4kwwFxlCA7MVX644V9F+60/bOnSqeJBuxlvdpCEA5hmc5/W5FC4N5vx6E
	o8zKecl7cPkB+oNFuQnN08H3S+g3lB33RBiMzLdjGqxpE2GGiP7Vki6LIfX9+QltJbUW7A7c/o/
	IDDBpUWAuWOckgReFu0qFE09ox3aLxIDJ7Y5V0AppDmV0t0RKAhl/jmTRLYyYMVa+kJVsNpUmob
	RZHKma91Wy/YjCameBAcHi4eCdvanxBRvAhFQpqGCyPXkxfaQkiH7FqN64j9F6aWHXxEHksq0/D
	RSJzNhwvprrXsLzNND+6kRWCqwPLKAB8mpOavKh8SyG8BaXUZcRoVnrbgqXXE3dgLaIhgTSfePy
	9nUuT6Ei2Bcwn1zSq8HptNKWbhOCplobtFoVpzN2OM5NGPdXMtdvPMIqtfVhqet4K6/3gmyN1e6
	G3xJZ9TpURTv09vkBRb3KGtp3IR1KwLb9qDH1HSeNb4nnvwdqzhXW0QyVNPUcC8kkitOWzBWFd+
	hJVx9GMetywZDUGxY+fPSf9nvHSnMY+V/kf39ybwUGEYKeDB+4bwOv/j1PTmofCwcq/Iyoj6c1n
	lzYB0XLMRadTaXDOhF9tuM2IeSA/WiSCRS0eEjkhd8X9C3rI22qHk50kblj3M+VbESeC2gLm1Np
	ZXeYQZNmeehVl
X-Received: by 2002:a05:6830:2682:b0:863:acd7:a725 with SMTP id 46e09a7af769-8661cc45bf7mr1711903a34.6.1797429946762;
        Wed, 16 Dec 2026 06:05:46 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:46 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 17/22] ALSA: mixer_audient: Add enumerated controls
Date: Wed, 16 Dec 2026 08:05:04 -0600
Message-ID: <20261216140510.908450-18-mrwillporter@gmail.com>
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

