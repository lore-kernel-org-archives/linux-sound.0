Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078818;
	b=QBo9haMK+zLtdFY3WeI1LddwmYzWKBWS/cWIVAuRfjEimSxTUopcLYsZ7mYYRNef+Lnj
	 ivMdZeFjViaq6fafCph4ocJ+RqxjZkds9w0/MoGfb3eoHFaqsodwsPGSx+6whZjEhv/o1
	 764wj7hXlYuQlIyBiTHLyrkuT2cKbp9ba0+aIk54nS7tYRUlUkTsVBE0JW0hfVQfCY+9F
	 9fB1CkR4KRXT2FMXw7fHTbEO2X4HotTK+jeZFYMKlnuG8NRVH06N15z09zaXK4Law7H71
	 CewMLhmfXS9V5Ex+YALHIh7Q9HWzAMz6t5CDFydIEbSngxFjewIzP73d3nq4KevZqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xp5JGZDsbg5neLD4esOWAtxCIueXJYeOK+IgCb9qajQ=;
	b=LD1L4g028aAxUoiq8R1hpUQ+4w1irA1DElI6opvp4TmWfGyLCwptOiALHWl4WbmMTsFu
	 PHz/iAaJio41Wpn4WOc9aECvBD7TCQq8Uk+271IYYsz53iY8wyxpMMwsXGTFsVBqB6OCn
	 FQZ/j27NMeAvHgwaxwobsAzdfaJ/XCvZjjjr6p4i/kDDDAvnlQWinv65zcNhuNnVqJuPP
	 BB3EjoTHXMvxuRIwI6pyNdVT0Whb0jp2Ngb3kQ+elFJnZAKPWSSTlQmmd1rZmGdA7mcnM
	 VTq2QL6kE0xY0fhl0ju2xzOpsXmXwtjR3bL0VlMUP6nEgUVF/G2Hfbio56WkbOcaJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqBfXgKp;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D27B606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D27B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqBfXgKp
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1573903f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078816; x=1798683616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xp5JGZDsbg5neLD4esOWAtxCIueXJYeOK+IgCb9qajQ=;
        b=VqBfXgKpxWF73FC5JsRn3o543FQwwCFuv4RAvBFM/715qOllMUIsVnMcUZ/m2/4xix
         1Hj/uFlK7tb/B8jSCpOvHeXgIvSmUMmFIfRjPLo26qI4DDIuQxWfWgI2BqXewJjwfMph
         Ku/okF9PUE6ADE87yQfjSKkX1se1mdBSv/9dZTIaHCL1VzQQ4oIT3cKpwmrPeHEWjZ64
         uGsp7dAvmpf13bArGqShCqvqxR4JwMd6CBjK4jgEqq6dcTBD5RZ/9jGCP+Hum0whFdtD
         GFxM61V6cBxPKX0Ils/HyAA23Lk5jJC7Xl5leqBtwARFE2rCEnXpk+9Nf7AvqeVOBQIe
         2Nsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078816; x=1798683616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xp5JGZDsbg5neLD4esOWAtxCIueXJYeOK+IgCb9qajQ=;
        b=ErRxs8+zjVoh/Gd/j2MZfhrcwa9IrHHnzEndAvQEzwqdHDVLEevos1YtMGH60fBiUc
         gk8Vy9AbUIwEE60qySNOE67zH44Wu74yxyoPzHps+kcqXCNzbPcslpn+T1iw8OK+jmnr
         s/T9oVhuyE4XgSc7+0ptyKAAA58iJ4l1+P2bYJtQ6SUPGW8dE6KhTuY/jjlt3lc1MyKm
         /ivwnf2rDXV8a0Z3tYPvXzJCBiBtCxQ8SWagesT7tZoylzw0TB+RqQBd0kpmTzIrpNmU
         YO1S1Y4PEJi9BG0Hn0tmkrv8HJEjDaJsi/G40iCnhMyM5OtEIX3IsxSdyQt/9sfdmsab
         9OdA==
X-Forwarded-Encrypted: i=1; AL+hErEROyJAB+2bGOlHYOndDBz7cMypXo88sCFvrFkIxls+xr651iIn9teuWoLEHnOrPbjy1E3IirCJPv+q/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiXF0TD5+Abrl3m+JG7UkMk/p+GBFJmjKiM4HXq/D/uSv1YrG
	5ZSCBvIzOoQeXrhCFZIDleqQUlVSWCbtDWUdMQkV/eIeAKoMDQTdk1i7EhHeqM1O
X-Gm-Gg: AZFdTZcitpAgXBDIznKI8Vrve1KgsqHiIg8Bmk0KE35nBvWc0T9ybJvsqFX/5SwbV/q
	QTHJmY3RsnHTpi8bBeHd6YluI1HPLWWDT1Q8MKvqta4mfBFpGXrldsLyzUBz1bJWWlW3gQhSk7K
	2zfe1CL7TOeNFANSKQiLjOqDSxDQ3ygFjg60XjwHl3k7mfSJFJk8QfFV3Wd5/LKqe84nvVBAshG
	y8mRwiXJQIf8bGioz4Nvq1LLvyO9fAgcOsjiA0jNRmJz8c0s4avPw7Cujez28kfVe9Xpk7PoB+g
	B/GE2WZR13x2hxoNKd98pFQuEkE6/eQmatbL/EIpAHJy2A6PwBAS8BHlM/63mxCllE1XAVWS4+T
	HR9uB2rGTc7m5Ie5EDYKYSsJT0q2x/B+CpHc0lY1Ljzg2Sqgq6YvVxKcUfu9kq/SBvpVKHVMvXT
	XFAPLArTzAa10l3b758V6dyb82SeoW7wQc3iuNNIJ+86oaeBjoQUgY4BmVNgeTSY5CASvbO00+t
	mP1/Ka48fYbW+/qB0G9xnwrf7ZN8QoW3vxo4/A//HZRG0ERus5mHOUCVhcO7go5uvABdy+T6VM/
	wMjp3863NoSV5UI9b1dugta6rQuQcFkrZGlmh/OOTCRWgbt5zyBESK552wUqz/+BoXHqw38XBMM
	fohLmNc3wE7UN59p9cr86gqg8RosYO/+Su8o=
X-Received: by 2002:adf:fed0:0:b0:4e2:4c71:6ea6 with SMTP id ffacd0b85a97d-4effe7be31amr10409868f8f.48.1798078816466;
        Wed, 23 Dec 2026 18:20:16 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:15 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 2/6] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Thu, 24 Dec 2026 03:20:00 +0100
Message-ID: <20261224022004.1746487-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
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
index d498346ff..26629f63e 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -302,10 +302,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 	if (ret)
