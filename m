Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993542;
	b=D426dPTTo9z9a6mnOOEYVwMQCUiFW3zhxI71fTXDEuru5I49Ihs1vMl1MSVSXjDT63+9
	 XORJtGya2DtgpkjOI6RZWth5kww4Zj2v1+TbShJH6+Xb4A9L9Gg/xKZjx3AOPwz9Xh9up
	 /lk1KvyZGeXuAU7E9Rhrxr1+Gdy6jNvdYy8rcchHoiyTQA0L9tY+tlpJ3uOk9DUIcWnYl
	 lHAQRp42nRNme5O7mtx10A3aKjUU4i2PJj6Tm5SXdnYSiLiU+NgMZnjG+ElI2c1XDmw3V
	 8zlozSvrTA1JuyB+PSE2JbnmZ7pTsku2YTzosTt8rH6kicFzcd4cadFq+Hzd1u3x1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
	b=esL3Cu3lTI5gcaUH0lMMNYr4gH5fnU8lmuuUbQsvj6puTxj2HEgzTHtq29pdYdXfd3Ey
	 U4Mmka6pHKW0IB9U7oiAc0PfF/lOTSxm4zkfWpH3Opb6xbPfVGpDbokoa2eloBVolZW6/
	 Bdl4Y6B2gWgWL22jsdmKC0awv7fRAeYhX++tC6NJsUj7Vi9le8FFaxfJM7ivF6iCcrgAc
	 hwSLE69SSIq5ZUw4o1PN9Wd6z6ZujAI4lQIHr9mmAHnJkFkGC0HFCvdjztsNEuthQFda3
	 bwmUj8iqj5QLVAHzVeSBzvSq6EA49KX0oFeu+V41gXpLT6P+aFCDiSFF93kToDt9sRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY3hzBge;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD40606A329
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY3hzBge
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so1135949eec.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 04:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993541; x=1797598341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
        b=KY3hzBgenqF7P/IGR939U9h6lA+MkS4mIcSocp+A+cMuB5ve+Jx5A6Z8Mr0/mZilNZ
         43JhQBhdyFxdQak1ROaR3ivltKdyJXlgp+LuVxp6j9YqEd472Zl4yHhLsDbwTWQyupLD
         ZHm39SqKRcIVHYPukRepGJsk7rBSjHEctKBSSZdkIHi77hjmKdzn+NyAa3AH00S+iExv
         eq5pKfqX2R+hXTQyr+lscxqH0WAE9mtHQgtUMGB/kGQApj6qWWytp+zl/KY+t8nCPTF/
         /uBYC9sfR4mKD3OnWGZEUKmA32GWPErjQ/5pPULoa6ARyZkUJ1aeu4cHDySgcQ/FqbQa
         rB2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993541; x=1797598341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
        b=Qul5P8zPPTHatyP/+7S4VEZ5T9dUqXPlvSwV0XVM/kNL1YpEqMVEELtLzzPEggzjUj
         a8ISbgdPqFex2lYGaDfIyoU6tP2EHqMZAushBEnYLlR7MPIpnm9Eo13C5u3PNt+KxfCv
         qOG43tO2ISjBAI3+f5rSAu/tae0qZ/bzcwhCTvw3KJJFIiH1bT2Fi++l4D6AfpbtyEFn
         dAJM5ko4FJvq9tN0N20Vbfu9RMBAQWZNYTbmTOyxqL1FvYV9RCojO2V+j73bidnKzQKy
         q3ERuuDJNNFGlGQW3s/HgYISHn+OCKaOwZk/dfC9fF3LVc7SDRNlsm4B8Jt/2hhkBDxE
         C8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFGWFRPgC+lwR1uOy3v9aB48GLEaWNAKkrSWcDT1j35W/vx+mOldkGUsUOh79ZMn1PstwO3SHiuyCNlqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVWfYzdRDO1PF/MwTGuuhQJhWxnsparQ7kWLjv1/o92uS6ax7W
	kgf1Gfq7FoYAx7Ygf1oPYaKAA3P05tNE6pz6JNe0oPVidHl2ZaVVBiqi
