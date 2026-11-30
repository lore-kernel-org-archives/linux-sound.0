Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057116;
	b=wV1phH/WQw5llXgTxB5aIv3gMht1k87HnyC/EJJj/amkGM0U2IcKOHquugYYBzegTKpz
	 E/l72YT8Rs5MTr9HhzkyNCkFb2/xHmaSyrEFqZDBYV7m0tN6cT8I7D9vARB5kUUUTDq7o
	 A/RbwfAJA/vOdO8Z/gnLAp9M3z7XuSYd9uRGP91b/JosmutSK6J752K+ogsJkYu3Y3diw
	 AU1CU5WIIzURcQSBrz5CSnlpWObQxT9rNRj+x83gLTdeoBAy+R0LCBEKDFSJdKFsk7NPm
	 xReEiSBtpTlgwY0OwiHN1WrUwSL6JWYQ2B0bxNB1yzwhOdxdiyEroMcR9/VGCSqd6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
	b=OdOAVTOkUbLg287AfAcq7Uq4fU3Lk9x1yA/+kqY4JBkEvmKX3rJUktR0iinWO7kLcM3f
	 ZjBMv9PPLnDJVAKAMgDyGE3wutyyfEmtw90I7RoFawN9cIiXNnW/McjtghMzzgsj5HnvQ
	 vIDJiISCmknrGUdSXaq89rYUlzf+RyRX9JX4jBAwViMWSfJz1k3Ouathi5fotBPbuv8sD
	 Yw9gVhMBbH4cpaRlDKcYbcqBOpaS+KmkpXlyGxKzhpf1BChJDzN6WovqxhdaEexPG8zMS
	 D9hBKIzq6OzxbqdNXrr5JmGkl2HPOS+9cNL4hQnhZFHKyfAGiPbrUBgN/5p78hHfDtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkPR0IC;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2625606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2625606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkPR0IC
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-483d290f398so5581333fac.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057115; x=1796661915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=yWkPR0ICIkzoSaf+GzM9UW8CKf+z0aGCsf3KihK/PMua5sy29MqUpNAqlhwuZIe3lO
         n7Gv/FqnHqeNOnKGPffoZufANiA96/3vr9WrfNs0S5LBH/s9m9uT0WlADmKHJwIfyR9J
         L/39U6V3LhC0sVcw4XobuZbhXPYnqUo38nu9mIGs0Up9CFupZvODi3p7zneEpFxVlpmS
         ekfBAgD2STqUF+3GTCh8EGEqzAH2eJG2cRPl1KjUjiKn1MV+C/PktEP5BrAeupAfTpC+
         aNKXTaol0TFlh/nvRQKyM6Q1nr5WNM1a8dL2LMfjcDOHehwdBNYFna/xF7w02GA6vR2F
         p8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057115; x=1796661915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=z6FgayycWiXPCB+CFfCBw0ZwzQ7FoXzoCm20iyLrxvGg3KHJcFB1KtSYu86QjowXdO
         6rHtR/rFTR10b0UNZiViPdLqzXKSkmTolwkDf8/hWNfDwU2PCL/KPOe97XYT3MGeL1Ne
         5xKrTNZlzGzNEJ/O8HYg2b1/s95qyOXKL/C+UhqpTs5+xSVRm1y5+Ot7sKVoYU7LaQvP
         kQJxyf2WPNr29ZGKA8ktqwC9SJtser+n2y8aNHkJ+vXK1aZpkxk3gTFQDFTlTdaE3lMb
         eDWbKOiwVEqBWCIgm2leYOnt2jVIFF5+mh8QG07aPT45Xom95mDq0y+n+omZPyN6ZaZv
         UdMw==
X-Forwarded-Encrypted: i=1; AL+hErGmGnw3+E+kBQ2fDiJinD1FSRkJgKd+Fom7D0KDm7j9+mBknY0lRexvmWYlxTVTiwo6BvVUxrc2t1gy6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TndnIdkiO77CTtB0D6Esfl1JqCflOjfN8wj2IBG5Ali0zaTjv
	+75X0NHVUIBLgjIYPaY15Szm5AFCZkNlrSc3Da6od7LwCB1XjvQMlD37
X-Gm-Gg: AZFdTZdPIis0QGEGggdRhYtUnsVz86+UVJmAu2UmEA4Mh2aWlIsFgYbs1oUlgcZYo43
	4YR3EsUClSM/aSMMKooQEwKo4kEhh768SnEgbjsMrnfoGmPSwNMc/3S5PTMHEDZDH1RzDR4H0l0
	RutJqtrvJDC2EeIkcU3l9BSuvDgb+i8UiQ2lHsv8A5t4cKZbyLm8a5afLypSFyGgi+YaL+qaDKI
	C16LOBbhXbkeXuqXWlEliLVEah8LnaLLIFfss4ujvxhlWhGf1Y1Tb4CE8TxG/qygwiBbfwZ0WRv
	l1zjNQcHD1aH0kf4YP9e07q4ErT16f6dMaRqxoy/myqi1qX0bl+kZ0479Yoc/gjft2vzjOeYUJZ
	dGHjjRHr9OJ7TXB1KYcKkktu993blTv4EpEXMLfzljWwOj5Re0jF43xVAKp1BW9Z1rR8F+0rB18
	gOUtrfL63TVZNwipblyyAz3dS6ydY5/ss7apZGqN3OCDQr9pNX+7sq/Y+ZB2LhSt850b+IfG1A1
	PiyB4VwDjKI/6kLJXKr32A9uKwV/Wc4/ox1
X-Received: by 2002:a05:6870:8244:b0:4ad:6502:7643 with SMTP id 586e51a60fabf-4bc82991307mr35410869fac.14.1796057114886;
        Mon, 30 Nov 2026 08:45:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:14 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 10/21] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Mon, 30 Nov 2026 10:44:17 -0600
Message-ID: <20261130164428.2930348-11-mrwillporter@gmail.com>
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

