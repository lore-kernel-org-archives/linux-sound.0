Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575590;
	b=nHNU4kXW3MBccicL5yZGahLhADVAeMkw8grpURfy7ANv3z6lVnMYnykrlauEeFZiaQyg
	 LrOWlgQJVGsuf5gUGUF6zOEX8Ss4CW7UsncNTgeVIT0Tx6BQTkVw20r3NvdsRu7T3xOI2
	 nn4DQGCW1ZsEeEqvYj3xp8jkr8oGuOj901DsrHJSRTgCAvHEqu8jnV9jXS0Uouzb+YjGn
	 lAh5w7fHoShTpcQuPPrmQ+JY9o3iGEKDMmQEqk235AcBiMOGtBE/ENWNOeGf/lZtJDC3V
	 Wwg5AiRcNS8D/ZSY+F2nN8UBmn5KdmQmvRUcwSRH0A24yDfUAs0xb6IJh6kI/KE7uGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
	b=mwH/Dpdt6IPBc4p60HK8ExBL1qgilENhUWXP6gIN6aOIFzKKTrE3PnDH7NHjC6LXgg3O
	 3bHpoQ+gwXa18XnO31hNtB+xPmtgHOSg4xdQzzZmKRK0fm8rnWahhhJVwpG3tzR2YkeVx
	 4iohsecByiKL0sKJoHDFgMd1c0Z4aYR0Gha4jU7sSYtQhsUIlCuH+vh9NhZol/CqgFNaJ
	 EtPqCfkpJ+ljl8Kb0LjaZWW6yU4cAznmmctp8LSd9hNQvMHNUBVyabFHf7QcDJBzJZkA0
	 s7rbS7hm6r7SHwMns69GphICObw8Vee8qq4ibr1v8ta+YywVo89d9141liU7U3odOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPnh0C1k;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084FE606A333
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPnh0C1k
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6b1afdf5196so1102504eaf.2
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575589; x=1797180389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=mPnh0C1kvQMMN45OOAEmlv9lx2ZRsIQOnc/TKgpM+sIOj2TRompB0bOALObxVzSTuG
         6PDUcWuZ2yCbzNnyz1xawLd/pv6KBJDst0JTty4hi7d8RYW89uK/drEIliFl4xoVXrDV
         Qc8CyaWFHsCnULQ1IN2lgPYE1pY3KsyV+ZTqc10uFQwXWghUYZeZImflWPuo2Xm8wuEG
         kA2bEqnWG8/RFJ3UUSHiC7aSH5ebGk+MGntWdauS6p5/e+62zY2+a9Sw0ZMED/aNVeoj
         GO96sKinwFqFhwMyEO2SrFhvVot1Vd/3ts+7sB1zB3QhCX829FUp50ZB0zx5JqE77okZ
         ebaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575589; x=1797180389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=Xl/jrMJ/pnOdyV+6f0q6nZUZBbIhvcsnOl3TgHayjJzBQuYZQSx00KYafYbhOcmEdy
         wK8yuk5P6/ubSEm/tVLc6I8DZjqzF9ZxDpCfQcY82vEmSVtCRNQCk69f3a8e69e+hSnk
         Ku+ofnVqQboougeIrr/VehtMaZzxnp49/R/HtIdNb9GdrNAqv4bjLcBfL/S8q4hrixC/
         aRB4ghif3nz/n6s4WQdEtaPAIJBzvnXcVj/WnTJ8w8voTbFF3AC+gJYoGEU13G9ikOlt
         xrq8TLLEhv59iCONcsdXlwIrY8Baza2wTXr8ZBK8fFRFoYETqS+X7I3wJcnIqyXNIq1B
         Tzbw==
X-Forwarded-Encrypted: i=1; AL+hErFySjihc4JGydM/0ztAZujjylo5MaDwaFZv099a/xyXG9t43DFKVKPJaGN17mCziyUC3TxFz8ujeVHROg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wpSoqNgFNJomsHKdvfVPmRpjQ03jNL+c+FeSadECdDBBi+FCl
	7rV23sO4yZzoOSvbo8AuRF35kWcuyjexMv8Rb0V0ABbmVyfRnow0nXUe
X-Gm-Gg: AZFdTZfNTB2/4KHh9OpYjw5Ge60EYgMmwspjgbkie+JV2Sktv0NgV3arLCtgG4A26Io
	fnWBZA3xYgeAPuGqHxlh133ATJ3TX3nLd9hDsc1YRsWgTr1b3Rg/9BeKkdwEncv8vxv6Q3Eka+x
	OWUMLaW/9mqWOTfAUWtZa8P1UZMyMaB6E1kZu5hQRG/QZ/GV5Vk4d6KT1pfFhjQR74xfxvMx3Go
	jTKmp9t2BBXJJuhc+8stVYK9KiVKt62rH4iuPCGu4AA5WAFWRxuXIFtXJXNM6/5bHHdVyFO9/dE
	aGolOQloK81wWjHOveKcFhewjAP9/w//SgEdM6sUtuF8rFsYDsIkKkjyF4Cvby+HzwZag1YTtrs
	54ELVKJcjKZvv1dfCDgp39b8HgysJHVIcCQhQ7zmw4tvLlrINVtbzOxfjXpbnUFcEkSox1WY7wI
	xkeNBZWQFoJ7ZxyXm5E3GguCSGXR+e2WqB6YsODel2neGOdPKrnZ9kKr0vCIwrYmqNWoUa8Qo/S
	ki255BKX8lkca+hSKxoWhgKdlyKWMAPy8XuEz+kXLD1zTrtYZRLn4wg8zo1bibWH+OkoHUfP0Va
	ls6O9XRNg855hNkYfQc84352JADueihzSr9aqWRGWdJupg==
X-Received: by 2002:a05:6820:3399:20b0:71a:e7ec:1cdb with SMTP id 006d021491bc7-71bf20a447cmr4680938eaf.47.1796575588970;
        Sun, 06 Dec 2026 08:46:28 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:27 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 03/21] ALSA: mixer_evo: Add tlv for mixer channels
Date: Sun,  6 Dec 2026 10:45:47 -0600
Message-ID: <20261206164605.3509988-4-mrwillporter@gmail.com>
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

mixer_evo didn't declare tlv for the recording mixer matrix which seems to
confuse some userland programs. Add tlv definitions to fix this.

We still do not add tlv for the crossfader (generally labelled "mixer")
because there doesn't seem to be a way to declare this so that userland
programs just keep it as linear as it is and should be.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