X-Gm-Gg: AZFdTZdspC3hBMekZnHS3VBhla3F0Fza0WEq+xiDxCPaSXFTHpDMtZE2epypTM5FvDB
	DobYxGbCh8vzxpbHCgdF/4FF88AMMQKqlYnP/55ZfJH/CCGzy7lbZIvqM4EGko+1LFcdgTZujd9
	STtgkcMElGtkBjflqbHaMvIYzb5ZjpGJlHSdAymqH9nztX+VKyMpPQiwC6ph3a9k65g2N7XyhJK
	+C5v4R1CWxMR0eW8YS5/a72AqvYCiSxHdWnaBrPBBVvbI2R0LBRiTJuNDqnVnBjfPLjdyNIRUN/
	yj4MyjkDc38/NlvAb84M3Yll5xi2NbeO+TIp2iwl+m+qPBN+IbM9pFQoD4hMCp2U1sDMrs51AMC
	7oB6RN8Grkr/hjCFd+aM5aHqg9fqon1rZcB6iFbAG9rJH13tSJvwEdfn+K0g5pTUYQZnJGd0PXa
	Mk5l7J16hBCPLusslnG1KrxcLxg3gSruc4QtqQtsrngyK4ik8DOs0UeESJ8LdiCgAu591qFhfUI
	wlXwpTgTshbUrMmJDNk+8/Ecnd5jHMYCfxR7GwtF2YGEDIK3ZHj9lV4c68kMZdowRnphE2ijrD/
	ZDjGgDDWYnwDqBEoD7rbD3B9F5iKwhepzRlnBwi+UIOBuAC+cCXesdlBnNY7TZr9+kGlFmf6Li7
	49L9eaRiKcpi8vhbKkSNiw7I=
X-Received: by 2002:a05:7300:6115:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389e36acbb6mr2625632eec.39.1796993541383;
        Fri, 11 Dec 2026 04:52:21 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm8621562eec.3.2026.12.11.04.52.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:21 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda: hdmi: Protect channel-map put against runtime detach
Date: Fri, 11 Dec 2026 09:52:17 -0300
Message-Id: <20261211125217.14049-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

hdmi_chmap_ctl_put() checks substream->runtime and then reloads it to
read the stream state.  Final PCM close clears and frees the runtime
under pcm->open_mutex, while the control callback holds only
controls_rwsem:

  Control PUT                         Final PCM close
  -----------                         ---------------
  snd_ctl_elem_write()
    down_read(controls_rwsem)
    hdmi_chmap_ctl_put()
      check substream->runtime
                                      lock(pcm->open_mutex)
                                      snd_pcm_release_substream()
                                        snd_pcm_detach_substream()
                                          substream->runtime = NULL
                                          kfree(runtime)
                                      unlock(pcm->open_mutex)
      substream->runtime->state
        NULL or freed-pointer access
    up_read(controls_rwsem)

Commit bb4834d5242c ("ALSA: pcm: Protect channel-map reads against
runtime detach") fixed this for the generic pcm_chmap_ctl_get(), but the
HDMI codecs replace the put callback of the same control with
hdmi_chmap_ctl_put(), which has the same pattern and was not converted.

Copy the stream state under open_mutex, as the generic get does.  Use
trylock with -EBUSY for the same reason: snd_pcm_dev_disconnect() takes
open_mutex before removing controls under controls_rwsem.

Fixes: d45e6889ee69 ("ALSA: hda - Provide the proper channel mapping for generic HDMI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 sound/hda/core/hdmi_chmap.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/hdmi_chmap.c b/sound/hda/core/hdmi_chmap.c
index c897fc443467..062e3d945650 100644
--- a/sound/hda/core/hdmi_chmap.c
+++ b/sound/hda/core/hdmi_chmap.c
@@ -779,6 +779,7 @@ static int hdmi_chmap_ctl_put(struct snd_kcontrol *kcontrol,
 	unsigned int ctl_idx;
 	struct snd_pcm_substream *substream;
 	unsigned char chmap[8], per_pin_chmap[8];
+	snd_pcm_state_t state;
 	int i, err, ca, prepared = 0;
 
 	err = chmap_value_check(hchmap, ucontrol);
@@ -793,9 +794,18 @@ static int hdmi_chmap_ctl_put(struct snd_kcontrol *kcontrol,
 
 	ctl_idx = snd_ctl_get_ioffidx(kcontrol, &ucontrol->id);
 	substream = snd_pcm_chmap_substream(info, ctl_idx);
-	if (!substream || !substream->runtime)
-		return 0; /* just for avoiding error from alsactl restore */
-	switch (substream->runtime->state) {
+	if (!substream)
+		return 0;
+	/*
+	 * PCM disconnect takes open_mutex before removing controls.
+	 * Use trylock to avoid a deadlock with controls_rwsem.
+	 */
+	scoped_cond_guard(mutex_try, return -EBUSY, &info->pcm->open_mutex) {
+		if (!substream->runtime)
+			return 0; /* just for avoiding error from alsactl restore */
+		state = substream->runtime->state;
+	}
+	switch (state) {
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 		break;
-- 
2.39.5 (Apple Git-154)

