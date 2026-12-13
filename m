Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138282;
	b=B9MxTnHIxkEpb5jevAboaxfE14jm8XQXXEBPvOrXDQGRhECAl4sPHPJUx+z45BseY/cf
	 kiZqDqNtmRfgAAiS7AQ4CNUmu6v+9sUh57nNr9ecac2iQl5Co6SMGvzf/olNTAnhQe3KC
	 jZVq0o9rSRb8r5+4+sW37s9wr8ijkb0JVAWL0yjSPwD57IMROGn99lJElx3qMKM3LymIv
	 shTxLgzHP9C/BpaJn7ha3wCUQBCU51uAXaLCuWfddrlcjahratCp/fdi354L8vyX20MvX
	 JFGJMvQfWLang6prBEVCQPkh3x3HYHdDHrzInI1MFgRn40vvFZmpxc6teasnDD+Kcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EIDQFEz+Z5OL/iBgqQar0PyWsLY+ueXmNZv5Bk02uY4=;
	b=2Z8TmfJvfoSm9J3evvlaIi8HoPqiN9rNuEHXA/+k4lmJvwN2xNcWcwK1kt93L4V1jsG1
	 R1ZVeBZu36OvDerh65M0l213o+jhm6eDKjRo0otIWZ7zakHHMf04GYuFBinW5ULh5+O09
	 uhXHvXQxvh6vQW1ghh7PfojjDXX0t6X4FoB4fMX+xIQpwujEdoObQ+9hgZQlhV/w4eSQd
	 gLKxfkmsHVrVK8/vQkm/MmG1lCrBiSEaUgV4P+sK+PCZRSmZDygiaZ8+lvH1KmXJxZvNy
	 MhWyq+N0xZUW2NKzkeSheO/6ll6WAhXZ3nnfFor+FATn8M89qQAG8mdPJ811bTydx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW1Z28eR;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DD3606A680
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DD3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW1Z28eR
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702fd86d674so2987368eaf.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138281; x=1797743081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIDQFEz+Z5OL/iBgqQar0PyWsLY+ueXmNZv5Bk02uY4=;
        b=dW1Z28eReRrVL7uokVnw6OoNxpCj5AFj+Zw9uqqETeIDqb8u/7ttPpVUheYVluVNfJ
         p79g6MPqm4aEwWQ1myt9+FtH1+g5HgVdKpzUQRF4nahKsuyE7Wn2R/4Dhxx1NmgrPk3s
         mVOtJIJImTQWFEqLN9jS9xLfphHU6aGr4qQb+v3R8011K9f20Fp556ibtCqv/FgA+ON3
         JnpEeOOxLqJDB4ziuhr87jIXRGmK0W0ERyy9wgTP4CPVeIOg39gcXnHD6B2OJ/Rbx+Ec
         lNNfNvhge2sFasFTJnNmCeL0Eae3YoOX8CIIaoByXBRJFy0n3UEP/XS+wXtVeG2XBze0
         /Nqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138281; x=1797743081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIDQFEz+Z5OL/iBgqQar0PyWsLY+ueXmNZv5Bk02uY4=;
        b=QkVnWT+VXR+Ec3qr9tfhsgQZ3bhQp+9SB7ZmJ3Ip86JqPmhrRofT9prvLqdaaCoTDi
         adDkgycL5NtaRz/jTedZEaJI97iDvXiZ9lwL37OLkS96xf8ssgUL7r/zyr/rnk4t9oa9
         DfYfOr/j5glV+9iBmF2VEiHJ40eJxQt/OlvZEm2Z9G0PTCDt2ymsJoKtvX3LV6fHoA1Q
         xHPaLm5za5y0UHPMRHZ5FuGUqzqOPlClgDLurZkA1i8+cpJoZ1oHYQiB1c4AMj0VuYGL
         xEFAiCO2a6MCvyP9m7mF/bHkaHr7iTqROQG8KGV8xBlobKtx4QOOWZOx8tXmsUOdD/Eg
         IOig==
X-Forwarded-Encrypted: i=1; AL+hErGDbPthKzTmQaAGHSgfkN9X+t5EVAlZMZpMlnkKdVcUm/YKLiteR1myMDe2+RrPb7JmWRJvY/1Cp5MZIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8blyvTxpkP9gbP0fweTVF7N50NJLlvekzZHYAG+ufSHwJsM80I
	/yMS1GTCGKn27oAawmPqotMqjLd8mOYCmzN4STJ89ISa4mKVv48esKkt
