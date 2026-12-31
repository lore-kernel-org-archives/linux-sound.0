Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691838;
	b=bPV9XgGYHo3C/HANCLC3pwa2EVW8l9DaiEcFeQh8TsWJSjlRfzE5hJEvhTvJuu877lYJ
	 bPjKGXLmnnLCO598yfXNf/fTOStDrSbbU/le9lUs5CgnBVHdZheqvK+Qtp38REGiLwV4m
	 GyznoqEW29MGda0UPvKmsESLTCaoepeLVKCkFBpYxnZjxDntjeNj7E0ljYU4Aj3rzGS2c
	 SZzxES87XO12JYl3IbZtq3M0XQz7d5jIj3WitJVLsq7RlM7wZWVLZWjxh7wvs9zcuIJVm
	 AG3Tqwyf86bWCevoa3lkLLXXbHnJDPNtDG1vIYVoAtWTiIkvzYElnlCkOJVP2Us83WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qoWQa+bDv/QjCfWcuGZUS0/NTzx6DBPIZjVvuQO2z88=;
	b=KNCj84g8gCRlKFDCz8fE/CfjxnPQKlvEKuzNNysBWwvV9cvwgatYA7IGAWv2DL3lK4Yc
	 PpJakBkCsJ1NgQZanAP4PqpqVw3SXIA2o7AynZbahXorLot0cNh2NDl9P9RoDg/KPykGH
	 LD5pytvL+j8fZQhXkRwzRfgvuQXiKfPtiul08TB3KEffd/d54nBU/4wEt3wnAQqq0ERN8
	 49MJhf/KeuaTs+vF247o/tlNbzmamSc7glQpPCIHAInBUing4lmT9i+sjQnLB29RaO7fQ
	 X60Zhhk49vVrFN+VR4Nl7+e4g5FSpb24ZNCd+ON0MNgVy5cUVj++pweizokKzb8CBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqgMzThN;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F6606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqgMzThN
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3359744b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691838; x=1799296638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qoWQa+bDv/QjCfWcuGZUS0/NTzx6DBPIZjVvuQO2z88=;
        b=HqgMzThNzb3gVPIy/Y2uxtk2xuXFAERuEZ0bYrRoGT/+lCHZJ485RqSEk7m3p1BKUu
         S9JRxcalLDx5xpJZ6GsT9tDWkFfi9quzlWhhd1amZe/tAyQ9ARfYT+SwtWx0KvytglVZ
         fOvKzjOIUlk5lTIgtC6CKA/OKjz9S0FW1qh7YoHhSHzQGJRB/wJFl8BZy44Snq6bIjsC
         k582oEa/FJhEfCZ2sD7TxGoanju5S0Ggt7cwi+imqfwRpXkN1eS6bJb/1e9wNFap/L5h
         b9Sk7gbPvPybcsxa4rqrwvOXOvaNwinLepjHjPLe0F0S2GyPujAiiNAC3V6NyRvnTeI6
         8BdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691838; x=1799296638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoWQa+bDv/QjCfWcuGZUS0/NTzx6DBPIZjVvuQO2z88=;
        b=Jt+PfJIykX2eTwPOSg6TlKocFhKW1JEjTiI+vUmAaB1Yhf4osimwV+8sWLMP9lJNtQ
         xf4A+F2C7BP9cSv3lpQJ9SZReDPYYeneA4nP7mCYZvHRBaI1q/ZCw/oX+Xg5pSbcX8Jr
         3+xxfnIhVollAfbRwDfL7zjfAJkUkcf4O4hQna/b3BA1sXCjkuQ4gXJ9pwWfnxGVXB43
         1yrlFGr35H6z8zYLmrqKce8j2GNYoZrl6euXbXvqHNHUnZA7Fix+9HLK6nifyKFlbjVW
         oGuFo07QPpKF98EYCwzMUM9k6QkuFqGDgpXNVddhiRFMN6FHZtMCkDtW6luw6kZrWguN
         Ow+w==
