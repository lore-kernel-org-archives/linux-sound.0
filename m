Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498829;
	b=UlE4MsIFgPl+Fld+gsqXJVXqllXoqXndnW6u56pTDkbNeYr57gjaVnOgOmg3D/m5MVNx
	 ABTQ9aPn+5sAnBqC5JCjaoq2AzhYX+BT7kisBNik6OBK59EOmePqHbnG6JMO69BcYTs1l
	 OmGi8mNGf3mnve46JtFjzgBx6orSS725k6gQWnfAiouAUeAiHjHlswYTp+vF4szcFMLeL
	 gRqveG+YQsTjldE3M/tNQ6vuxT4kfbZcHxh6pufLgte/y+F+dZaSYg2sLjKJ6LeMEPbYu
	 TLlvCrJ03+7/A0evSVkCN1ro7j5RpNetxvzQmOa4kHc5CxgQuDbW3OBE8TWA66tRQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
	b=MbbJhrMd/eSE0q/aqwpmC2wHhcOZzAPeoxwimyboEbQM/WhTUAKBPBEHhjEGurVNC+sQ
	 AfBn0SuZcaogO+V9Z6FuIDs5M8+zqHcJ1uT5xF6boOL/S3qrSfdcKVlzFCiR/gToaLmCj
	 p+5Y8yMZjolSQzuB2xR1GzHh2tCHh1AbQ1PWWoEYEHLLB2B8asyzkqIuTPlLHL+phwWBs
	 EsR65vIoIqv+wS4q1CBbFE3ViAuPBAG9gjJkLgAQioqnpkv3P0MIDtU/UxcFNzrMXhXDm
	 m5iVzXdBWvbcwcJM/acS1WGRp/5VRd2unOGOL2zbiJHILqNCKa1orU3a/77mX9fiR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP18xGXo;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396AA606A68A
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396AA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP18xGXo
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso3898833e87.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498827; x=1799103627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
        b=fP18xGXowAAMxxtrtS0uH300V5OTpqKMF8QlL4MYeemoMn68IcsKBENypwcWN9xyg+
         9Qa7qbCWHoN7jGdeuSeoY0ntJFhDiO3rShTBXz42Df9QG74kFMtlHL+sDPHfwskA8Zo4
         deO86LEHiTlmHZY0ZBhdjjrrbpUufr3h31D8FboYCRRrqXn350Jd0MUhkp5rRT+QIT3h
         censYDtIIuQNJwgbPjok1iLE3HbJRHxMXcuKZcp9gwRI6wheJKBrDUbFA3kRTWKnvHuI
         xzFWO8SgzgWP2o1PAxII8HxtbzNLYT9e9BoBrR3Ixt9EJhTOvwdDloOhjv+1nDO2+y5T
         sJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498827; x=1799103627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
        b=W0FGCivI/ByQb/t4C1rGue+8JHNRDfSf4G1lAXkB8uu/hTJ1EJsHpepcvaQNmCIcIO
         8QTMrZKTL8CP13yuGN87wR+E7q019O8pwHuGMfZmdEpUnPVMYo8Ihxapr/3Ib/VZC2bx
         ytBuvL4Mp4rlbq6F3rOvtXNddODLkhSHN+xaqeRy0puPlk8vl3f6z2rTdApso88tsAaa
         XzSCGa98I3Z374YvQz11/nBgawU1CL4eepUpWs1ahyheQRCyXBsJOWhQi/DYT24pVFDw
         MenkD5IiSKfjfReifHRj8JO7pKU5UFDlUV1dzCYewvSoEYXRA6cKkAg9KmayoDQv9TEO
         uvpQ==
X-Forwarded-Encrypted: i=1; AL+hErGLCFlyjPtj28zPdZNvUYEWF68xS9RVntnm2pgisweUSYsZiWMb9lJffsRkUS5HaVwJ+JZ4ZIeNlHE4iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBRjD3/Qxua1BZZWPfXZgn2lkGYPHx1HwPJxzq6VizqoOHkHCg
	0ZHRqr+8CrDqOaBUnW4Hw9H73XoDPZGjlcKVtqTf6tDqBeDiiUh7sq9K
