Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429941;
	b=E7YgE0mtbRTN4vHFT0OFf8YVzY0/Nr50mZMvl3kj8Hu7Vx+yAvLpAJrDq4+TE8o6SbT9
	 fVPOeGFrWTEkoQOEKCDh3RRpu2s6IBIPN5WeX35ri4wc4SIMplTXPEfJLq75XyzFc67oI
	 rr4/LtU1QniEXThcPOziabnYDaZvv7zESDI4RuWglbX7lRxFoPnQrh61t8sSwQ7s2t67Y
	 0RRTns4QkgrNd3vYP7UZS5iuZz3D52LoZbhTYoL+9IqvbBqn2V4ek2QRWJ/Stigib0p1x
	 XlkBxf1EmJBYeR6vUBTAyeDlXobBtXu73qCFKCNRT9zPv5tf0nhJsrnTEVRkUUFQLwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
	b=MnsnJsaTTsSAB1oNgjTJIADw5gHbznsiL94FX/8EXNMqQ4MVeekKlDw0j41jX3pNBqSl
	 NDtrUScsgkXKuAQCez91DYOWMkzM9JDezuahQPJOnm2Db/ajMLpvkAKOXrRtBucRKuPxB
	 y3rrmIefs0qFLBHG7SQPMsEn9tUa91YObNPzjHVQW8dkagr6JyVLgmHbg0qzutvE6m0DA
	 LRpK4Xssm0EigpyKyCSyFHx9HbqdeipyQZIsKSc6GpWDUS0tJvNCz88wqVtSePChThpD9
	 xl5CGLuyVLEGUe6Ir6WlDdMgrY8AhVbGdyD+cp3F6DgcxD8sd2VtGq/pWALPwm7vo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il01P49T;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3443E606A693
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3443E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il01P49T
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4b563403c7eso609826fac.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429940; x=1798034740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=Il01P49T/4cZiqOHXFkTqNdWLf+yS3AHYV08omZfDN8X+Y6BGFRMmEtNsI2qO73Wcg
         wHsODp5uWGkGrhHbHJTLovfIiUHQqbspHOKcU9cgXadRrDg3PbU8wXAo08N/9TuM+qJ0
         DPrt860a+B2EmxZSHazAtEQyfIOQSzQpyfz3TemgwmOwJIXq7bDlU0WYPBtV42B9CByY
         nnX+hwEaH6Hjr1/UcfB5Oc3Ydz/v3Qvs1V9kL2US+hTVuHF6PUt8MBB1Wpub81coFw5U
         0m9Y+mh1uE5nu6bJlcMfVHu4oAazAhkvV5/KuGux/DU4ynlsVnj9h4w3nfj62LkFXQtr
         dGNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429940; x=1798034740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=VWsofFo8eqlbVHu9qg0S42KxpJAEKWxLGLrJU3GD2kDz4xNxxoT2kBWekrWzUmly6L
         YOetJ2IG7GJQ9QGurZHFjrsICM0YUg1fh1EBONQNxsCDJhA9Hvq1xd9lkr+YrTleIm2O
         kYLLv0IqgTk8dpwa3ExPZ8geCv+VoBwDqd05gslFjYRA9E/Up515e+RPbdDpykazXlU5
         SR6INLwjYIseWPORPbqXJcilupayb6JHwSAoQXZsuN5D9zNyjw9IVjQ+0Tj+YCjDXoa+
         KyCBgyPdIb7hD9OqSl1rYRnniaFbvl2sq3vMcga3NVX6RSFU7ryVQWAu77rE9iVtVMU/
         8qFw==
X-Forwarded-Encrypted: i=1; AL+hErG+RahwPQfMXHZLaYcrYh02c3/qYS7TsL5ZOzgB9sVcLNJIs6dyzTY8NJyjY/nnznAJ8TxoAQyMH5THLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Yv1JpudWhjEaPqxK/QkiGEqZ8Pw5hkbtHM8OIikWUtALbmEQ
	HKNweLWxQ2XmMSlwhZ7YFhRpSL7LUNgdADdNfPe0NcA8aj9rkXMF0+r6