X-Gm-Message-State: AB4q+uEqLcAJcrbmxtZSVn1iE6rUJ7rtpnM0NO4bdG82h0DTnbn6H1gd
	bQ5VXHAo9lm8nTo1LjSQENRoDyTLWu+snuEwzJpCUzlhZpPOcsPcC/Ut
X-Gm-Gg: AZFdTZe4mCfN3aWzHOTOOk0haG/1o5Ak0B3mV6KkALb6cHB7eO4fnL/R+Xw40j4pWOW
	t/t16NjxVM4cGhzod0qkJmxfyvBLtzvzk4Wcnb+g4ayZTgAmfrf0bkdg5NSDV6Rd94Zvz9UER1g
	QMf9gk5E7tVkiJ++9tcZkPnLVB3TksOZmE5le2r72Fek4+hHTt49cN+NCHhecZr/GPsqch/XT/o
	bREv8Q6/xUZLBJRYI1LB8ZUyqp4CY0IBjAIpMAOrdioofxP6IyUGQuMFdRdB2kH+/c+WM4CtQkS
	LVhgHT/UCcT8IFg4ctpfqgMgwVekN6y9BQ3fMTZgSavYBh7fjEObpN4kzvp/aCawL2DcES1132y
	LM8F1sBsZCO0gH78JV1e4dWHeXZnrbmJodRnxhkjTOAc+zoEUam70r+NBT9C9SdjHw1xIKwYSPM
	/lbp0cBZ55S28/G9VRkHRzrY+qH6f4faB6O4Z6xyM15PUCbFqrDEzAoy2Dzbz7rVjZajASQyw/h
	Qzxkc13vaHh3jAYWEso/dYp4yIvCNwKKFkgXgAdoDLDLBB6ea6XlJBd+WAd1XEOIMLsOmgg6Dr+
	ODXVhIRYLRnBz42kzJBRGsAkRlp8Gr6wSCfPjaQearwwpYNcp2GxZOyeervtUCPcutdI18wnFvS
	R
X-Received: by 2002:a17:90b:58ce:b0:3bc:1b14:2aad with SMTP id 98e67ed59e1d1-3bc1b142cb0mr16214811a91.19.1798691837771;
        Wed, 30 Dec 2026 20:37:17 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm58133414a91.8.2026.12.30.20.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:37:17 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: codecs: ES8326: Check es8325->jack again in detect handler
Date: Thu, 31 Dec 2026 12:37:13 +0800
Message-Id: <20261231043713.741430-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

es8326_disable_jack_detect() cancels the jack detection work and then
clears es8326->jack under the lock. The interrupt handler may queue the
work again in between, but when es8326_disable_jack_detect() runs, it
does not check the jack pointer again after it has taken the lock.

  CPU0 es8326_irq()                 CPU1 es8326_disable_jack_detect()
  if (!es8326->jack)
                                    cancel_delayed_work_sync(..)
  queue_delayed_work(.. jack_detect_work ..)
									guard(mutex)(&es8326->lock);
                                    es8326->jack = NULL
  es8326_jack_detect_handler()
	guard(mutex)(&es8326->lock);
    if (es8326->jack->status)
		-> NULL pointer dereference

Re-check the status of es8326->jack after taking the lock in the
detect handler.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: 5c439937775d ("ASoC: codecs: add support for ES8326")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 sound/soc/codecs/es8326.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -996,6 +998,9 @@ static void es8326_jack_detect_handler(struct work_struct *work)
 	unsigned int iface, pga_status;
 
 	guard(mutex)(&es8326->lock);
+	if (!es8326->jack)	/* Jack detection was disabled */
+		return;
+
 	iface = snd_soc_component_read(comp, ES8326_HPDET_STA);
 	dev_dbg(comp->dev, "gpio flag %#04x", iface);

--
2.46.0
