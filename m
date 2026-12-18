Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556552;
	b=tXfQvo2UzuBaOPKarIKc8jC++rnmAI9v1OvslzqmdjnHd23Xor2Ryh8/N7wzM/IDMEOn
	 61B3Ia8Ik7rY06yvF5QCf8FKMNlfn6vY1gV8c1g6Wf7NujVUm0B6WrnaAhrgL7/R2tSJf
	 19KVmLlc8b7TsDpDtqtANleGpcWY0ORMPZWMePlcHRjhdFNnvJEacNm/LPVAAjcoPuKgv
	 Eo/AzJQycFvml0BWK4QbhHIftCFnmUlTMyH/lk+TKbeHgDofxfLyqQN98Pm/uXcMr5/rs
	 WVgMrm46LT24J8yCAwYHZGwVuz5F2AoTfu/0CgVRDTRT1H43esJ8JaVT3IGZPVCAZSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
	b=atMME3Ky5DGIpLYlgwpbUC9wgZXjpnl1/Hrr2eei4e8yC+f9r7tXP06O05JOz1fj0hpa
	 h3vNEyVYhvvdqzoBKhOHyXr3/TlXKga6iv69LWCrzXoupmlveYGdD+7TOcng5fqdbK6f9
	 7pXwgV7gLZHwC20xq2HTTMWokib4En7R54YklvqXe1ItzNrnftdcXiW91Hcp40iJLsl6n
	 F7RBh2N3uIlYuRPhyHHEMTRUFDEHoxCot5rZxQL9eu2qsD6zERFzN6GPFlKTbLt+TouiB
	 RQM1SsVf5/4yRR+bv/PoKK+GnNiRJRSOAxlWf41TOgtpRwQp484FAid+I79BYeE1hNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xg/W095M";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4FE606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 01:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg/W095M
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3885178eec.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 17:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556547; x=1798161347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=xg/W095M/XGGqWvQD2bc5ZsoZz2dekHQZ/TW+RYnijjmBE6xCdv+GPCTiuY6FjTp2p
         YNyO+bP27xYwRznoWhilY/PZ4Ch1bp+jGacOK5qFcctnRwo7qJ+aF+L8qe1nzzPwe5mp
         smgEoS5nCf38DFtyS+ZJEivmQ0fRTsWtjIDuinzWwgKsA9CqgqmtHV6AJNLAViqMK2Ki
         zO3272T9CwN+e+jC/gx8lYVDnwnrgRB3aVgxHwoFjxzl/xN9Cam5k6wWEtIFkUFVatZe
         +/g4eeUh0iM7Fn2VpIixDmHnvyQqnCYS2LxF+CpylU6ADdmo6l+Rd7ijeQDd+pJSc+u1
         cgww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556547; x=1798161347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=zQDp5dsU4Q8KHDsBFCepe2OJMcaodyV30ti++n3XBPqUpH4aLbX3pfHPR72VCyWi53
         kXh3LgFoxBmYMUKM0iytPyaooy9u4wvmQ6pNsTZuw+wGH0gH9337cGnMXn698iklM46U
         W4msNDn3CXuYGrgYaLv166fydM6oLDmKzcZbOxMeJfY2D2k7QRgkJ9FEJ9iyBC961+ek
         csUJBRNm9YYT7g4drMtNaC8L+OenpO0n9S7LE4fQ8mzAUhtDW4ZGDQoyb/70k1n847t/
         paDcyiba6SxwH+69XArCMkA+Ftl0tu3SYM4nXqyvBaZfUViQmmKKNOSXsnHCPHdbBkV1
         Hn4w==
X-Forwarded-Encrypted: i=1; AL+hErEiMOO1fx1IbGUrEQlGsKN+lXinm3X4BMrNWyQRQe3Mpgka6L0kXa3UBe6yDI9708K4KtMb6g2x9PWREQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWKeRVrG+JmXDe83yy1ZGFE22CBXYxjitI1rL9SOW6XedwqjNZ
	3Tq4v7oHIqcqZT5LZaRUu0GgfGzwErIQeQ6gpM8MMX9KScGV1mUTm4aW
