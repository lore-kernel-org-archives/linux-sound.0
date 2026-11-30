Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042162;
	b=z+U6nToW4IWP0XGN+crFMUp9KITdZhNbkVr4rGidq2nd9y3eWkOvyGp+y8UWFcAeci4a
	 b3Wbkr8X0tb5bHEOyI1NU8lPQX96xTh/kbsb/c/3CMhSiANdEthnlT72RHdWI8/MR74Vy
	 s5euUsfLiLr2bMqaFUBXR5Z7VPzoMlPB96MfChZpDcccG7iW72zjO34fKp3xK2+h2Y/v0
	 ZGfdCn9M0PYwu0xp3g3607BeqtPpGbqxJWsm+wR4jXkeBz5gEsbMPCuZGOzwf2v3sxbbd
	 1rE3XAb9QT1AWQcUYAcBLJLaYdId0Rrw50wMFubiuro8OLN5ulgo7iY2S+nRV2gT3Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
	b=NnTp759OxVa+OHMZ87DRH0kN2a3076fzEGk2cwiBjRNBljL6r8E2DP0W2ykD/TYNjl3J
	 AW5vBZvcXIOvrxfM7gDcqt/pwNEM87RsP8GzAQwPOv9p50+r1MuQQeYlehvncZzU/RUcs
	 CoakOHet5mnFKvM0exoEfULQftkuYvYPPVUuslJ4CnWylBP7cQuVr/IwNnrnWslb9rz4z
	 9daOPCEWv0VG0qY/rn5nO7rOWHyH6u0fmUi4YjY/wOWsCIYBuxvh/vruP+wGIWYAPJqYW
	 AI3P5bv1oYJ8Z0pPrw0hTdMN+g31Ns1AeuPnStQ5s8+GdxWI8JQLDZRzV3WmtAuQ/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ap1EusYU;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B92606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B92606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ap1EusYU
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so3153695eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 04:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042161; x=1796646961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=Ap1EusYUQLIh1qvQdXMM9Vx8FSD+0Dz49wlHdfXcxqglNwrx8BpQwfOho9VNMD7NrI
         WTQgT/KyhRQZTivLJg+a/dPhuhvXnrYB4lem0zkOIRnMNZd3kg6Gu7lr5pxiSwKOWjZk
         WNhTDjivRH7g/ttI7Ibo+2EGN6B2w+7JYGxYMrCwzH/1Vytl36J/eXnCvh4sG0Bxd8G2
         zOjqCiVwTU1dhuEf3wk/8kS56wQm2qtbZkd/TfaiP1Tftofimd05d9rDyesfSz/+FCze
         2s0tqtOCupfT1wsnC82UEsH/8BQy3H5nURCN+6SV/51dtXHdk/Y8SW9+EEevXhKDOkZ6
         bWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042161; x=1796646961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=Ur1GgrnRETVvNF7evY5uUatxtnga0AH8NMVD3NwWG95TtBin41ijbBgIznR+KA1zE2
         sqPq/gVgvWUlpQqyBgSGlajtG5xh5P6eN09DBYhBglAHbAdy67zfQuXJh+5kaQ63SE2b
         JS96eMf019nVPvJBgJzdwfWDsRgmrBFfRLKJEhhG/pzcjY4xtu315iqqvH6n+Ivw9WUa
         MKuIJ+QqCNwojmDWZpHPlhjnv+V/VACkY6VBDkhoZ75Qu3KYutK4mFY+DU4w8s0CVqYb
         Mxq3ahd1rKvBU0qTps0nXWKq2CD6YAKtiegBXbP3cZirTN2mrKQ3R1Hsn7j/StOlyC4S
         4tlA==
X-Forwarded-Encrypted: i=1; AL+hErHnoAgwSCEf/IEKYpkBTbOl1b+our6IzKmmZliy8homl1lw7crUXkE5dgq3cKOJ5FD/OdsxbnkDVbR97A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9olINvoSeC4x5DRroXOyWKb3VodbsBD2eflu8IQCjQc2e4EuxO
	9oNNYN1CUyXlaecOm9+28pOwEYtY2YLjmhj0IcL+eF7jivxrDG/SWQ68
X-Gm-Gg: AZFdTZc2FIapIK6PIcD4Skux8H6zp9lfr3znjPB7ARD5QO7R/0ShsTFcY021YJrmnIq
	TWgapv1bMrjZZqudF/zxknNmFR5h7YlpoaY1R9IV0mVZOIaJkVnK/IcMkmOjoCtMen5aokDrucg
	t1AIMt7cubmqJ6rhz9lJRcUms+vr0Gn9TruL/+L5to+3WweGGQJbh7n25NkQPrOWjhxsy41CvA+
	bOKQaTUfyCMAVSUEvpqRV79rS6xaT+VSvddswWHrtM32c/KnkgxWEnUWZRW0jaceQqJdKvHg9eh
	qPXYwg1mKX3TMJy/p3FQkFTIWfVkCXU8u5l9h4VOfwhhjW+ZNOdQZi8fBcUGqzJ9hUVyQsA0oF7
	KcLLylFcURgfLVZoCla6xwfnntGlqv0M/NJZDpCbK2Q9Y80Q4fbnbsyuwIIclOInQWW5FBxNEkh
	4dqjv9koqDpbqZF3xLdO02EnyI1MKsY8jcIjnafunEA0fKxtjjszybMVDTQcsxM1vgJ9mIuUwGS
	/bvPZUuOzkvyKXfElnsHcTfiUNJCvCC18Bg/CPkKGzSR4A7hucEkDtin5xkOASm9MYBMXrdBd3U
	W2BlCn/obJRKUJSBqcCQfDMu1Rp7aZ9e4D1n5gib6zOXP0wYwA==
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr32681715eec.40.1796042160516;
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm105057617eec.6.2026.11.30.04.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz,
	johannes@sipsolutions.net
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Mon, 30 Nov 2026 12:34:45 +0000
Message-ID: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

aoa_snd_device_new() returns -ENOMEM when aoa_get_card()
returns NULL.

This is misleading because the failure indicates that no ALSA
card is available, not that memory allocation failed.

Return -ENODEV instead to report the missing device correctly.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/aoa/core/alsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/aoa/core/alsa.c b/sound/aoa/core/alsa.c
index aad7dfe089c7..bc7e576ab279 100644
--- a/sound/aoa/core/alsa.c
+++ b/sound/aoa/core/alsa.c
@@ -64,7 +64,8 @@ int aoa_snd_device_new(enum snd_device_type type,
 	struct snd_card *card = aoa_get_card();
 	int err;
 
-	if (!card) return -ENOMEM;
+	if (!card)
+		return -ENODEV;
 
 	err = snd_device_new(card, type, device_data, ops);
 	if (err) {
-- 
2.55.0

