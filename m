Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506738;
	b=nysQ/9uEWw1phVw8cbXs8fn7gY9DDcORd6NFn8Ojr7x1bM2qAzVFXuNX2npHwXwLpNFf
	 LWNQeVewob+IFEYXmOLgpo3tSdvBLJ0tSmrcIS8uBkImK7vCbeKjLt32Tvt8wl4yU+i/B
	 i7DeyPQX4b/alw/E/bv5Qvfu9TpONYpkixMSbhOv7PCjq5B1VqlVqVRYr3LufqOhtKj91
	 dN0TqY7tfwLREewXFqh3pmiVQ7Kcl2iYzewKuSOAbj+EXpd+Bg7gm3nW/uP9y5Kn6Cii9
	 D+E6ZYU4MVvPjGHcmVZIA2qZdmtnqxR8gWPZNSbHTQbPRI3yWim46BmUv05EpVcUz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/6vMOWhHN5fo64DKZnZ7p+9i9vmpKONZhDx0v/k9FmY=;
	b=gA6cO9VrZiwITEztknJR3x2SHPeafLsSBIf+SYdimpng9ohASJn36Wc3D+zVvlC6OlXX
	 Qs22wXNdWZjoAgo6dg0hPoVkbJo+7kPybUJmJ+lGDiffMEyaaNdltKmetK1r1gadWGYo8
	 Nqh9IKX+HQAazlAYHLSCqdkCdA28OPFr8Mru8XNhYW1KxL6ayDWAtpLafVUx110TbrYOk
	 0fos9NxXSshsT2FB4PH5HVwHIZ6QsNtw3ADrpH4+ApTHI07NaKDp+5OVhg77Cl86+mdb7
	 urO2Qjgmnb0F/pMDJYKPOOln0BFVG3KQay4OvtlbCnOx1sPflbEd0oc0fogsy37y8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVkn8R10;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13078606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 21:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13078606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVkn8R10
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so84933b3a.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 13:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506737; x=1797111537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6vMOWhHN5fo64DKZnZ7p+9i9vmpKONZhDx0v/k9FmY=;
        b=PVkn8R109HJ/RMwprN8KRAvf4Eme13LoSy5/7IkiZXY7ETWZrTQzapWo0ovbQR9jdr
         puL/mcKIgoWO2qhfJKGx6ULYjP75+7FvV2W/mJXhLcFgDJbCexniQ1o4k1JHvhmocwtx
         S8+DV+4r+w38UDUTg7ACu2htqCpyVavwIrIbOhGzhGVBJeEmETH0U9YmDKQw/jztAQJy
         rQRY7rfdfcXhfadymlSvxlOnmqvwMA7Kt3dSjsquJgu5D4Ds3JsWQ+mXFNdCQCgDAayr
         g/R/wj6H9FLxr4s6YOCPbTrVP0dpcpy86gRXgajHLxnlE0y+cY+nH/HDtKkUjCyen6aZ
         B7Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506737; x=1797111537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6vMOWhHN5fo64DKZnZ7p+9i9vmpKONZhDx0v/k9FmY=;
        b=f7fkoSnokXz/DljkawQHytsAUAYLMbZ5q6uV6FHb1RrT8JPXdVeDkWk+LyK7Ww6hPg
         RDFwcKg3K1bfcNVidrbjXZO4OQWA+fkDoS96jsQWgKAkk2Mo5aADuCOM1EABOYIlBvSP
         HetpjbC0/oRznqs2JKspTfpBWwqnB9MxUU5MPQCJFPp2LW00wlXoIImZOyQXEby8CZSu
         S83c0qSwC02pMcVyjONSrlncQ8ked7WJx33phz+kkHURoQXrOPOOlZEszlG2TG08kUm7
         +C6umHx27936aMXJrZGl2xfgypkhaN87yxxwvEJOys2y9IODYVBq3Pc01NMvlrAtgRYY
         m12Q==
X-Gm-Message-State: AB4q+uHM9ZMSJYBRK4vphL38fmITjQdVtfWEoNCxo25HT3/N2I8ikZBE
	FIUgwogc5bMEN3kcgLLhy9DS1tyDgLeLMh0vPrqz5J6N/oMmqvz3v+mx