X-Gm-Gg: AZFdTZeinuWSRe/KEc0sOyp73V4VTSxWPYw46hsTt3y7X2k47svI9JdTDkbIWQCFrLu
	Fl4vzrdrny6Y4Oy0v1beBkOuJFrCpZHOh8hWXWfyTWXmuHSr35nY6JYpAN9vlPmDsX1cpKhhPgB
	wtyLw/EuD1X3enKXUFUnq4d+tJiRhnMKo0VetOzTZ6dc0V6iVKVhgAcQ2aUyB23Gcb4jg8cPUMS
	9YUze76tORokWHeUXsnUTGQ5IK+U9ZdNdQi9vmFu2oiwOLA94sCBx8+EFyj382hJY95t6v46pSc
	AZiLwUNRLhpshDiKNZ9sFNojPU2GY6cDRaJ79hXV1Ey81cndrzl9pLBdFMiUSYLr7A6GKkzzOAk
	1IH4YUWxb44Xf9NkjncJEUJIwhBfTvOC6Ep9ijv0cLbFbD5z00MyRX29YOqzZJX7U5DSAoTCoyA
	mtq7xUkRIM5MMYYTK/q/Q2fVnQkixRjoZWqJwCsBGkigP29E/EFnsEV+QHCHsrhXpIfgDCxs4Bm
	4M+jxrtP9irHhtxqr7ELh7TlUXrzBacMhbk//YnsTa0XGCsagibJ8fU/ikX1oCq98djyyPHSGJy
	OsZr3lGdBNaxRDbPiGtjOnnmlTujenritpUg20wUAa3LYasdw7TJDiovLOOCU6/Re8KaDj/Vfk9
	YDmilp0XHApJsAssulABqpBlBMTR54vVNsxxjae6idQBxrwMLGotqbVUzQDU6Ag==
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr5244462eec.10.1797556547140;
        Thu, 17 Dec 2026 17:15:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:46 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/2] ALSA: pcmtest: Support mmap access
Date: Fri, 18 Dec 2026 10:15:14 +0900
Message-ID: <20261218011515.3088155-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

The pcmtest driver allocates its buffer with the managed buffer
helpers, which the PCM core can map, and its prepare callback already
handles SNDRV_PCM_ACCESS_MMAP_NONINTERLEAVED. But it doesn't set
SNDRV_PCM_INFO_MMAP, so the mmap access types are never offered and
tests on this driver can't reach the PCM core paths for mapped
buffers. Sound servers such as PulseAudio use these access types.

Set SNDRV_PCM_INFO_MMAP so that the interleaved and non-interleaved
mmap access types are available, and update the documentation.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 Documentation/sound/cards/pcmtest.rst | 2 +-
 sound/drivers/pcmtest.c               | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/sound/cards/pcmtest.rst b/Documentation/sound/cards/pcmtest.rst
index 351f1123b8e71..a31e7b08a92e7 100644
--- a/Documentation/sound/cards/pcmtest.rst
+++ b/Documentation/sound/cards/pcmtest.rst
@@ -20,7 +20,7 @@ At this moment the driver can do the following things:
 	* Report wrong change results from a mixer control
 
 It supports up to 8 substreams and 4 channels. Also it supports both interleaved and
-non-interleaved access modes.
+non-interleaved access modes, with read/write and with mmap.
 
 Also, this driver can check the playback stream for containing the predefined pattern,
 which is used in the corresponding selftest (alsa/test-pcmtest-driver.c) to check the PCM
diff --git a/sound/drivers/pcmtest.c b/sound/drivers/pcmtest.c
index 98685e6158cc0..75f03d71f8866 100644
--- a/sound/drivers/pcmtest.c
+++ b/sound/drivers/pcmtest.c
@@ -14,7 +14,7 @@
  *	- Inject delays into the playback and capturing processes. See 'inject_delay' parameter.
  *	- Inject errors during the PCM callbacks.
  *	- Register custom RESET ioctl and notify when it is called through the debugfs entry
- *	- Work in interleaved and non-interleaved modes
+ *	- Work in interleaved and non-interleaved modes, with read/write and mmap access
  *	- Support up to 8 substreams
  *	- Support up to 4 channels
  *	- Support framerates from 8 kHz to 48 kHz
@@ -147,6 +147,7 @@ static struct snd_pcm_hardware snd_pcmtst_hw __ro_after_init = {
 	.info = (SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_NONINTERLEAVED |
+		 SNDRV_PCM_INFO_MMAP |
 		 SNDRV_PCM_INFO_MMAP_VALID |
 		 SNDRV_PCM_INFO_PAUSE),
 	.formats =		SNDRV_PCM_FMTBIT_U8 | SNDRV_PCM_FMTBIT_S16_LE,
-- 
2.43.0

