Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751298;
	b=eNgiAVfAnPZ/lGbCoBZzCqLMSA6TxegR898KcVRrFq84Nfyz2D6+9ZCpv+WKdZ7kJw5A
	 hDWzSp3mAF9G2kSmC6RviFlv1EyGzIZL6DX1lvw4QBIQ+wZG2LSTFb7Fp6gobPk5/3kdz
	 kpktWlnH1+9ekfVTDGtJkKtOsCzGD2EyIwxgLAmK0CqL/eS0vJLzY1AF5rL1OOozP9YVJ
	 F2TJWH/vuaeTACwThAZ7Yfj/Gky5VKBypLTevWuFbED6+nglcr3lullILPZj0jtdlVw3G
	 qTSA8KfKsuClCUV5/tZnaRnsBj8ELBBc62Ye8KDWzTbIlmGcqiCLA8RyxtLGJPNg1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751298;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=STqIycbtb5LvUIVRxxMOa/oFkh3r7083xiYbbdbxgSA=;
	b=srkLFj+YjnrkX/Ox4qGJEhlkWA3fWW5wyYfxXgA3gv72fDXve5DPQLnBWAd6eAF/ycdx
	 Q8z8QLN+914ERYd8LUSkBxJTpsQ4wKqU4gf4tLHJRh9wwHnhtzdDo5HwDhpgd7G1BHA29
	 JNtUpg7SYuHeDdeZxnxzCEgS1536unFKXOzQrvYLfpR9wJgFfSCTDBgcAeOmyA+Y5K5oa
	 Sq1sppVDrxSnTliBYVxeqC4TVceMXrxDC4+Tb7zot33j/VYKViZlTuFSrZNt80jJjtAXW
	 d65sbZJF7s7wGT5I1jfVBa1LaHV2tKc3X4zaOFvbHsq4HUvF32qKR4A5V+00duUw/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="fXvXp/jF";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9608F606A31D;
	Tue,  8 Dec 2026 17:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9608F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=fXvXp/jF
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jkR1S67gTzMm3w;
	Tue, 08 Dec 2026 18:34:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796751292;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=STqIycbtb5LvUIVRxxMOa/oFkh3r7083xiYbbdbxgSA=;
	b=fXvXp/jFOGAfHnDmnSuFYgL1xu+3/oIrZomZmO4Dcgrs5kceZDZuMAMkijAP+BuOBkpAaA
	9CyPn4O0CropKsF62fUAojjyi7NTEBz50JTIzwkmxm/41cGNQsYDXpzmBGgxvWz2YJ9BYL
	7nNKKq+R7qTIoFS6WIEOsHc9lnsCcJR87gW5idkalzCgajJrrlQcwNG6HPFencafPBQNil
	zI5LycyWdSZ0BqzYIE4jQnW42STlPcjGfPjUwFpFJk6YR1G326ujK9r1xkJlIfweVrX2KB
	QHslTDwgC7sZIaPqe6XeEoR6yyxCXU7JkIbl8CYWACeH/8DIuxx4KOslRPZv0w==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: remove needless comparison
Date: Tue,  8 Dec 2026 18:34:16 +0100
Message-ID: <20261208173416.2310023-2-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-META: rxk5kf6tucpng9qr4564e11g5scpd43j
X-MBO-RS-ID: 6d78a4627e7035e1f8b

Reported by coccicheck.

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 sound/usb/pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index 4d35c3e421..a01ea5575f 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -883,7 +883,7 @@ static int hw_rule_rate(struct snd_pcm_hw_params *params,
 		}
 
 		r = snd_usb_endpoint_get_clock_rate(chip, fp->clock);
-		if (r > 0) {
+		if (r) {
 			if (!snd_interval_test(it, r))
 				continue;
 			rmin = min(rmin, r);
-- 
2.56.0