X-Gm-Gg: AZFdTZeTph5y1647PekLbV8R36o93G4iHuSGrLg6hAf4bjsqiropXFclJJiE2t7qbI6
	V+AWpSDjnXtiVSRjCUzpKGJb0tLcYR+/mEupUug3ocgJrw0w3LgNOc3fgw55aUKC5yHNQFUSZUZ
	lr4Ipk4BvgC+rzAiAKFr/R5yWqvGJzIst5jmuZvf9M/TdcdwJ8gpBovYI0EjOZ448+LVb45WrLW
	TyUje3B8XvklhVo54GpGhRRQj3amx4dZzBvqNnws1ktVKPslNYtTY/hqH8pkaNZj4ry2t+UFpDR
	YSV5CuoIkjJD2k/WfcbFX2slR55Gf2Yng89vaoYO4onDLoKzy9+mhPi2AC3Ac6UA32y/TaqVDuU
	BEHOKGlAN34IlVUrY52oVJvKEj+fi8YAQvjWg5lGNTeoCHWRmlTliGSiazkCYf0EGJo7+tDQHsW
	vMMaw5vdjqGHKwBLeSSVHs41/KINx0hJrs3t9l43/iiliGa+8jkTszTX6HESEr+Jl7kmwHUxAET
	0LAbEkw7PduPd7zmtnMpi6lTYJWOFWe4L8xGtNe+R74wzWG4k7mOLOlkOHf726Vm18sxwptJE2f
	WyAZ7dJj97CAIG1Jqri+wun30CqwTikTwmC2KevHGh6O8gaSifqqKaL26tjKYzbquo49+Xm7nOO
	hp/eNBUSaVjimy8PA7CSdxx50VZIHnAbrzux2E/Jjxu6EwC2jOoZkX8nNUHInag3c8WJ2AdJe
X-Received: by 2002:a05:6512:1292:b0:5c4:fd2c:2388 with SMTP id 2adb3069b0e04-5c59ec376f4mr4049435e87.27.1798498827059;
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:26 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: hda/realtek: Wait for headset mic detection at probe
Date: Tue, 29 Dec 2026 00:59:27 +0200
Message-ID: <20261228225928.17700-2-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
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

On Acer Nitro ANV15-41 (ALC245, 1025:1758), a headset that is already
plugged in at boot is reported without its microphone: "Headset Mic Jack"
stays off until the codec goes through a runtime suspend/resume cycle or
the headset is replugged.

alc2xx_fixup_headset_mic() restarts the HP jack detection at
HDA_FIXUP_ACT_INIT. After that, pin 0x19 reads as unplugged for about
700ms, and the codec notifies the end of the detection with an
unsolicited event. At probe, the jack state is read right after the
restart, and unsolicited events are ignored until the codec is
registered, so the event is lost when it comes before the registration.

When something is plugged into the headphone jack at probe, wait for the
microphone to be detected, for up to about one second. The headphones
without a microphone always take the full timeout, but only at probe,
which runs asynchronously.

Tested on Acer Nitro ANV15-41 with 7.3.11 plus this change and the
following one: the microphone is detected right after booting with the
headset plugged in.

An AI coding assistant (Claude) was used to analyze the problem, to write
the code and to draft this changelog.

Fixes: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..c1ea5093462a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4035,6 +4035,29 @@ static void alc287_fixup_bind_dacs(struct hda_codec *codec,
 	}
 }
 
+/*
+ * The headset mic pin reads as unplugged for a while (ca. 700ms on ALC245)
+ * after HP JD restart.  The unsol event notifying the end of the detection is
+ * dropped when it comes before the codec registration, so wait for the result
+ * at probe.  Later on, the unsol event takes care of it.
+ */
+static void alc_wait_headset_mic_detect(struct hda_codec *codec, hda_nid_t nid)
+{
+	hda_nid_t hp_pin = alc_get_hp_pin(codec->spec);
+	int i;
+
+	if (codec->core.registered || !hp_pin ||
+	    !snd_hda_jack_detect(codec, hp_pin))
+		return;
+
+	for (i = 0; i < 50; i++) {
+		if (snd_hda_codec_read(codec, nid, 0, AC_VERB_GET_PIN_SENSE, 0) &
+		    AC_PINSENSE_PRESENCE)
+			return;
+		msleep(20);
+	}
+}
+
 /* Fix none verb table of Headset Mic pin */
 static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
@@ -4054,6 +4077,7 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	case HDA_FIXUP_ACT_INIT:
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
 		alc_combo_jack_hp_jd_restart(codec);
+		alc_wait_headset_mic_detect(codec, 0x19);
 		break;
 	}
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

