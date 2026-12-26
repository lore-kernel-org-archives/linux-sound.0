Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313587;
	b=Pwmj93Oz4XsPZIYokuX685i2d5gAqGNOCG8AaJdApNNyqmgDh7iknEljhVj+M4kuQf3I
	 loD/xt4It+ZGpZXSCAmXNwJQmX5d4++9+HFUM4sh5N1xll+aOnldiAN8LmX79Dy1fJDgF
	 gCQiIuxnl0N6/aI6b83LnE2i9c6WemPT1vyT3s4IZsgpCn3qBYFrIS0c41ouseULlwBwr
	 kd2LuG89pVxLf6Z8DHeKotZ8WQx+BiQQr2CZKP0N3aBFT6qYLDPBShbG2s5H/xFhxuLXH
	 Knfta14NmFwEJOHg6YWzw4FHamDepl09B4BOqfWmW9M7s8+b1asQnu5cnk+vxKFfz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
	b=NMV7YI41hiiT9LK7Kr8ud9s8mq/Fs39RMuCnqI8wXV9YCcSr5CSdbM9A5JwscV6EXeVo
	 C6XENr0vVXGaD/DoPjx5BxUmL4dHSJmEDqTt3cHqDaG37Rwakp15ALPkJd+cR3+Nzq9lk
	 G6JnV0WyZCUJTUn/jsa5MmND4vaFkOc+6T5ZVezBptBbBEbUkLOTFAmFbyLfcqxohlVoz
	 LxR9pEuf2t277u9asIkuN1BZbp+KHQDtWmhSgUP3EUc2WAMX/4zVmLRChuBhTF70LL8LR
	 uT2sE7rXIRWk+9wypqJNyWJq+p1x85Gz+u8hDuar4XnIy9FDJxoGpiyfHtIxhQwSpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ8iW4oK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AAC606A324
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AAC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ8iW4oK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so3477647f8f.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313585; x=1798918385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
        b=oZ8iW4oKSuYd02+0UPQOjio7mDxzy0y0AMZkEg7vWd91nFXBLC6EWUF2ssJkc69qcN
         RYZ2k4nUUPBpSloFwHrPSvQZm1wT+vPwqnqHbgA110gqRaE5edgbeQ7ZdDytSbZEvdI3
         57+aV5Tk7QBGxH12mt5iaxgYlvD113jafY3tdXPuJg5f7/oVeWQAf58xcR9r37XT+8zx
         X5lI46WvJ6DrkDBHtyXKpv+fOqm9saEXIzJ/AcCrPMiJqz2KrwFu3cXf4p3HCP8Q+jmy
         xkQP8EO1zWkLbxAaXc8XTkxnaeSMhetGRbt5NLRfLdDnn0RXTlJRzsewByojvJ+bmuim
         qt9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313585; x=1798918385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
        b=SRhr24R4hd3OYTgws3ZnCVuxFCXTLdFrX+VjEt7adCrumeJJdpFgq635JX9iOI3wMl
         wJ7BT9Lb6qCPMKlOe90O7GIOZ6HHSBENypqb6JiOI4OByvcBznMxCMHwU4G4ytUIyQuj
         FECGnquIvTX7oq6BtxCXAOR8ChTHm3Lc52OJX51QLZtVs6ur9kjdbnwd3hVr8CIfV8oA
         FEw8HrbQklO7Vu/x6enP+SUQKGDr2010rlrVSyYlHz59DeQdqeHBrJzJEDq76ysOP2Oj
         L14OXNV+7jBewyJv/F87GHWnnN4vfdxv8sJyyAnX8ERn5ZQ7ztKpCl9NlTp4gpxwiXXR
         a/uA==
X-Forwarded-Encrypted: i=1; AL+hErHy5W/YLH71OOKXLXK5FXani934ndtT1X+0cmJZnHn2RGVD9o0Ir9tSLjysjQobQwHyYFD85TNEziPfnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxPhUxnXAtuCuP5MpyU6ZPSt/f3K9Xn01oSkhTAqpqnzufT/lO
	kLSa0Avx1pUWgKhRCdP5PL2JO1kpNjqMrUw8p4+xBQFdeL/Os6CcCAdb
X-Gm-Gg: AZFdTZciDRiw8XaHuoUSoXtApBln/H8FQWnljI2zhJ1Juh/6y9VKbnEadjC0sVaL83X
	lF2lJl60i3hE5LZcXtsb+jiespH1tZIdRIu5vsOjp3DoLsJERbVvt3yafdu4HU2QonKZ+QNG0RX
	1DdodV4q5UrbCHtEkZpiHvJ01eXJJdFFhEjlcMAULB3NJqt17Zbts6aa7JeGnrwvmo9+mRhn4BT
	8nIneJqOKymVNGFw3cfis3Qwso8xt5HkIBSTbZ3Dsp4QblUZ2mwGgFRi78R9tGZY6FutEowqhEG
	Y8nylSk0gQw3FRBv30IrMty0I6irgz3vX/nyFZ8UhBEovqlTCvPwasgApNcgaKr5feSBejng+Q5
	eu66GVdLK9O6HyLJcS//0nDP7NmnyOUbhShIlun1R8Zaa0SttX165f92ZUVbNkOHL3AF8nA1ihM
	e06FsHkcwj8KQC/RHLmB+rrDk8259uONQNs5260vdF/qBDfAJm5pW3WcqvubKiXOWATqv+osBsO
	Ekh5PcVL3lPcDQaSu2WeKa2iErspsavUe9752GAxRCpuMpHsLHa4Jua3hyzNu4ehfes0ZIixQaF
	ftb8oVutYoykbOhUs7srfD8V3jwbybZJPffawIHsQKdSp1ffsYDbwDGHOCYhgMy+fBwf+eRPjKa
	D+dx8IpOu89pZnXKRjsy5oIgEw0SkfaDsibCP
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr14523376f8f.3.1798313584936;
        Sat, 26 Dec 2026 11:33:04 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:03 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v18 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 20:31:17 +0100
Message-ID: <20261226193124.1454905-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index a5bf68f3efd30099262bffd673e866eca490d270..e1014470b941e1cfba0c0407beb87e496e4bee50 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 
