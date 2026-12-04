Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370642;
	b=Mg0XqutcsZRPGAV6397bGGGNbB7KTWWA1D/5TXSuxCNQ4scaVV9nwnxfL+ucig3MFe1+
	 DJWM1lfdeKSi4ejhH2RxIIrtyb+Q4++eGH7hkeMOSNYcbICwZR4TxXm44miY0/EHQHI7a
	 aI+BxUZUIs8G3MmaUSpNv7EG0gcNi2xHT/Hismgp/uYKRhRkCEpEZB3MFaavnoky2BljQ
	 C6BS46zX0ajiq7X9i/1vEM9Z6NS3oqwOv9I/pRhrUhJpOm9end+uNhMkHgo9ke+rwVbDZ
	 BZMofFEYnSzMthJuevQKMOVNsONx467OGzjcIqocpMzbnsRz4xrsEFHEwKezwmsJCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
	b=PinAPUDhES15a1iKqCadT93SlXYH3MYZ4eeZ8pYg0VrU2wpCYkoUN83x8SIsgmRfPXlD
	 Y+DRAVfxYUZkuYJ6JfA8whlLjUkKRo+ZRhLzl4saxWEl9WWNMMsgCz8evGl9cYf2kKuj3
	 /LsZSRKvtsokuqiB4uXX+OjTtOlC6JgMhwVWX7ED8h2ppKMAJLv+ptv6Jp+RPYACy2J/q
	 vl6KpNpj1/HPdVkcOrJGvB71eEQQr/6LSPmBYPNSQ0g3hJZZL+Fs85Le/LxSIS5x/N0q+
	 MYNJOQmlusvC//p3+gIaNY2NyJbOJBtbr7NRYlUjlB2X2rKIVsJRthPHyJhsJWse/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyR0Qqaj;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFD5606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 07:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFD5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyR0Qqaj
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso768547eec.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 23:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370641; x=1796975441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
        b=uyR0QqajeMDMFvIBXMAm6LTgFm2MXH30q6M2FTLDOIuMxPoRAtxVXSHKvtZ6A+RmFk
         SvylJAQrqScmr/pFsREh//P4YzesswK431m9u3vgWY9h83MWGLS3tx2rjMUIn+xvML0U
         8WsrjWDUbSIj1+DcZjlhqTxvBnpuWKBOnN4xGFWuqTY0GvY5oTq0kl/SQX37T0jx5ue6
         /pJazIyzEXHVI4VIAJK0DTgHcDpeRAm0JFAaDGgSejG0RiZb6VSSXglaBZNGg0Lsed5z
         IwMuop1uXrKjBLvj/32pAW29OAuZg5zx2TwBOMMYQtvNl6HwRZP/OotQi6YSE58GczJe
         yN3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370641; x=1796975441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
        b=JQBVq4Fy1Yk//dItbNRXrH410/CqZsBvwdL6MLouNSh3G8G/x56BBkIHQwEzwEFaO9
         3JcNXaROjvroLAe4uw8gSCH4zN5OpoekGnqAB9OB+QI71Gs886k8nRPEPxFzEZjzUTex
         bV+mKBNa2NRoa6i5SQhtRjXmMAqIP9tqaQ6y3BWmeEaEfDgLJtfQF0fMhimSGWGleZ+C
         HI79D0pz2nP0h5bPQWFb69z+VC7nlkATxQW5u0uMGyjkM1aA7CdjNP9zeYPb3QZHUxXz
         74BY+j0OtBCV8TOrBqNTHD+RMy2x3QxkcHVkc5SeUex8DzG6C/XJGMJh5oxE/NFk8/Fe
         3rrQ==
X-Gm-Message-State: APuU4Z/Ui/rAZAtl2erLrR+ElzaJoCYcAKSjYNU2cv9opSncu6ZzAStO
	sFnqPMROnkR/738rrXArlHkn4WY38aSGr5E2EO6Aag07SR8IytJmPDWm
X-Gm-Gg: AZFdTZeAOvx5QQO0zgqcahl6L5yWet6AkIbBrajIKp5RPWvvZvpDjcckJ26jsihaKAg
	f6eitSVaS6t8yI4WaqCY+IfQTA9g6ccr+owPjnnolRsjP4ttd6eiGJUivOhEkTCNwpNxHmr5bUR
	sWg+No+k1CuPvH8cDXbqBJnzlhdDR7X0p5cvWSDZBHxoNEgS2EEGjqWkmZacum/3MTigbJzEfCU
	pqap70Y8+1RMjmnhfqsOkrrP3vzTRjaqQomJ2X/S3JOBRtlMsWTvTkAKaqwbhlXkvw2OiGZxULJ
	x/oq5hchPw74go2VweP3tFbE84Upol6cWBnFeOyML+6bsNn5Upp6QWmKX4YpCRJCz1GF/6WF8Na
	iu7lhevwkaIO7X6qAwV5aoxXC+DfNrhAW95p+0JVWqlmxMJcYnLnUfk2ErrNXcyn2SB81r38HM/
	XOZJptdfeqXFMK+YD/Ti7lNWy3KA3wGCbEnHkYmCABBuXsypVgZcInsiXq69oKlb9Wj5lbBW0LS
	W2tHPo4buMZQBLJLmy3GJK3KI9ahPATgqz2VK8W9Tj1A3tsqC/Td+WzR03ltrJvOrazxybENi2n
	+ZC6qTgBthV3NKYDldZDO3RDDITEJxh01lvoKWwstvlkcKUwghmi
X-Received: by 2002:a05:693c:41d6:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-387521e1bbamr1377925eec.38.1796370640834;
        Thu, 03 Dec 2026 23:50:40 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm7402992eec.7.2026.12.03.23.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:50:40 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Reset jack_detect on failure
Date: Fri,  4 Dec 2026 07:49:22 +0000
Message-ID: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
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

Reset jack_detect to 0 when enabling jack
detection fails.

This allows a later call to try enabling
jack detection again.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/common/jack.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
index 6b8aa1a6c008..9fda0bdd97e9 100644
--- a/sound/hda/common/jack.c
+++ b/sound/hda/common/jack.c
@@ -364,8 +364,10 @@ snd_hda_jack_detect_enable_callback_mst(struct hda_codec *codec, hda_nid_t nid,
 	err = snd_hda_codec_write_cache(codec, nid, 0,
 					 AC_VERB_SET_UNSOLICITED_ENABLE,
 					 AC_USRSP_EN | jack->tag);
-	if (err < 0)
+	if (err < 0) {
+		jack->jack_detect = 0;
 		return ERR_PTR(err);
+	}
 	return callback;
 }
 EXPORT_SYMBOL_GPL(snd_hda_jack_detect_enable_callback_mst);
-- 
2.55.0

