Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575610;
	b=dygwTf+Wwbcv7WZcYHvNKvFVEtNutocUVKr5mKQrsbtv9707Gsw1gRGntRdYRoWkhPbs
	 4fr3tjx1XHC4un9DEk/qptJ4J/gqdl8NNp952w2rAQQZccbhUnkJhZx0Yu9jV4yvuGZ+i
	 2UCB83oloa3t4gkxKz1Z0ZuSCS4oY1T91KwogXOs7HpoulJc78mdHlJqdgUQfQT/Q0+Gl
	 rYLB97nUazXPA2Vx2jJVUWb/rnZS/NVbgH0EdRyc3SVoIxeU8b3O+k5IG5I8Jz9o1cxWR
	 V031gsrpvqLEYB+yBz3uUwPo8KmK4oKPE4FyVBMI5qVlrbxky7i1sKLEd/wVEmh3bQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
	b=o6gixdkVO1q0/u935NPt+C6FsGM/bvYJAs92vgQydO0H7aBfS6/JxFj5/MWNl2soW2kh
	 FK/2lNB7GdJei5CTU20hb+osMnKt8/IkE2SFJ7pfDEd54kPQWz5JgYeD+DsAwoYyKuzk4
	 XjCrlviQgXrThdRVGo8EMVUEzE2ufb5vNHhJ8c8iEuVVsBjIRxrcCtCc5BpPaXZttNh03
	 waNqAR9YjedyUyrHFlma3qmNxf8fE+xo+HgsS1uZgRE/RvwOAmLEjx+pKuynAyAePYY/L
	 mP9CaFYxyoCpAadY62YVCqmgnFjXp+RUHn4LoAhO8lgfKKiEewOmB+hx6P64064Pjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5D8rwn;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4C7606A680
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4C7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5D8rwn
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70059e4dab6so1353323eaf.3
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575608; x=1797180408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=xg5D8rwnKko87GFB0pELiTyzOHGLBJzwQFnRGaPtaLZyhPpUvPYUqHPCz2xaiDjkth
         Cos9N9knD06x7ji6A2/lwNWDRC1GoYvmrduW2jTz4tqQYUbTfiMOHnY6+9+6c6fOS0YU
         wBflG5eM9MuM3reZzzz3G8LYDomd5k0aVKjtUhVKYMdWO42vKyg2n5GpvECn2Jx4QNRN
         PeaWw+Ex5jF0SWiGsq/SwhLSxbZrCwjHQa7Pe9mRV0nutX6V/ZVm9Zl+TDDkHK2B9uj/
         61oaIggijbuvzD7sIfgGN4MmddU4dwcqF6NhgyJZ3wHJLw7BDxL5qytJwIg2EE/mg2jQ
         EhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575608; x=1797180408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=TtdppYDHgVC4MRoO6R6M3pcGXJLIqaMuH/aLglcQXpt7f1CPoEjOso4zouYbAtX0R/
         NMqWL6Ks/SzCZGzJekkUvAET0ZriwTbZR37nJfvcJf5EaU+haA7du7+w579dUmXR42Ov
         bh5/kbzP33159VdcG2N/NRcrVdchyWkWDP7Gri4u67uNUb0tjm1Q2af3JAENkt1oaHDt
         NwoErRQySJ+RlhMWnzw4GXtNofTOq/c06vAau+ld7drfwe9M48vWD/0gr8VbDGJrFFN+
         bRj8549SXOKSK6l/D2O6KMAGuiKQRcVNNG1uwvqPzc4dw7qcssfke/JJjPfOY1ZfNDLk
         5/hw==
X-Forwarded-Encrypted: i=1; AL+hErGO0hW9U4oiHOh5QcY3tyt1FuYkurcNUdWIXy9Is4ip0KKDwvfD2zYCDcfTOlFvxCE4i8sMxa1kyI7o8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VWZ74h14hoaRq8+t1TgYCHHMYtIpAxbqUP1FOtlokeHK+fcl1
	sP3puonMH4cEmKeotccdGrjILnzM/le2Zk71A60Q2/KXMD3wu3P0QFs+
X-Gm-Gg: AZFdTZf04MvBOxadIctGex01MQnTh6ZtbGrO0MVktfcKnSnUAFxDCLLmtkdnMj6fcrh
	uoh1kRKK89fvtY8h8eGfHJHB7Oi/ap7sDR8Zga/KMWCf549UWxuUB45Q3eKAmwIuD6I0lVNOSow
	CcA5ySKf1pZ+DLuKG/mReVEuAk3nyHnr5cbxYue6QKyDWLKddnANL6CcHF7hd49tC8fwIPnxfVX
	OYDttg8AwaQwstxx5lXT0UIItELlk/Cz+6Uta5dGTZ7X9L5ZhCaPC7e5aGjouQwMRZ/m9mLaF40
	lpDUyV3RedFNqkep4ULjZUOC7naKyjaVAcstpBp8No1wzu5VVlvlBFK7t1m9eWKV6IEysC6MPmQ
	WjlBbzqRAk5UV6sqM8Oh/FeMVwJ/fu9di5dgWVGFRCRHJmNbb6Ed1ydQXSuCO33TfR3RjwgJKFC
	LM5iLPRXkq51sMf3gCH6Ged0Uczq1PuPjJF+X7tBHkNLqqWKA0YCkzjDpl850a7PTiwTgEQen3R
	F0aEqBEe6AJBE5TXPMjtI9ul9uPoWqLZ4BeYvUPYWkYagZzBAefG7vZKNIOZQuCMfqZ7P8kDSUb
	9IDd2ToeftfkaeJMAztEKQRQqKVNp/OS2vytGyQwxH6CJQ==
X-Received: by 2002:a05:6820:c608:10b0:6b1:a812:987b with SMTP id 006d021491bc7-71bf203dca8mr4736700eaf.14.1796575608702;
        Sun, 06 Dec 2026 08:46:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:47 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 10/21] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Sun,  6 Dec 2026 10:45:54 -0600
Message-ID: <20261206164605.3509988-11-mrwillporter@gmail.com>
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

In preparation of id14 support, allow arbitrary values for true and false
of boolean switches. This also rids us of the tedious invert flag.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