X-Gm-Gg: AZFdTZeskfyDWwBJ6J8SR3+Ty0khXvk/ECDoZPClf/5ogiC/bSVB44pgbbMHMHw734o
	+Xq3vPgm0aEM/J5b2ET8ZI3T1QBkBl7tqYsRdutKx2qgrUO3OJLSC+coCOoN0TLhSiykHCnNLU9
	lNpHTd7jwvqBN3K/JWroGcIcTnpMNwfGrHfdhHvMI01nWVGop10q39KxMDMYCW+RViszaSDVHrj
	o6+t7OJ72ERW0c8M5uljySJFm3/da7zRHlW1AccMelDnNJ6805exesewVQ6slu7Rk0G8PsCfxWH
	mnMoliGxeWPPZ1QBNRI+cdcuz4jBrud++TKptIXMxMkNBCGd9iXkSOk0mFL17g7UELrZeQLauhE
	MZ8jXXMhFQyXJ/q3M/AR2NN40oIRA42V0lhTxFJgEd3a9oUICSNDL4XlcVDkptTc1isvXpEc10o
	m1bCe0n0BuSWK576/W7/FINGylqGFRJhAOp6RmLdvZM1RQwPROr8JYKCHt/d8bvLcuMc3rlnO1E
	KCLUVe344LyAu9yA450b6mw/a7LqQntlfDCEQ+5tih93GQKwwAzd+Xw8ZEZrIgDj2k1Oz3NQXQv
	QYQPM1iiMfvffPufQy5ngrISA5m7EoulP8hSF5NN2DSuYQ==
X-Received: by 2002:a05:6820:625:b0:71b:7787:a1ea with SMTP id 006d021491bc7-71c624fb315mr2627356eaf.62.1797138280660;
        Sat, 12 Dec 2026 21:04:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:40 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 20/22] ALSA: mixer_audient: Unify snd_audient_*_set/get functions for different types
Date: Sat, 12 Dec 2026 23:03:32 -0600
Message-ID: <20261213050334.4145299-21-mrwillporter@gmail.com>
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

The set/get functions were originally type specific. With more and more
types needed we reached the threshold where it makes sense to merge them
into one function for get and one for set and handle the type differences
in a switch statement. Perform this merge to reduce code duplication.

Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: send no GET for channels the device does not have;
 add a default to the put switch]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 306 ++++++++++++--------------------------
 1 file changed, 97 insertions(+), 209 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 7e217eb2159b9..ce123a2bfa004 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -678,83 +678,6 @@ static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const elem,
 }
 
 
-static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
-				       struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int nchan = snd_audient_kctl_channels(kctl);
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int i;
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		u32 buf;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &buf);
-		if (ret == -ENODATA)	/* unknown write-only value: off */
-			buf = ctype->min.integer;
-		else if (ret < 0)
-			return ret;
-
-		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
-						  ? false : true;
-	}
-
-	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = 0;
-
-	return 0;
-}
-
-static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
-				       struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int changed = 0;
-	int i;
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
-							  : ctype->min.integer;
-		int ret;
-
-		ret = snd_audient_raw_set_one(elem, ctype, base + i, buf,
-					      false);
-		if (ret < 0)
-			return ret;
-
-		if (ret)
-			changed = 1;
-	}
-
-	return changed;
-}
-
 /*
  * With a step size (res), an integer control counts steps from min:
  * 0 ... (max - min) / res. Without one it shows the device value.
@@ -773,8 +696,9 @@ snd_audient_int_min(const struct snd_audient_ctrl_type *ctype)
 }
 
 static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
-				   long val)
+				   u32 buf)
 {
+	s32 val = (s32)buf;
 	val = clamp(val, ctype->min.integer, ctype->max.integer);
 	if (!ctype->res)
 		return val;
@@ -784,96 +708,19 @@ static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
 		   snd_audient_int_max(ctype));
 }
 
-static inline long
+static inline u32
 snd_audient_int_from_ctl(const struct snd_audient_ctrl_type *ctype, long val)
 {
-	return ctype->res ? ctype->min.integer + val * ctype->res : val;
-}
-
-static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
-				   struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int nchan = snd_audient_kctl_channels(kctl);
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int i;
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		s32 val;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
-		if (ret == -ENODATA)	/* unknown write-only value: minimum */
-			val = ctype->min.integer;
-		else if (ret < 0)
-			return ret;
-
-		ctl_val->value.integer.value[i] =
-			snd_audient_int_to_ctl(ctype, val);
-	}
+	s32 ret;
 
-	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = snd_audient_int_min(ctype);
+	if (ctype->res)
+		ret = ctype->min.integer + val * ctype->res;
+	else
+		ret = val;
 
-	return 0;
+	return (u32)ret;
 }
 
-static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
-				   struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *mixer = elem->head.mixer;
-
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int changed = 0;
-	int i;
-
-	for (i = 0; i < hwchan; i++) {
-		long val = ctl_val->value.integer.value[i];
-
-		if (val < snd_audient_int_min(ctype) ||
-		    val > snd_audient_int_max(ctype))
-			return -EINVAL;
-	}
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		s32 val = snd_audient_int_from_ctl(ctype,
-						   ctl_val->value.integer.value[i]);
-		int ret;
-
-		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
-					      false);
-		if (ret < 0)
-			return ret;
-
-		if (ret)
-			changed = 1;
-	}
-
-	return changed;
-}
 
 /* The item index of a device value, or -EIO if the value is not in the list */
 static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
