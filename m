Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832510;
	b=kbJJvi1EnsdRPQrSL6euuG67qJJontYM+kAPz0ynO8WJ8n8i74+UFqdmK02iTKp4hAoK
	 3x0Os4sSir16vTR8aG1oZiWN3K3uyc6Nyc14VM45YSHvdFVR0LExeXr/6NuWF9EPquwWD
	 0GunlTQAkw13WZbr3hGKQ+knHSIQxB8Y6zm9Ip64+M8Sc+AeVkPLEFEblFu+cqIABvTAT
	 DECgQF0p8q5gH7+VvnA9I9w3NrtUz/CFccJvaWnifV5I0MIetuencCiZa6zbW7cYO8eUs
	 zGJTvSmHRjJdrFSk2eOr7O3KQKjU/M6Sq27R2Y2979hAqiMXbB3olkyrPkvt3XxV3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832510;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
	b=sGH1RtCsCFNjtKjKQPdQ8ZkAYLYWStJ5AjYJ2VCdP4RltBlIiD72qQhlKf4sJQUOdlga
	 XUMtmDGnMJUQu4Okbe8qtxWa/tep4HpOT9stK6SGSCWrYaXC3vAse5r+5V572FIsNeAA/
	 8Rsuted4dey0IbQqJbNEdr7LGGRh3Gnnh6zDIO86XN3TMIKkTUy2bv0v8NVQlzDAJtR9q
	 aAlG/r5+1A7e62auwpjXlpAdqmg6h0Huu3J7KT1UPZlG7g4V3A/OcLO/8EqDxX0MrnB6V
	 Lvx29bglOfiZ+WUsac9x+ZAAbAbVEp1Igfs5ddfrJeQlX+2PiIy+DtAmSvbkl7foc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9602606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9602606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so9698635e9.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 08:08:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832508; x=1797437308;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
        b=d99PtL4J/VLqtKQ4/GgGcTShG+aHMIfILMSkGKuoMXSVbtADnPMCiGHTgqkarjyuk1
         hg9OPAhigUTDOKcMhAbnZ5KnHNMOGz50JNBz5KjluH/JYCYj1pPqLpn2V7UlJHp6/DWa
         9VHZDlcZyiCflCgit65Zi8xOUizSDpkXbZ4u7su9PLg5sxDfGLg+36Bux4vD/UhEKOcS
         dfof+GmvuoZvpWylryIFu8b4Sg9rkzCNkYXnadOlq6NU/4v5hmWUZQB/Uv/cuWdUxUz8
         KSvRMgZx6rPXEIfjknay0m8LkQj8F255ha3xarqSO/RjrGy5ilCqg1cWqVPVhIb/aOlF
         BS+Q==
X-Gm-Message-State: APuU4Z8E0xAsl6gRaM907qYn9Yjychqd1GsKC4lLjKBqv4G6yNTsvUam
	X2RgVofPbEjkIiaklwFfElMyB7QR6cguZxDa6gSWrtylfdDnFVqBed8V
X-Gm-Gg: AZFdTZdxsQ/dxKc5zK+DuNhH/pTeK0Q4yhs8sgfmIzSqN1Xd1IstuXv73qiepE+m22U
	eca3374P3/k45IlMjYUTW4HT1tRLB/wviix5CDgg+s88FY2S3UBNBPaX1mDmR6ug8bLGin895UR
	ljsqW6IMQJi4FpiYGauCIYcRi5tdXZB+zT1faCa3iQx0XGIvMnRJCbG8sxtCyzDpKOiasZLH1Ib
	xcaC1FUVx+f8kayzwKBl2F2Z6kNig/tHkhbVOdxp5BGZ8MQBymukZKpTDPv8keLYOge5A5Dv8P0
	faW3lJmRRyP5dfGCInjSMi1j0XvyT+1p4oV+iGak/3nnS37SqAzmD1QCZUlhrxCGSESEB0ow0sv
	wNFw7PE21kMsD/wmvGzDveBA8f3fAO5cVizV75pYJ8jPAXtHtN9MCWH+YZXuvsFIDZk8ZMDME/p
	zm2n3/nTmnVUbl5OGWtQpqDYETy7TsC2f+a0XonQAN61QyXJ6YfFfFHPD7pWYWoy7fi5p2mzwII
	rgzdo10SCLlk7QjGCUWl3RNWyapZlO4u5xvnEuLFrqznqdiqGRzOFggByEXaseySNERMqFXzFn3
	hMbrr/lcKe+Seq7hBhLBO7vNzJRg5BhbkRWIvy+s4mUc8Ng3sJMxrJ5D5HBLh/GbucmJmG+iJcG
	2TGt10UWkCaj4xkEzxVa7mHqztKuKyHExcIdBxZuQW323UPDg8uPY
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr63123265e9.25.1796832507774;
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm7195354f8f.52.2026.12.09.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
Date: Wed,  9 Dec 2026 17:08:13 +0100
Message-ID: <20261209160813.28623-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87o6b51pc4.wl-tiwai@suse.de>
References: <87o6b51pc4.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Babyface Pro mixer controls keep their register index and their
value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
Commit e9606148a671 added the main outs at index 992 and widened
SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
shifted by 9, so bit 0 of the value now lands on bit 9 of the index.

Writing an odd value to a crosspoint (index below 512) therefore sets
bit 9 of its index: every later write to that control goes to register
idx + 512 instead, and the control reads back as value | 1, until the
module is reloaded. alsactl restore of a saved odd value does this at
every boot. The main outs already have bit 9 set, so they always read
back odd (an unwritten one reads 1) but keep their register.

Shift the value by 10 bits. The 18-bit value still fits.

Seen on a Babyface Pro FS in class-compliant mode, on 7.3.6, writing 1
then 32768 to "PCM-AN1-ADAT3 Playback Volume" (index 168). Without
this patch the second write goes out with wIndex 0x02a8 (index 680)
and reads back 32769. With it, every write goes to index 168 and
reads back exactly.

Note for users: a state saved by alsactl on an affected kernel holds
1 for any main out that was never written. The old kernel skipped
restoring it, since the control already read 1. With this fix the
write goes through and sets that main out to 1/65536 (about -96 dB),
so those outputs come up nearly silent until the level is set again.

Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer elements for RME Babyface Pro")
Cc: stable@vger.kernel.org
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
v2 (Takashi's review of v1):
 - sent with git send-email as plain text: v1 went through a relay
   that added an HTML part, so the lists rejected it and the tabs and
   spaces came out broken
 - no stray text before the commit message
 - Fixes: on a single line
 - address in the Signed-off-by
v1 reached only Takashi and Jaroslav: the lists rejected it.

 sound/usb/mixer_quirks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 60ac92a1c..7614b73eb 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -2920,7 +2920,7 @@ enum {
 #define SND_BBFPRO_MIXER_MAIN_OUT_CH_OFFSET 992
 #define SND_BBFPRO_MIXER_IDX_MASK 0x3ff
 #define SND_BBFPRO_MIXER_VAL_MASK 0x3ffff
-#define SND_BBFPRO_MIXER_VAL_SHIFT 9
+#define SND_BBFPRO_MIXER_VAL_SHIFT 10
 #define SND_BBFPRO_MIXER_VAL_MIN 0 // -inf
 #define SND_BBFPRO_MIXER_VAL_MAX 65536 // +6dB
 
-- 
2.56.1

