Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575615;
	b=uWPEpIs8kiEiMSTcLz5JO371d6vtiWzQfVv0f7hgNWV9QPOInzzITxXsdcG38EZWDFWq
	 m6U28ioTe7Kd2GzlEQXRG8jEj28zDNeN7jx7+M88X0LYx/M7iSWSXdLse053zs2RHIkE9
	 UX6K79c9gIBOhma05UPapymcIcnF8HjEwIqCW61X5V4012gzl7/FILHFslVuiVSuZX+m+
	 So/jGDWXofvEN3J1+rX+sHv9kBnlftulAvQR5HZlgPBAVsmzfQaHDtquT1YPlj8vJfHaK
	 7uaLeFO2wFOtDZ7n08cynH//2aXpRY+PIHPfBtGcV8IHi6gRMDtNkqchYqrMJeqQ+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
	b=ICAftHgfBvsXH/vV30w27JQZCcCiBg5QgOnaCLs/Vzj9GgI6RCr5uPvCoVdvUonPyrB0
	 Am2XpI0i258OS+Z+myjDLaAA6AoXcbwCYxM+Fp/9qY1WzOcU95EBsh/Hkee6g/kL6svx0
	 /mL78PvD1xAiUMaMz1rWAf8FMqojdxOhLfKk4fDYVSar3hSFdqUVeq5pcXW8mtn7N4fzq
	 NVS5BHuHjrdCE+TS8/ykzEmQBM5FkTem294NBeGwRdQ+CF1Q0+0C/Hx5MHa2a7yUbuDX8
	 AYlhDucCAUphxX+s0uHQjXrYK6DJ6iY/vRFbL248TlZuhwUvAQs6oHIAH3OZSokoxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KSe/rb6A";
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768AD606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768AD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSe/rb6A
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-703be215729so1050927eaf.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575614; x=1797180414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=KSe/rb6AxLv8gadRvndNIX8Gyw22K3w4XG+J1EYObOUuFrtvWO7AIyEzJKAfM+HIfW
         HpOIt2b8qzWX/QndqbrL8GF1QM9vpdMG9LS09n/vCiuvsD1TfFZHBLzyxLXj31Xv6Q9j
         l8+YD2ga3t7dKPeCkYPZlS2a6AjrG2Iz0w7oqOiMCLr2wkvVl1Ki3zb1G/6i8Q2CbJ44
         n5gL21Mfk7+NmCA5UTs4+M3/NTorAByJd2cUvl1NhSR3Lqt0BP3FgvLrxtwNcnzS/sZS
         JrvCITASx3WydLCu5/o/bih63PjIvtM4aUW2eiG5hwsMVt5AnzUpJr6+2rQagC08WKnW
         kbPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575614; x=1797180414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=1ZzrWy9vGmVqsYSdWaZV1r1evTgHZvvq9dhLGK8Mebhsn/a9lSAWKS5qM82QoHYwdj
         v2QENO0QZVSq9UJfppcf9aRgpSRztXTE/EiPYaxeHSBxVKkgncWtjZGvcJJUXjtzaeWV
         XTqeK/eFk1coTtUCzNm35eyqRCRA0vlmQZs5Y9QHVTGoD1QJi6eJno/+S5Hanu6Rxbkj
         4Jr26TgGILhDmNO2WwzvHJmfs0WoLZkdW94iPttzKmSab33wGtuzlBfhSXg9WX8Qjepu
         sT3zNQbrca6gkTlGDCaVN9vEYqgYiVLQZtb0jAAQhvndyodatRhQeh4xTqXVigjGggnW
         mBeg==
X-Forwarded-Encrypted: i=1; AL+hErHdIB/nhAzBpHevLsaMiwBIBV10HWsWZqGSuBUjYkHf8uHZmF70uljDvrHuJvwhiFiYLrshHijiMI6aSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+20+CXFQ+UQUZJlKF2kDM9amd43LSV2+fWjopELwYHKk8oOlKa
	nijdeSPctqdBDYvj5a+kaZlKJhWyw9zYSQE9Paog4FaWCHCKiqp5Hu3t
X-Gm-Gg: AZFdTZdXNSxVOoRN4FGcb68Sb7GQws3/Mf4IA3Nb3YGhaTjkn79Pkyul1B4stPrqw+L
	2ZdzDjL9ypgThFL7NjrWe5g/oC0VF3oD41mpgzAfXU20CCuIiqDu/cKU8naWB2VPCL3IxX0zcsw
	G9WRn8rnSoaEYxuJCm12x72j/tJmGBL3rS3eIzecwd1URnMQUv8kW/fadJmgOt6i/Eyl9yJ0lay
	LxiEGLBsInxvWP/p1bWyln66P79N1zf10JaYWqWKp5OqqrP03rTgtnZ9FQUZyrtemMs2fjpocgB
	M8mtc3XUNFNrLW075zyd0fz8cT5lTZ3/7ESoeo8pFoNczrMysqHcqNp0mQTSW/XQGRJmP3x3eYt
	hkbGji9PiDgKGjWt4EktIUQkQWfqG1s0wm8ZomTIvHKHMRnTG7SAMf/5yrR0HRGzbQ+IDlUHjd5
	wXIBe6HBRtODQUOQtEr1dOoG/idf2C28Cnp4F2Kw0LZ3eHixBjDEKfu6EiU4mbpcF+9tdFjqRVu
	sBoW9J06zXFiEzs7ApHOMus8yRCQ6CTG826w0oLnOwkfPafQ0fvxwjocVkFPvxUAnvSrrLw8h8y
	CB4r/UnIf8HbkUfyfLhodkPLWWQtDne4CC3bp4YsIenAd+aTUEzmtuNf3hj8EFyQWs4=
X-Received: by 2002:a05:6820:c00a:b0:71b:c1a8:c6e4 with SMTP id 006d021491bc7-71bf2038a9fmr5617684eaf.17.1796575614462;
        Sun, 06 Dec 2026 08:46:54 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:53 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 12/21] ALSA: mixer_audient: Add control initialization at probe
Date: Sun,  6 Dec 2026 10:45:56 -0600
Message-ID: <20261206164605.3509988-13-mrwillporter@gmail.com>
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

Add the possibility to initialize certain control types to known values at
probe time. This is particularly useful for controls which initially read
wrong values and for controls which cannot be read at all.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 433bb5479d8ef..70ec3274a5e4c 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -38,6 +38,7 @@ enum snd_audient_type {
 static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
+#define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -49,6 +50,7 @@ static const struct snd_audient_ctrl_type {
 	union {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
+	u32 init;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -533,6 +535,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
+		int i;
+
+		for (i = 0; i < ctrl->hwchannels; i++) {
+			int ret = snd_audient_raw_set_one(mixer, ctype,
+							  ctrl->val_offs + i,
+							  ctype->init);
+			if (ret < 0)
+				usb_audio_warn(mixer->chip,
+					       "%s: cannot set channel %d (%d)\n",
+					       ctrl->name, i, ret);
+		}
+	}
+
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
-- 
2.47.3