@@ -887,8 +734,9 @@ static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
 	return -EIO;
 }
 
-static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
-				    struct snd_ctl_elem_value *ctl_val)
+
+static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
+				       struct snd_ctl_elem_value *ctl_val)
 {
 	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
 	struct usb_mixer_interface *const mixer = elem->head.mixer;
@@ -899,7 +747,7 @@ static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
 						= snd_audient_kctl_type(kctl);
 	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
-	unsigned int i;
+	int i;
 
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
@@ -907,32 +755,57 @@ static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
 	/* serializes the transfers and the cache, also between gets */
 	guard(mutex)(&mixer->lock);
 
-	for (i = 0; i < hwchan; i++) {
-		u32 val;
-		int item;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
-		if (ret == -ENODATA)	/* unknown write-only value: init */
-			val = ctype->init;
-		else if (ret < 0)
-			return ret;
-
-		item = snd_audient_enum_item(ctype->enumeration, val);
-		if (item < 0)
-			return item;
+	for (i = 0; i < nchan; i++) {
+		u32 buf = 0;
+		long ret;
+
+		/* channels the device does not have are not read */
+		if (i < hwchan) {
+			ret = snd_audient_raw_get_one(elem, ctype, base + i,
+						      &buf);
+			if (ret == -ENODATA)	/* unknown write-only value */
+				buf = ctype->init;
+			else if (ret < 0)
+				return ret;
+		}
 
-		ctl_val->value.enumerated.item[i] = item;
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
+			if (i >= hwchan)
+				ctl_val->value.integer.value[i] = 0;
+			else if (buf == ctype->min.integer)
+				ctl_val->value.integer.value[i] = false;
+			else
+				ctl_val->value.integer.value[i] = true;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			if (i >= hwchan)
+				ctl_val->value.integer.value[i] =
+					snd_audient_int_min(ctype);
+			else
+				ctl_val->value.integer.value[i] =
+					snd_audient_int_to_ctl(ctype, buf);
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			if (i >= hwchan) {
+				ctl_val->value.enumerated.item[i] = 0;
+			} else {
+				ret = snd_audient_enum_item(ctype->enumeration,
+							    buf);
+				if (ret < 0)
+					return ret;
+
+				ctl_val->value.enumerated.item[i] = ret;
+			}
+			break;
+		}
 	}
 
-	for (; i < nchan; i++)
-		ctl_val->value.enumerated.item[i] = 0;
-
 	return 0;
 }
 
-static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
-				    struct snd_ctl_elem_value *ctl_val)
+static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
+			       struct snd_ctl_elem_value *ctl_val)
 {
 	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
 	struct usb_mixer_interface *const mixer = elem->head.mixer;
@@ -940,15 +813,28 @@ static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const struct snd_audient_enum *const e = ctype->enumeration;
 	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
-	unsigned int i;
+	typeof(ctl_val->value) *const v = &ctl_val->value;
+	const struct snd_audient_enum *const e = ctype->enumeration;
+
 	int changed = 0;
+	int i;
 
-	for (i = 0; i < hwchan; i++)
-		if (ctl_val->value.enumerated.item[i] >= e->items)
-			return -EINVAL;
+
+	for (i = 0; i < hwchan; i++) {
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			if (v->integer.value[i] < snd_audient_int_min(ctype) ||
+			    v->integer.value[i] > snd_audient_int_max(ctype))
+				return -EINVAL;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			if (v->enumerated.item[i] >= e->items)
+				return -EINVAL;
+			break;
+		}
+	}
 
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
@@ -957,11 +843,27 @@ static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
 	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
-		const unsigned int item = ctl_val->value.enumerated.item[i];
+		u32 val;
 		int ret;
 
-		ret = snd_audient_raw_set_one(elem, ctype, base + i,
-					      e->values[item], false);
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
+			val = v->integer.value[i] ? ctype->max.integer
+						  : ctype->min.integer;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			val = snd_audient_int_from_ctl(ctype,
+						       v->integer.value[i]);
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			val = e->values[v->enumerated.item[i]];
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
+					      false);
 		if (ret < 0)
 			return ret;
 
@@ -1024,22 +926,8 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 			   : SNDRV_CTL_ELEM_ACCESS_VOLATILE)
 			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
-	switch (ctype->type) {
-	case SNDRV_CTL_ELEM_TYPE_INTEGER:
-		knew.get = snd_ctl_audient_integer_get;
-		knew.put = snd_ctl_audient_integer_set;
-		break;
-	case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
-		knew.get = snd_ctl_audient_boolean_get;
-		knew.put = snd_ctl_audient_boolean_set;
-		break;
-	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
-		knew.get = snd_ctl_audient_enum_get;
-		knew.put = snd_ctl_audient_enum_set;
-		break;
-	default:
-		return -EINVAL;
-	}
+	knew.get = snd_ctl_audient_get;
+	knew.put = snd_ctl_audient_set;
 
 	elem = kzalloc_obj(*elem);
 	if (!elem)
-- 
2.47.3

