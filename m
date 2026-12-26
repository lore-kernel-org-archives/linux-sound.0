Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298443;
	b=lagZKilkIfDZwmSwqVYl7f+kPha/Y8SHqSUV/VipZyFwSSgkh1JaE58dVBsHar7vnDQ0
	 fqyH73NIe1f1zBbRs7VuY5fsuW74EdE8x8Y2NnVeA5RIsl0dU3wnsxhDs8mGyz63apSGp
	 bj6xvhl5EkR/SZrYYaDVjvGqrj/9RWfpKjBWgQPbfjU2fzzXpMxfNHCSoPJPlwqvZMnd3
	 zCIHvbt8/Y0bUaB7Wg3CEEdzbZku8f34EEnqPEV4+0kVXu2cWaAd/a0eOQtI6Ma036D0y
	 5GfUP7BR/q9A9dDER4ct4FejtqsWa7XC0c85PKbXIKuEHTX+T8/QM57TVzzghnUKl2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=wveWfvJs+ajYGgjCSNFjhdhK5kUUL0ik39QGBAtEfMxUtgMBuTC5o/Xshe0COEsQEXsx
	 E+3aTLeBpK8L2JS4kXH6SrYKFjJASmOr18K31TGkgYS42cDn+9nMx263DXF1OXP0MhSKm
	 /5Nftza2Mvv7IBOzUWZ2Kszc/Ytl4JPuqx/dPkzVVh7G6m1jtxEd0krKl47z6Fss1u8fo
	 8bH6D/6BCto1WHoU05b5eX73C6zAu/aJBIpIZoVEECoBM61PrjjpxC8Q0oOe2ftpRUaNm
	 yz1EOblTKVqM3msxU8vPMYjcvq1unrlMSK3sK5yAK3TG9HGdEAHjN28kZl+ustRSjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE9lUxcQ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFD1606A321
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFD1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE9lUxcQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3688881f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298442; x=1798903242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=eE9lUxcQRKf99R6W9hC2LMK9MGfuXdsptzvXXTSvKDVLMOhDboRZeSVASgH5hJJlve
         P5Is07r2WCu42EroxbA30HO1QgM86snJw3j+ZYFAVfLYEUlvKcW1SUKtUSuD1fps8sJj
         C7zAhROahfibGA+h8N2KiaqBKGNSbK7ZJJXi+CX+/2eHAI0oQGJTPBQvnrVKHEo8OQ3D
         BYwI7nqd+vLIAJgJQPWUxUZDoR8c8zpNwbaQK9eXogFiGZ3JNeSRZ0Gm2PrNWithL8Bd
         puyADuC89Vuf20//Gi2rJvUbGXZxOBtittXqaggN3yZQbiAozjBUp2ddWypsqDHILaza
         Cknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298442; x=1798903242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=dUWMTyG6pbwzJUMUltZ6O8gZIXQhiMFkTgrPXpH98P2+VQ29L89ri4h52fjxfOmz06
         viYrrBdjE0NS4BQ6trduleOEBh9tTHcqspsIDaZiEI5692P2zoctA/zzEXJz4pQC1RUo
         CnbsMrWfg9d/+FaACD4P4510RjVsPJf8NJalpGJ9oIZ+tFQvRk2on0t9RcogEE47YRIA
         1t9xvJqgGfyxmQpkZZ0+shFYLTn3jijnkZt4MxkEX8t+86P36IeNxC7wxXGC91loIExd
         XHCxH8ZBXeHJtzW9BCRn2uU0xiX8+/zvUUcfktIPm046VoXlIZMMV/Iyie1GEUhCMj9s
         jUKg==
X-Forwarded-Encrypted: i=1; AL+hErHpAUe/yAnOaIML5qmlDUrqaI66/yFghBKjLrN4V4xpWdK+MOwVJ1sCu3jVlPQf8VCnJYsJwXi3lEo9YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJZiHmCnrKR0klAKP68dH3cTcMZ1gc2cwZuBKvhLitktrWx1U7
	KZVO8hPJmx9sIFWqJQMTSajF1plbIfn9Ru+ZTDxiSIWRt20ZjpgOLkFy
X-Gm-Gg: AZFdTZdaeMJp5ad6dqq+iQzo0mg11lBulEPyKk0EQtSi/evCE7MQqf1RGX4IJdLZIYf
	xAK0/BZYtlnXWzlaO8FJ/Yr3E2/+ZAs+Pn9GJhmIBBDfMGvtMGYCEhCHcyWheA0HGsIDQ6ih9/A
	l+DKu1Yw+0e2/0vJu4TlE5u9dJi9X/ZTMVIQMUIdpxSb7tk1IrcxqXhpupMN3WgyWuyPZpw38U4
	xKeUCOnHl3dfMzFBftKI52fhMgdsaLd+KktGqour5wYz0EcPvX3ik47gRuIGG2ssdwhnqccz5SF
	zoH5sQlKQKRUYmkRWatQiPWr8AyCI9UJjp3fnWJ0heb6FCxQLn7nheMbQBFVu6j9vvHsIig6tlp
	qGVHIQG9ldOnY46lWrH7W6/7+datnP64zBbZCHsrngL3wkxwvACadQ1uOa26qrED1oH7QcccC78
	4WPoig817KO25hYCWyg/r0HKa9WbiHqAf4fNBAGtbtrsIVMS08R3EAvWfCxoUC1kqHglXnbRv+Z
	M4vyyW2oqvXs7wVmPzUqKDP+oxIdYzRkkgZKx7YIMGqc7wDJJqCAc7GsB7RSsY7tgT4GNzi5axd
	B67wQsJCcA5HD2pBd7iOroli6q1/4i8IENbuYGcr5e7C4znkImZMT8XhwcsqNPTm58IpPRk0anz
	853Y53cxPdeEkWG4Jn3q5oQNT1jU4KagWkw==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr18891315e9.11.1798298441720;
        Sat, 26 Dec 2026 07:20:41 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:40 -0800 (PST)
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
Subject: [PATCH v16 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 16:20:20 +0100
Message-ID: <20261226152027.1039334-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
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
 
