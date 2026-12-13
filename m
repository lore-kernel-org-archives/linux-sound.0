Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138260;
	b=C/TMYFk1wrf3xntUqwVwWgaDRUvhwUZAHPCHB9Ma5bFcVOtEJeZ/vR+BJuoTvNzO+I4X
	 3crKFAVKaHG3Z8rjeliLB+FYM5DGY3Kf1SVvkmOEbcMwfXQJdWyXMAyrbW61BHOsUFzYd
	 S5j6Fiz0uVwNGW3WfGDMPNIneuEv3XUqcutWBZ9QMCX2mfNgbnSl1anHruUs/4F6Z5fHN
	 WdukJOWpSrbpkZ+IZfvIo3avldopeuH1X9vHKjVPl2x70x/B4PHP8zsFe8owNoadv8ocv
	 E6IU4Bqt9qaWjGNfpAHeIALTW+1N09KUZxTTNm3vkqnyfY3iAcbSXj/xYO75AM6pN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
	b=wrgJnBUJGGaJvXWhbwhHYTCs1NR7aZz/kI1hfcJnPVZ6asTiFKSjZj7/J+nZxElZ+ICj
	 7s1lIZmYxH1hqDwtICk1suQz6p4LjNI7etrffECzqCKyxx/v8InBDC7OTXYNxVRDCEshV
	 QoSDQl/liqQI0d5hlrf9U8D78oVjgAFNayY6V0FuNRPcKafREkwVhTOrPRSLRlGUMd8d2
	 CfZ1EhRQt81bVCuvQ9zL7mrBKv5uruTEW6AOg/St9DoXEqcg9WxaGPVjlp/UGTg3FAohD
	 31ZgEqwoVgIn5ZkfmQqCStxOLaBBq2uSoJeEKcNYOpPK4c8Mh9Sf2ngSesaNjXO+lpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlsiYdJC;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F297606A32F
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F297606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlsiYdJC
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70b875f6f13so2738000eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138258; x=1797743058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=hlsiYdJCjzPd/joJjcxUA3Z7UOQsMMzDOUKasM7XzOPTEcYChh2od1eXOjbwZtKChu
         mKM0A9C+atVVzo5dFicb59BhntcmA0JXf8CeQqJnOJ5ZCZLIRQJ4pW0s8J2gNcR9ScAx
         qOwsOsr36fmD+KDRqr1CNqRcxDE+Xe4zYNGh+vFdjoBLimwVVEkSOGPqO2CpiMGmlYFu
         Mw5orkttsnx3YvmFvHwU4To2skOIMEbrpzQ7kNpQg0La8HPi75pV0mo0NS5JmL0TRV3g
         Lft7Ab9qqkACDyRWIBfI3lEsl2xgX+9GPuDMzLHQhbxkXwUP1KM9H2dUaRCdi0iwLCrR
         oCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138258; x=1797743058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=foRXuVL3dzzncnSakWXPMzHeo1IWwwSMpYu+4vM5abG5R1hzQW1JRwH/m0YR9thm0m
         PGmnGra1m1e+ygFIs8mRd5H0+C7bUovoK8HUUPWMhLf7JNSB827FaZmjC0RUH3uNYx5a
         VPsrOce2zc67PwCDDr7bZxfoE3191gR5petf127s8Bef4cN/hieiohmBCIMjmmxepZfe
         mo7sRSFu329Xn4ugGqOrKRSZvFG1J6Hyvcc2/tV1Svcho2XDKE23aVqYa/r3jw42G0lt
         gAqtLLl+/U4HxZXPDrGXVHa49Kqg3Eo4JbZ1xXJzsmpuVU/NvsMhNVwPzCfuo+S9fk18
         0lFg==
X-Forwarded-Encrypted: i=1; AL+hErELjQVi4AKnogbf0NVfqZoyUHA8qXTfOHZ03cLDSr9xCE5Lprwi/j87qu2+gbmdWOKSsVDnnUgMNy6vFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+aRgqOWneYkbho9AjMBMqRluXsr+o5khvNuFgEmcxSjSs1dK6D
	hhWMMRpYXzX3Aa4nZJrd/RDoY/eQWUcTF6WJDhlRKT32hZNrufYWDtA9
X-Gm-Gg: AZFdTZdwPrdavO6ehm1GiGa6P5qRoStjP0PLHv8U7xlP84K8sS5zLbKsvYSRlbdy4OF
	fCJTwUOJ9gqdm1znuxsdqgUyyvUarO7XdEDNlyq128Q3ZSUNEqD3tBG/F7iyLKbUIhRJEQNwL+K
	E3dVdtc6jX+JIowpnmZfFnWq0ew3jyZazOIgEiZGhuNTDezYOnR6xVTESA+riak9t40tLr3O845
	cyY0bwOG73bdNwshftgOqR0rmMvTP9v57ZC0mMPP2wnGZP7hkMsqLTEeQ5KHn14VAMEWNHW8qPE
	ea8PI19A6NNDGO4M6Dj/eMLVYD/GyqrznwFet4bOgefQ80Hv4EhRNTaf0frohFcVpj4i9bvXIgk
	GuKbBslT6uviCITjGYsr7XQRY/eq1VQsfDc670I2RCumdiLnSW9ZxXjo9VdiElcTxHwcai2mMKe
	Sd7B5xj0BaYqPd8EUOTiwqXFdBhUctO0D65a2sCBZDMOKKcbNOlriK4xfsbn6yy/+nuxLrYgusa
	0MBpSi2ILZDe07rdPpvuH914WaXKODspmOWj9E44XS8FRoZnv+JKAJgpsCV4p4Y+CZvEhn4jUan
	Ykz1AyE5eQjiQxCuStwpCSSZS9w27P/XWf/oTqYJExYiBA==
X-Received: by 2002:a05:6820:3084:b0:71b:89ce:bb4b with SMTP id 006d021491bc7-71c5fc76808mr2757666eaf.88.1797138258018;
        Sat, 12 Dec 2026 21:04:18 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:16 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 10/22] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Sat, 12 Dec 2026 23:03:22 -0600
Message-ID: <20261213050334.4145299-11-mrwillporter@gmail.com>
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

