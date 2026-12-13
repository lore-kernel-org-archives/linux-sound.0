Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138244;
	b=KpWGRAqcLJO9lpvEGxy+beuIvVfbRI+ewx4WHsPBxLaJny9J3ipTZZlS3GSxzwnZGf9r
	 ngWgHhtdI4jsTUtTJj59JGAd5avX4lzwLuhsus+V/NCBgwbJ6NuHrQ6PBmxmpiuc/ZzBM
	 S2awfUKaLMrb0FJyxuX31p/jonW9JL+wNSxZAzzR3kU6Of59brpgE3rUihWTYq9VryhfJ
	 Jm757Ilkuv3W7xafjVm8Pp+5rzLZigZ4edVxq++2Kkto6Rzp8B63Cc//p8NrPh3YaR8O6
	 V3hKRFbkI5DeMmSPUhR20wvlFxnoRvjRmKr4lEE7X3WCGHPxmz7gl+a2b89HS/3W6HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
	b=eyQFjce+5FXNMdypA0b+AmiEbH/c6LSIjjDTd6W34L/0YWGya2fGC8waQps8D+xWNUVM
	 iisYUxVKbmpixuhJ1Vauir/ISCVhL8FAtsN6SjnutMwCHbuvpi+ISmfZAPzbAitE4Drwo
	 WaKu4mP3RFmfMqeCQPxzNTpNApaEskIuAHVYW2K+H4IigMFQDSyYCkNuWK97BokP7JMTb
	 RZpHxhoQwLPnSVtoLM5kdWOAaG46qL18gYxg4TPxVcbVBzac3i4U6pUr8RKX5ZcZrW96j
	 zcnCYOOtIRd0Ki1e7+tLgSBo/WAYFiMyV25T+BvlVZronkarzAex+CNUOb20WzbI5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRgEkQMl;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29F6606A33A
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29F6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRgEkQMl
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8643e92736eso1318666a34.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138243; x=1797743043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=eRgEkQMlohnwWOuj+0WR82x4yk/1k18jmNNPwgkuhj6dP+xL4OFHZhVNvvlP7fpz1P
         FzRIaKc+l3zllzFgxA0gFulmdxmJw+y9PH+GeIVA1jJIvox8jTheIIV1wwICAm6+cmz5
         I1UYN+4DMB/U4y1iWA5/JD9U6aOt2enZGtiyD2EXehCpsE8A8Q7x63AwcM9u3YYoZEgL
         mqj4wswO3dth7abhHOEJGbse0iPDtqqAdQrR/k4oLGsIJRb15wTCWK4i1qwi7M2e0bCf
         T4vRqQld2bq34FSjqsPodC6mNtSMQ2WfLtSZEZG/m4M5xQ3Ytgbt4TC/JDy2vo3u9WoM
         FKCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138243; x=1797743043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=xIhe4N1Z31O6JUkVOTUKkQO4U2Wcss91oMUHhq+7ABebNXfJBC3BNR2JcWizRzBGVj
         fyqzGIsOUbewCSueie9xiknWQmF38LYNisJ90/Vh1y9qeb9/Lnbw+Esj1fwyltMeyIUJ
         F7mrcQFWTOEc+7q65D2gxWtzZ6Vw7Ea6hKwdwAhq7JlD5KUjhYWWwEaOFZmTS8CRvURQ
         eM63S1NIVdLlBmfl+4VZHXpBbADAK9j8SEk04oQHunfbk1vAYb/zNgXkV2VQzYp4rDxV
         mIOijwHpwKRpC9r3xkFPdTE2YT+qPUSX0RLWIETPBJGJ1mKRr9lrwaFLLLYc5R2sAPuT
         dtbw==
X-Forwarded-Encrypted: i=1; AL+hErFkm4ue5WgrV8vDgxQX9QPcJlw2eFKEGBt0wtxu8A/8kV04me+SyFIeFQiq6bEwSQRw20jh9h+rFXrbVg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/92AtGAtVZMx0a11CKwrHiygW9yQwwggrFw2kbp9HYBmp5zkth
	V2chXXWQ58/Xe7bCOlS3/r4AZ/tABMLcFGd+D6UPZGkmhWwv5KHDfQ7yiLBmMc3kofU=