X-Gm-Gg: AZFdTZd4agryXTaE/RGvN1wYNICKIu5LiGjAE8N0KRyALNUpzNhAXkBF0uI1kN02Blt
	71ZmVUwwcEHxIN3o7zOw1eKBCWz52LrYAGVEW4q4MoJHmkgP4+MuG0Kp/WxHWvqrLxIwNc1DCEj
	BokCICZP8uOWzfI5Jg28n+x4wi98tWZG6CjhHS3La6cplC72kq4pkT7D+EChdMYGEvuLhRqi7a2
	d2bbUbBtGLkxIur4TWXu+RHBz3OCF2oeoawB92ou8bRy57V7+mpeqGGIhgo5hvDiLkbuuW3GpmL
	yuk5WbfZ7+JJlueuKJOUQuLbhYEUh7012gU6Jlvsh5a+d7MjIv+ZvGTqQKGsQj94jqtrQF0AZOQ
	lBayrAcimYmNkwGOrHcCkcAQgpOjXYCQ3beeP8Kst883VZfWdhEHrzCL8ngFURIBofI+NrF4vkN
	PQGBxVqMyesqOKXzOxyWlCNydAQBrC1BJijrVcvbZ5MhaPMkIr1o84vydj5tHqhw4ZOyM1UuXp/
	ApGupFD3lx9s5totc8lj6rlZQy6ZohGHufHch3dtRw4mLRAWDf2WzNE8l7ZJBMXINuW+Idg3HSJ
	iKQyZHUU/d3AtT7TARZVt66nX8PwPPvzOQiLhylNONi+wCl13XfvqvqZEiDTvUISTWs=
X-Received: by 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr1268613eaf.85.1797429939211;
        Wed, 16 Dec 2026 06:05:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:38 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 10/22] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Wed, 16 Dec 2026 08:04:57 -0600
Message-ID: <20261216140510.908450-11-mrwillporter@gmail.com>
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

In preparation of id14 support, allow arbitrary values for true and false
of boolean switches. This also rids us of the tedious invert flag.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 43 ++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 57d856d252716..4b20db9a82e24 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -43,13 +43,12 @@ static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
-	bool invert;
 	union {
 		int integer;
-	} min;
+	} min;		/* for booleans holds physical int value for false */
 	union {
 		int integer;
-	} max;
+	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -65,7 +64,6 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = false,
 		.len = 4,
 		.min.integer = 0,
 		.max.integer = 1,
@@ -74,19 +72,17 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_MUTE] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3A,
 		.sel = 0x02,
 	},
 	[SND_AUDIENT_TYPE_MUTE_OUT] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3B,
 		.sel = 0x01,
 	},
@@ -359,16 +355,12 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
-		ctl_val->value.integer.value[i] = buf ? 1 : 0;
-
-		if (ctype->invert)
-			ctl_val->value.integer.value[i] ^= 0x1;
+		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
+						  ? false : true;
 	}
 
 	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = ctype->invert
-							? ctype->max.integer
-							: ctype->min.integer;
+		ctl_val->value.integer.value[i] = 0;
 
 	return 0;
 }
@@ -392,12 +384,10 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 		return pm.err;
 
 	for (i = 0; i < hwchan; i++) {
-		u32 buf = ctl_val->value.integer.value[i] ? 1 : 0;
+		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
+							  : ctype->min.integer;
 		int ret;
 
-		if (ctype->invert)
-			buf ^= 0x1;
-
 		ret = snd_audient_raw_set_one(mixer, ctype, base + i, buf);
 		if (ret < 0)
 			return ret;
@@ -485,8 +475,15 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 
 	uinfo->type = ctype->type;
 	uinfo->count = snd_audient_kctl_channels(kctl);
-	uinfo->value.integer.min = ctype->min.integer;
-	uinfo->value.integer.max = ctype->max.integer;
+
+	if (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN) {
+		uinfo->value.integer.min = 0;
+		uinfo->value.integer.max = 1;
+	} else {
+		uinfo->value.integer.min = ctype->min.integer;
+		uinfo->value.integer.max = ctype->max.integer;
+	}
+
 	return 0;
 }
 
-- 
2.47.3

