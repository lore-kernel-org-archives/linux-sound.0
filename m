Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911596;
	b=dw9MDCv6Xjo27ND+oEWeKau/bHC7fPDsi4vSCKoOa3yNg788Irx5aRUoOGsZODa0ZQq5
	 IDlAa1y/SFZT5e/4GwOuiV+IzetyYORqwNbjs7iUeOVFmp1blSx6Vhj4ciGMZf2n28UaW
	 +HS/Bj6jduHfe3JN/+kzRlnDsE92IBF2+CTNeW3FeZw2EDQ4/jyKsPA+hA8ZFsYswG/dg
	 AmeTV5aZH5hkLUhCLgBVp87Uz3kOxccjvxmZEPqv4/ICcCo8+yyvpP33+G+6KZDk+433N
	 yk6Q3nueX9eb7YkUAAC50bCZBLKF/qnGJhWzpa6wjKRmQrtkA8W2c6R7E2ilGCprI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
	b=ef9pkufQhe+xKJtNLa0rJMLU5Uc0WrBH92CP3RAXtVhWVfzIEhJBfwzBMGGtyg7GtN+h
	 aATNIIYOxXSYajMExmG8o/3GPUQZsA/JAfxN2oC7Xlmh3h86lUBKTAsMb1+o230/4sgWK
	 MIAeG0+YFn1OVatZt56nhvACDSWypMP3RS8pztbiQnpUx4zqIi2ToQ7RcLZDrCqwaoLxK
	 trf0BseO1vYDupkp2ZqpTnBhoXAYuZXc0guWeYJ4+1cCDJKDs0TiGIHiag3ZBhnY62JTn
	 N+T2zvroSL4zRrUhUMfO1alC5wHm9R448tJH87MJf4cWMQzIYWBrz7h8EfP5E218omQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N6RyA/En";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F8606A32A
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 00:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1F8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6RyA/En
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so87513175e9.2
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 16:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911594; x=1796516394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=N6RyA/EnaIjGIKOru2P4iCqv5Bj4SRZKXU5Z7Wo6LgQzSaFF+7NFrm8dXOFTI7DBeb
         PHBZTH+5SMKPD28o4m+nMpb4Sv33AkGgcTZ78HfnwETa/Jwj6YTbY6TUcoP/VyOgt9V6
         vXvJdsABi1Mk4Ae/CHJ8URQL3fgxz5s3iz49wuxImp7Y54hDnq/rpwCJSBlt23UQJ2kS
         fvp1iYZUNCyR4YZkqzEtSrYv6wAM0pcwi9CvODlhSuCimuvCFhvxugboTCoT6YzDqyci
         6PHgRgQ5OpSMEV4fRJcfvawWA1/XeYDi9jPxX6X5CAq5wDhYyxEd1bZXugnZAFVOLAw0
         S45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911594; x=1796516394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=N70MmLaz6kGAMmaMztriJV03eCnRR9/eXXFPeAiI8YvQRSuUW2/nc+SxhVuEY5yY5X
         1Y2HsS13TpgvuWWX1XFnLw/BQ/F+O9TksRg8MSWiYT/qVSAesLOYU2umoWhYGUgZired
         KOCQ/iQqxF56FsJBCr26/5trfTAmAh6hwdm/Bf/15LxrIjmTQs6ai6WojGsOIv822nGS
         ouj+eslatBAIh5KkMnIZQ9L9D+hYq3kxDw0Y37CebTeqVMA3L5epAEI0WjGc/m35XKb5
         o4u1COAAMzv8qxFx3kw7BHgib/z4FxY6T5gBv32TJVrdBsLftkKePtpGfH50RkhTXWDx
         +b0g==
X-Forwarded-Encrypted: i=1; AL+hErGh0I0+o3Ipo7spzXyHvibEqhVTXLtrlp8UMyOtEWPah+H3nhVaZeOeBfFB53opfV5FAo/vgM/M10KQmg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/syexhFuR+jHOgdpqIaV3/ydqCONZMwoPRtuC30jcOfohLrYae
	uYdTBh+Pj7fQa+dv+62BhmzZMkDci1Ooz1Tly21ANh2w+sc73gjXZPg9
X-Gm-Gg: AZFdTZfvH0lAaGU7ZPl1o9uiMkydfksSQKTVKXdPZx+XL927lEgPd5VPIL6xZwZIr/y
	tqCGCFiQds1vaswL9y0MnrlKDS6aae8Ml0AoAJORc0bOTvnahRsspgdK09dB6eBp+wmOar6FVZk
	kaGS5V60Ou+NWKht+mcbeJZTJXgmDDx8TheKR+SZYrqyb/o6iX+zyVG6wqsGh9ozQbQEcaLMujR
	aNVuUy+6hXBTHYEEmnV/kqWo0zCqOjqlqpELMx75JjCgaJbvhtWSw94YUfAY87xImcswmJJv4sM
	elTA8SoJ8DwddOWkgp7hReN2OIEgQZHDbYGT9BrZyxXeEhssR4V8sLQpk7FH2n/3/F6pPYflijv
	CTiykFdPf3UFO0Z2zS062+A3ky2GGbes+0jRGzlqv36Jm2RvFeqhtW4BPuTrDbi3VXWkUQmk7vs
	mVSCxhvgA/KqPQjaGur/c4kTHQGQwNlDccMW/b3HX5GMnT8KHUEcrDsG1kk00rL1/FwXpsjudE8
	jUoiWTRTVSApZ3UHS1wTjs9ygOechGL0c21oIqJX0s5Fhqt695N+CKzRf4BPQLSyLxk1R0dbrlv
	ctW8HPN9KsA3b4AeRE/mKZAvP6CCgd1tGc1JCJ5P0SBbfesY3rwFKSllOCKjEaJpIM4R/8EE9Ww
	=
X-Received: by 2002:a05:600c:c168:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bb889238f1mr572775485e9.20.1795911594049;
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:53 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 03:19:50 +0300
Message-ID: <20261129001951.991080-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

Both q6asm_write_async() and q6asm_read() increment port->dsp_buf and
release ac->lock before calling apr_send_pkt(). If apr_send_pkt() fails
(for instance with -EAGAIN when the SMD FIFO is full), port->dsp_buf
has already advanced past the unsent period, leaving subsequent retries
permanently off by one period in the ring buffer.

apr_send_pkt() is already atomic-safe (it only takes the leaf
adev->svc.lock around rpmsg_trysend()). Keep ac->lock held across
apr_send_pkt() and advance port->dsp_buf only when the packet is
successfully queued.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..d4c1cff3f 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -1552,17 +1552,17 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 	read->seq_id = port->dsp_buf;
 	pkt->hdr.token = port->dsp_buf;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
-	else
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	} else {
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
@@ -1673,15 +1673,15 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	write->flags = wflags;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0

