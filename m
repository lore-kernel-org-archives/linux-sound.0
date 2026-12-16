Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429931;
	b=ZJ4timQCTSGKObVzdFKoh//xI+d+ap3cQJwMFfmeLkYgaVulOTwb6oaO+Q4PTuyg4z9l
	 ckcIRK/DXYZk/S7mqG7lS5GPW5aPBXktmjpd90CLuqSU8969h9P0vh6g1wACD4MkQlpxb
	 Xvc7MmJzznNRxzo70LW9DGDPQk/mfN4EreN2SGzxmylPsjcue7uTFbjGiYTM2wrOUZMSm
	 hq9bFTbEgOGOECSCYlLY6CiOqpYirmBHsaxRNouo9skSBPdO0hJIeVtaxx3MQRkX5Ko0u
	 K6P/3JRxLjBNMD+zh2BJKsLZjjP/c370xdv2LcQFljhT4UJlmm9loJWABpuq47+Fhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
	b=M3D3ZH5CVF5FuEtnpmLqQ8HBde6FpFFzvk++++CfquCd94t/kY43XjH0bUXTbj0hdW9N
	 FbgzNDYoXSqVd6Ps7mkMT14svhajrOtx9QKCk7zYeTDsQyrPZTQ8mXYLXPBErwxzeyy44
	 U2OGO0PB8QFbGSxJ4XKejb7xlgRAoRrMCJwuTyq7TNZtuXiOpINOSWecL4vT8TlXzDtFb
	 Wa9r1W66zK9z4ob9ijzy9gEWOyiKlLnR725irpyIXoTu4ehAHOqwUByr5HM11PEPPJUqP
	 DurrqRSQKAO6qKqtmMwYPNaQfuAIF/AKrqaB5mZBhjiugXInHMIoDtDxoFIbJfrn88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sUYUSm/t";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D125606A33A
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D125606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUYUSm/t
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b50bso344361a34.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429930; x=1798034730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=sUYUSm/tWOmAXRVJ7AW/vVr8xJTNh9AhltmV9TuLtPpDycVJwo4Lve/YCEc8zJwxBt
         CrFE8UT1OP7VF4jDJfTqoNZEo05rsBfZJREKyy5gy/v9qnusYhborujgZt1Qk10FZL4n
         6vd+qPJ5HqBvcQTLJsusLJVSBCpRkdgXl+BQBvibvVBX3qPSEXwS1v7i7+irq88UPtdy
         Uj6R0c+Zug6rXs7fJNWyFEjF3NTjH7YX65w9fsa2xqxfPXuQdpdmWRkmgKZR7WpnILDe
         srm1x6cnxu4HO5BygP+uihanaKiOQtNZbO0dBdZkMRp75JOjp98TK6uSZAFhrqa4WwG2
         UPCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429930; x=1798034730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=1rS4Otn64hB9s6GigjQ0E/1nRbVBYhWAMk58q9T9MmoqZOUpBiFKRTFJZsJnnR7N8s
         owpskj5QML4WhP3DqSkE0W/k7eZ/s9CEsPx2ZiM8GoMz1q+cyFhLWdMWTB6yd1Lk6Ov1
         YdIZM+yeyqcAPGlUH46Aeg14CUwBjQSF4Rod0FTq+vnyvUJZsSXb+LMcx9Z3AjPoy7AL
         mxRqpF5VShGxd203T7xYa1DS4ClfWUF/s5Ol/Xg9ClfcJjLqLy77YorfCE2lyXiKTHbg
         omdDmZ6R/Uh8mU71Md+XZqeNcOatqVnTMBGzyIaBEvZDA+Hd6UJMbDUEMI7kGFW7M3MN
         fuFw==
X-Forwarded-Encrypted: i=1; AL+hErF2kbYbioUPe5vjRTyDw0rzgLOfBRcqqQIALc71gwF5/cbb4/WuOjdwQFTnR9JzAiibrILNxOs36vpDpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF26vbycMT4PpmnRVvT0mXX9epBfCh+k8rdx8psfz421abxNxg+
	nxCFmdgRx+iscOspMKVIW1o8b9olIno9NM9zmf3bKzSnseqtGFV6w8GV
X-Gm-Gg: AZFdTZfThtUJvc0+zCI6+ymoruhu98HsaVUGWBGysFqlwiFcJuUtTHB9/vlysyQUkDk
	PhdOCPRz3Mfr0IlQIgei/QqZlNRUTmcqypCBtA2kUU9ED+4C/ZAyyrMTwiPFy5pyJpXIEzb+5m2
	3lZEkMbFwyMDLBZDpVP0jkxWpED9KkhNk4z0+jKoZfbpjD8PTbySJj3xxD/N+fhWi0LDOmSoFsG
	mETdc5iQEjDsK1ZTz0oCXKMkG0Dz/iXrU1O0l9ILAIaWwDRY4oiGEXPNSgH7ywEoSI5/Ba5qy+W
	U+WIsKaHf60tnR5801gMlzcpYToAlUYtmtLxJR8SksEG1AhFFzfKLmK+eRASU8IrrZswxR5+4dm
	EWtzQ6B9U2cQJF8QEseVZ/0NbRhAs3E11N+Ciy8Rv+FffBhRGRuhTn7e4XA8RhtLVFaITYiYlyb
	VzcSkSnx9Ap0EVzKfO73pnVD/YNM6zlNu/+DSFLwd6xrgCqSiVkIHymmkdq2EY1Mfu+Y2ypOimB
	COj8+2a0QQRVl5emJwCwuhRnnsGwcNRaIsxPva775kgkIT3QpaLEOIJ5WImBvL6fTga/5rv/QLb
	wh41reUXXBC2YUB3BLGoAF8qsuS0rSPkW1PVt7IspxIrdZCKL3aXdBwgqRyoaRSN9lE=
X-Received: by 2002:a05:6830:90b:b0:864:49c0:eaa7 with SMTP id 46e09a7af769-8661cf7e95amr1859138a34.30.1797429930363;
        Wed, 16 Dec 2026 06:05:30 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:29 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 03/22] ALSA: mixer_evo: Add tlv for mixer channels
Date: Wed, 16 Dec 2026 08:04:50 -0600
Message-ID: <20261216140510.908450-4-mrwillporter@gmail.com>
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

