Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057107;
	b=uCm6itOZxT7rEeDrd0G9QNydocbwZ7J8G+P6keNuqe9FWnN1DpRsSlQLpUgxyiSnjc8S
	 Y8kl1rt3x+3UsZcwjSs+hvO6eYx/9CJ3sbyuuhWjw9in9tIJQoV5uCfkzD1tgkJceYl+I
	 H0XbsMzpOIrErD+asxBW6noTE8bznOqwqp/oWSeQnyeq3SJCw9petN817od4Rp9XBngbz
	 AXub2I7fIfWEC+JVEfwoP0yTrzRrHROKNB6RIQv+TbYrtSHPR5dfNGBUfu/i6fHJIayD4
	 2n2NuEnTVBWOSmhrt9p/rPdaAIk/XKoN/ZyKu37w+Rzlx/VlNmjdFmzqLo9B2Zz044w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
	b=V6Q08jbSHkp63tvLSN2EV3z+AyHqgube6LV/srKexF6XIXayLo1K/ogq2jtzEhhPsuPr
	 2aN4mOR095pttL9+fjmje6722NbkL9VYmXIS/D8znFvf0jXAuPK45RTSbt56/srWpUylu
	 EsYln0zyt9l+mSOL08E89a3U91BI/aiiddLoSsLwBUDqniI5HahLy5ytmgMqUiEiyWo30
	 nCE2nmzoENIAISqeCjCUjWCSQp+a3tgMhQN448cxEw8gRT1h+iG4cxzlRa+cCp14A2c9O
	 U0+TRcnnrCDpiXcsDHljOrqOFYnow2LBqU7jLCJLBj3Yo+RyS82TbiZQowBA0PQBBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZztsi1H;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315DB606A334
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZztsi1H
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4a85c656c58so6501471fac.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057106; x=1796661906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=BZztsi1HVe74z5vV827aw2zCXwqs8XCYpTIm/LVSfVNbpNvHwtxu6MknKrel2M97ZI
         Zt9BEE5gSGtdQ9dP2JkZ0k4Az4kvjtxmBj3hq9lOfBujUeylWyP7OjtzX7AnGzdtO15h
         +4kfrKTBcXtjmKDI5F05LntM7jihdd0lnomwrdmUsOkYkwieFKI13xXFGOWpKKeQhyuX
         lCOin8WJSpFKzcsYWp/TX0O09QB4ZFz7kGfGmNQ/Yp9pT9M5jHhNZCt2Q47znJx/mH9W
         cqw4T2y7bQwoxUgrFqZpX5hOahIc/W/2G8S+3Rp2u8YMRq0wKZp5uP4hnFD1zXSrc9Eg
         Mveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057106; x=1796661906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=wZunhHB8xMK17lrxYRbysWTOLat73l5qCQKaT36H/1R0o7hlNsOlKyAzG3MfhMrwru
         kTQLn+P/IrYlMiUGLM+70bp4jWgQkNZlO+NFZCkjZ9Qqn8UKtBWdvi7ghVOzkbHNfg/+
         MRgK5iApNjwujfgIhRZLLFo9RXtMJqDZ239lMnOtbMH+mSpY2z3cqEFV+8tcG8Tpkrdq
         NzPrAZJ/rYh31fvibbi/Sqpm9/ubbQS7wInFIfhDkcmlIbgBLPbM6s8gUp5aOxktC3yv
         Avxj+hu7Okx1popbTOWmwEC51blZpK7zjwEd9MROcVJOJO+FR0ytl7yzmxo7IhdGN/x4
         pEJw==
X-Forwarded-Encrypted: i=1; AL+hErEOY6e0sbanore8BDKCnG0D+BCsfZbFf0+sK/v6J/nlvsRJm+I27AFj7bCJdaPzypsTc216VEC0L6L7Kg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wo0UX10rp9EqBbFlWBAT8VN4CzjrDyXWaRbNR7inab6B25naM
	vtoPAsi69tjxac2QNeRcDV9FfwkWZx+XLv4Axq8uELHohCh6GXmkOlxD
X-Gm-Gg: AZFdTZct8Atqow8PaFCsybg4qm7RLYl+REgIePJeNJRIb5CUJOhVUuWuLM4AoYFCY7C
	rtOakjcApQwPqZH/tgYO4yenjQgTpZo0TfbVBBvMQLjunZNWc1mbV9P2JpPBO5IcZXvCM/jQPOX
	w0ewgLP5xB3W2u8l6uTjToU6kFKo+PqvF4V2dEzwtBTijR2gYwvw1J3FqXJSBifyCmff1o3rM+a
	tFdOKzvEg0Y6CizQUl3MGPApDA00LtMTFGQCD23kxZ5cUmAadTRC5awEdEStyujKW43yyQwxKGg
	U65L/iBe7w1heEAPVTD2O1k3FSvQJllW3U5AP3P5z5N9uoLSjkg7GyDObouRRBFiOjwcJiSiKd/
	lw8wfOUlF+j+Ugo5r+GEvfSS/M5ysoD7dD++WaCcj931CdYnYrrr0N1JIFYT0DtjLD9/FZLWDpI
	wp+L6W/9gLjVU96A8eKJ9SEG3nYrsG0v7YobjAKNmLyXUnYFx1DMYvfeCpIPp3ovRstkTEcJ1f+
	smgY2LAHwhqQd9E6PnXgRgwSRQvErJZ8ELWJu8pXtNoxaPxvjIrn0r0hIiy+b440Rl58LlU3lfY
	MY7yqT44WwgDBTPyJxg/vxUiyiYDGg9hDXuowcuObikszw==
X-Received: by 2002:a05:6870:7207:b0:4b7:1343:cf37 with SMTP id 586e51a60fabf-4bc81aa23fbmr34682666fac.18.1796057106096;
        Mon, 30 Nov 2026 08:45:06 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:04 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 03/21] ALSA: mixer_evo: Add tlv for mixer channels
Date: Mon, 30 Nov 2026 10:44:10 -0600
Message-ID: <20261130164428.2930348-4-mrwillporter@gmail.com>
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