X-Gm-Gg: AZFdTZf8bjae4IIvRzV2f84XjeSMiJPg7EBn69kJvwRGI1lf0DxKtVA5wUilIC4BcfC
	3BE7rYYT5eSpLdLPrf4BQeUo5WErNWbOkYqTLvfoWSo8X6ha1XYqZ/MvgXorPX7DyGowGmdg4V4
	U9MB9zB7AtXJ8UPwBWo+TcSIUJ9NFUd4iBPssctr2x6huSnq/rg2H5e6pkrMWftfUb4XmWxjVIi
	SCFOeT3erZqshjN4OX4AeHzn0FTopM8dIMYsd5xVdktflluJvC6/AWR3wqO/N/U7uEpfrFa9uNG
	6UAbhLrhhOpY+fnu1Tq6KcKh09ctc6+OFoiiXbnNEXPMj1LVpEPwhmKe57a/VwTOq1oQuXDJt07
	apy8l1czf1g+FAp3CgWIkXS1k4c9J4zBzh0pVDTzwLyX43mbPl2Bm7Zqf7VnT9a3AazIn0j8CME
	5GIPIaHks97jlpV/+Vb7VIZ2UtJYk693r9g0N0UddCi97OV5MEJiqi4CsUlG7Ho7g9uuvUUTEg+
	zbT+/rKmLghXHvfDy5rkf07+Z5O0nmAWicUVi4JeVpC8DMNjUxMnyfugSX2euGokJRjZNyP3jY0
	Ba+yT0TuUydNRWwehJTd/2asxCXdny9ytSQuDVzmXuTcOQ==
X-Received: by 2002:a05:6820:1f8a:b0:702:6977:34db with SMTP id 006d021491bc7-71c5fca2e18mr2388993eaf.72.1797138242781;
        Sat, 12 Dec 2026 21:04:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:01 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 03/22] ALSA: mixer_evo: Add tlv for mixer channels
Date: Sat, 12 Dec 2026 23:03:15 -0600
Message-ID: <20261213050334.4145299-4-mrwillporter@gmail.com>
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

mixer_evo didn't declare tlv for the recording mixer matrix which seems to
confuse some userland programs. Add tlv definitions to fix this.

We still do not add tlv for the crossfader (generally labelled "mixer")
because there doesn't seem to be a way to declare this so that userland
programs just keep it as linear as it is and should be.

Move the access flags from snd_ctl_evo_info() to the control template,
so that they can include TLV_READ. This also fixes a bug:
__snd_ctl_elem_info() replaces uinfo->access with the element's access
flags. So the VOLATILE flag never reached user space, and with
CONFIG_SND_DEBUG the assignment in the info callback triggered a
snd_BUG_ON().

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index dc1bec71779ca..29b41c9ce1c4f 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <sound/core.h>
 #include <sound/control.h>
+#include <sound/tlv.h>
 
 #include "usbaudio.h"
 #include "mixer.h"
@@ -31,6 +32,9 @@ enum snd_evo_type {
 	SND_EVO_TYPE_NCTYPES
 };
 
+/* Mixer matrix: -128dB (mute) to +6dB */
+static const DECLARE_TLV_DB_MINMAX_MUTE(snd_evo_tlv_mixer, -12800, 600);
+
 static const struct snd_evo_ctrl_type {
 	snd_ctl_elem_type_t type;
 	bool invert;
@@ -40,6 +44,7 @@ static const struct snd_evo_ctrl_type {
 	union {
 		int integer;
 	} max;
+	const unsigned int *tlv;
 	u16 wValue;
 	u16 wIndex;
 } snd_evo_ctypes[SND_EVO_TYPE_NCTYPES] = {
@@ -49,6 +54,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 127,
 		.wValue = 0x0000,
 		.wIndex = 0x3800,
+		/* no TLV here because we can't describe the cross-fader */
 	},
 	[SND_EVO_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
@@ -80,6 +86,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 6 * 256,
 		.wValue = 0x0100,
 		.wIndex = 0x3C00,
+		.tlv = snd_evo_tlv_mixer,
 	},
 };
 
@@ -415,8 +422,6 @@ static int snd_ctl_evo_info(struct snd_kcontrol *kctl,
 	const struct snd_evo_ctrl_type *const ctype = snd_evo_kctl_type(kctl);
 
 	uinfo->type = ctype->type;
-	uinfo->access = SNDRV_CTL_ELEM_ACCESS_READWRITE
-			| SNDRV_CTL_ELEM_ACCESS_VOLATILE;
 	uinfo->count = snd_evo_kctl_channels(kctl);
 	uinfo->value.integer.min = ctype->min.integer;
 	uinfo->value.integer.max = ctype->max.integer;
@@ -438,6 +443,10 @@ static int snd_evo_add_ctrl(struct usb_mixer_interface *mixer,
 	knew.info = snd_ctl_evo_info;
 	knew.private_value = snd_evo_kctl_priv(ctrl->type, ctrl->val_offs,
 					       ctrl->hwchannels);
+	knew.tlv.p = ctype->tlv;
+	knew.access = SNDRV_CTL_ELEM_ACCESS_READWRITE
+			| SNDRV_CTL_ELEM_ACCESS_VOLATILE
+			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
 	switch (ctype->type) {
 	case SNDRV_CTL_ELEM_TYPE_INTEGER:
-- 
2.47.3