X-Gm-Gg: AZFdTZe39p7NNjeVgiZn78PlE9QwmwmsHk0CCIlgRixMA9ALBgwT1U7/fc2PO3HAwD3
	zhUg0F7yr0I3mF0igF+wHIYSb7ClrfmBtM51IK5zSXGV10QMKtnfMHqtMRZQR08qT9Fw/pRqQTJ
	e98ZxvHBWvIw6YJowElJw5q5FwsD6Q9v6DWVNNB0HyYJ3lSLp6CpbGzKF6psJwBSpH4142sVhhZ
	SMnPuox+KvKoWTvHIl0wGPmzYFjKZ7Idh8qOl5uaStRAmU5bHnLgGNiooKBSv2d2msL0zzndEob
	1uy38qfJnlccSCqcY5+oRNnYNj6tYr6rFGdBIZrUckIJ3399Y08G23UsC7SZPjCV6S6EpVV7wzK
	Jc1eKVrEInVixwheKNtIC0CEqYyvw/ERAgu5yw2kL5W32PWm2t0fNJliXlMbpBFAwqm7wuOvYJE
	RL2UKPVsI6/p9BNIv24xNkXTbpevOUPO1T/pLnC3b0St02mAiVp038XfRQF8+hf8Y50W+T6m0IH
	gLd/+iC9KeLeZ9awuEZUBQAIrEFwwhSNrALH9itf7oAYazPx6QjrEhdrEXQ4WZuynJeRmytXBlk
	JITDn+CGcFA3gO9R2Q1N39eDBnpA4hbqG1E+9EXiWnzxnSR8bms+GtDIwfuzg+T3yecABRiJ1tW
	ZaqzXcq8=
X-Received: by 2002:a17:90b:4a48:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b5e054eff2mr6022072a91.5.1796506737288;
        Sat, 05 Dec 2026 13:38:57 -0800 (PST)
Received: from moneychan ([182.234.157.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm2757375a91.0.2026.12.05.13.38.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:38:55 -0800 (PST)
From: Hsinyi Chien <suzu1dev@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Hsinyi Chien <suzu1dev@gmail.com>
Subject: [PATCH v2 1/2] ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
Date: Sun,  6 Dec 2026 05:38:39 +0800
Message-ID: <20261205213840.62481-2-suzu1dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205213840.62481-1-suzu1dev@gmail.com>
References: <20261205213840.62481-1-suzu1dev@gmail.com>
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

alc282_shutup(), alc283_shutup(), alc256_shutup() and
alc_default_shutup() do not clear the headphone pin control when
spec->no_shutup_pins is set. alc225_shutup() clears it
unconditionally, so on the codecs that use alc225_shutup() the flag
only skips the later alc_shutup_pins() call.

Skip the pin control write in alc225_shutup() too when the flag is
set. The 3k pull-low toggle, the headphone amp mute and the EAPD
change stay as they are.

This changes runtime suspend and shutdown on every machine that
already sets no_shutup_pins and has a codec that uses
alc225_shutup(), for example through alc_fixup_thinkpad_acpi(). The
headphone pin control is no longer cleared there. Only the ASUS
GU605CX was tested, with the fixup from the next patch.

This patch and its changelog were drafted with an LLM coding
assistant (Anthropic Claude).

Signed-off-by: Hsinyi Chien <suzu1dev@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d4646f025..1bf5c78ac 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -687,12 +687,14 @@ static void alc225_shutup(struct hda_codec *codec)
 
 		msleep(75);
 
-		if (hp1_pin_sense)
-			snd_hda_codec_write(codec, hp_pin, 0,
-				    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
-		if (hp2_pin_sense)
-			snd_hda_codec_write(codec, 0x16, 0,
-				    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+		if (!spec->no_shutup_pins) {
+			if (hp1_pin_sense)
+				snd_hda_codec_write(codec, hp_pin, 0,
+					    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+			if (hp2_pin_sense)
+				snd_hda_codec_write(codec, 0x16, 0,
+					    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+		}
 
 		msleep(75);
 		alc_update_coef_idx(codec, 0x4a, 3 << 10, 0);
-- 
2.56.1

