Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057117;
	b=GNk1XKGlCRl+7w6fetnV45fjesOBYJUh67oV8h3g2Ct9mbw0uDJO/Ea/kDcfRv4tfw5A
	 nT3339C0YJLnX9pAK37lk+Q4fQ/9kqUnlV7iYMeWucldO7M2w1pjNvPFYfWANRWeJ11bJ
	 cxBp4dkfyNB//vDGYkfKMCyeUDHNXxR9AxUL5UNIROKaxtg7hEVl1GE5RW6V1+s5pdEKn
	 1Fdj7P0x9nHmWwfa2bgk+l0aHgerB17Dt+naa6Rk+JelpGF4TyAIBtxHQiIEnia/4IaSd
	 Al8xS8JDfMdyhKiKSBBHq/N5SAxD7vYV851fSds4oP4UnNPDCCTLfLxIjsdhoQQx/mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
	b=D6hnlxvhe4whLH/M5VK2qXnmWD9mLUO0HB2UZ4V72R04KVsarUXp+k4HFKX5NPrjS3o8
	 degjigJA26Jd9EinQf3qkV3Y4rISYxgB7KGRukyMOBRebZROK4YETOMPgX/ZSpoYNfT/d
	 LuuoHmPaLAVe+6njAdN8lzSswsZ9ZS1ytTPgOoXta/ymOHLXb3QQvcX6byBKVM+Xzn81n
	 qjwOYHUar990mGD+kVbQJnjXSJPn8UrU1w7RrU3GEpyyrgENb1Y0NAeINIleA8W7rMImL
	 ZqC8YAACNu4a/HPbLKQTiMz3BNyH2a7dFS0iwjVF/DXCxxZlSiF6fXgsbj3pnlK3XMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=th78KfHv;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462B9606A339
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462B9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=th78KfHv
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so5328843fac.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057116; x=1796661916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=th78KfHv2w0RoQF9Hxw51hI4fIk8DJms3n6FJvPOskZCm1VisGmG7Lyz+BK3QXP/f/
         UTq5xj9xUXs9kqmEnCjiQr38jUkf0XIOW7hqFwwybJOO7qk76MmqKj78wbc/oqRzFvtq
         MJcxy8bD007Q6ySQMSbFxTv22fTVDbzftbptDtc797JJFCryZ3ONw5pvd7CAYFQEUd0v
         l+pjSUBD6RGX2YS60PqgmjcHsEnTWVXbMpXvTa6yOuYBXDU2BaWUsISgcimahfLefMQH
         9GwkmN0l2mO0tM7drzpMdHDmeboeGaNzgRLLCPdfoq8+g8WN0FtnLdMU9aGsZnN9MhIg
         PXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057116; x=1796661916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=DrvBvzNC9JzxepzLCMi+m4fW/xzGdJdYFlYs7Ck9DZj/yCl3NDfH3XXqg7nyNJj/lF
         mRH2l7CuTrkxH3dio11YjCHdposLBQyFN4HcQP6dsSNAyF1jG8JHkLCwCGwAE2R+r9EW
         fZIbqXAvhEzbJJVo7YAwWPjMKR7ABFc9I5mEMcGLiAVKWXMA3JTE9LNDbP6uZqe7wz/2
         VlbyFMuS57TZYbPN56WjJoAgTn++F37YqDDG04M2Ssn97pbamvbdTPIxMwjsno3lOcPn
         WOfk0RtiCKo7I3geSEtEwYNb8Eq/rdczEdsQbStggQWNDjLo6v2GFB9NZtMcNj3M3z06
         qIOg==
X-Forwarded-Encrypted: i=1; AL+hErG41LCfohCzJVvM8VFkaORsEFpmlj5IJHCCGRS10dEAdfGl2LpSIJCVJQJaOlY+57yNZHKcgrYES5odjg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WvWJqMOmxpK95Dv+kwUmsAE+B8+V5Quo4NSY2/Em61dBjTwpl
	jBCGAUhfOExnpycawiLa9GSg0toA6SDn9zZQy3CZRSbNko2N6W8aOH/O8wiVPXIp
X-Gm-Gg: AZFdTZfS/RPhtXD21j2I8LQEoN3ogYsyX/nU784+ezAkL1wOiHB1EqYMF7CAotkP4Ys
	r2d7Kh0UcdIPQOP1Y89lvSstebUH+Y5d+8E56HSQxdJiHiQavZl/9DCZWPJrJsXTeBb2pNwnHRc
	5wF2VDsYa747E/jsd1YKbKZ1Tz9djHkpiGCoDWum8DOxcHfORoL0jGP4/gcVpyjxHZK+uEd4VTZ
	9oCQk5syluXAfr460kgmnriKUsFXJxCbt81zQ8wCpDiHm1W0avpwMVWfP86crqp+d6RE105Zpdr
	lZryRkcGvAWaLYGgO3wUPNdxjPxpZH/l4IQNV1HgWENeIcEZ6ZmNFDl6bOdQvvszkvgOiLScP3T
	iBgZjaLOuqTU1t6BjSwITsrNQKguaRaPUnOWvF5220DClv1YVzxgHT6MSN62fco2nmnhImxkGgb
	eJwFIYUIbTsZM0VFCuinN95Jd5ya80k49mkSyrCEJ4SPV7EPhCd9dfEVqCwgDYRfV9GovWFAWNB
	IUqSbvmXy9lgHqK2e6sVXEFmVX+QdrbUUX9OeTEMoJ9OZmlvY0QRcHYROHCNctf4Uv4oKuPDfUi
	KgYt9DgWqmYjIURctnkrTDKx0s8157lXovGS9ZzzMJ8vjA==
X-Received: by 2002:a05:6870:55cf:b0:48f:e0f6:bd64 with SMTP id 586e51a60fabf-4bc871c5929mr30005833fac.53.1796057115954;
        Mon, 30 Nov 2026 08:45:15 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:15 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 11/21] ALSA: mixer_audient: Add integer range checks
Date: Mon, 30 Nov 2026 10:44:18 -0600
Message-ID: <20261130164428.2930348-12-mrwillporter@gmail.com>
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

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

