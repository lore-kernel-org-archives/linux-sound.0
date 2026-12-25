Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234044;
	b=Na41qNpRpHzwlRk/SF4rjw7OFsVNq46WnTqyYdj14VZ9Ooeg63OEqQoyzXPVnpdT4SCt
	 VYftMPpHq2ri18AaRiZa0r4gh9jb3wkiHvUoWoFdA8sB+RiNrVj339EgxDGlRvFFVzcCE
	 1lIhdy/rQ51/wA/gx0cT5kREMsHdadClnnrjBv4+W1UMgr9RBB6hjiApNEJ9zgPLqF2p5
	 G6v9TwmA4P8ILBkMpDecvR9CSqdFogHhpt+Lw7j1iWLjfBZUioUtpkPHSfU3egOIMRvqh
	 gwyG9KBZWHWdJ4I+vROiVawQraTHASuXfCGri0J8/RlxjthdkKTMAw8w6EO99bfYZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
	b=MDKeE4hu3/1z58pn6QfkUc24YFR5PvtaQKrQ8MNdi8aqROvsxrwLMTppdgU422RbRQT+
	 Ou2+T6ME0gW+GU6hTBJs5ETt8q//rzz2SMaTJAp2fNXuv8rmENupx/JXEzrypRjvjgoNz
	 lO+8hXnQEzmiglbWO9BNp8aC83Oa4Ff0yw3woIeUtnCAxQTKV16CkeiFhWil2JJsFtsKe
	 o8UckA9/Y45or50CraJ1KfdwQ40OU3KF9+TdWxA526zMxTm8hUsCbs4A4xxkwCnoIsVdJ
	 IrZHVsK3DSYkq46w9Yk+GN0JoWZSigE1JXtNktNjvPMuH1gJoMJxin1XUoJGshGRFAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC2hPlff;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7304E606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7304E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC2hPlff
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so35136355e9.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234043; x=1798838843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=TC2hPlffDFbDN8HWQixwMMfpzuzOzkAeqODB6pHxTFLfRsGT5KE+zgPQD4CqkB3+0Z
         3lqEIt25xh0RNSfslnuGAX9NpOFhzdZin8yyQ+x4tRuD/XEWPU64NsB5kARUOvuNsa1T
         od1VfahwZcUYnk5qUJp8wTPXklqicHorpi0TGbM5hAaC9jpKnfXP4/dGPj/k33deVKep
         U16okPYyjIFGAHcqBP6BEjWZ2Fd3OQCxod/EcIS1rcyYZtFmB+NMSK7FK6LUR5DNm+8y
         c5MixDfr13nJ2mg+zH3a3ncpyAM36tfQdv3oAlGniy0Bp6oTPff/uygP/VVjBXVHv68t
         RhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234043; x=1798838843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=QzEogmKEAxc+OH98PQOb3A+SvjR9ygyqxlzk4BXSMMkeX6k3jFviMrhXTZndY6+6Tz
         yFIoCcum+adOB09XDMii8SFz6+jb/tlL/yeL1gOaOpPrMO6bzCgG/8NbchQ7BZ5Gkqyq
         7eXdvLz2o0VhsCY1avx+FAJq6cmi+QKkefsZZvcgZmWgneYrOlasn3a7vfaXc9KjkrpV
         efWIDcvDRqjgM5RHViI5Yd9mr6GWJ+W4s6LWKeA2DNlAWBV7FXyS0pEWQfCtpZIhL1AL
         mlZMts+23M6JM2SCsLa/mGQ4A2GK8W+lvSOj0e8YTKdme3biFkOR1NOCB1LBIabCOAYr
         5cDQ==
X-Forwarded-Encrypted: i=1; AL+hErEV2K05SDMvkgZStApzsYpDBTB+7PRpPy2FulzUpO0ySkxW8f478kut4VcogMXfux2M9KAbgi2/TJKfKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFR9dN3ed3soilXFunu/0USU2HOuSW0QFSKmzXgQ+W3D8A2zKY+
	KgQRXdeP4Q/dHVgMwpdgDxcM62+VoTkfhEOvbCUABINMg95MV39+lJFk
X-Gm-Gg: AZFdTZc+jxXgVz7jlgrYQzFX6p6aueKtumah6iYXfWYKr5vp8uCQcx3DtlNd8xc74E2
	/hBtamTrlSTZCkkEtdnmWrPvthzuA/e9y4/hWmsD0g8xi3S405cVB9XKHmJogTKh5jvkx7BzeqR
	TCWWdzGqEPhS1CToOI4zW5IpKgKd6rS/3iQTooQS8CFy7FBe0qUEVFPGu+gFFF45ctNgUCFmVDQ
	JyYnqBNId+cqNUIc42rpTaO+xkoRTBeD/ksg6PH3cDTo47sx2xjKl2oMi6Q1mwJS5PPz7CbtfZ8
	N56D8PQ4vz3W3fI9d/tHw2xPNl9gEdtqHpHjrfMd+eOPpC9s6w5fHld+y0t9vEVLq9217HK9YEs
	vZeHHv87mN7P+NGDEmKN1g9CTtSmoQmlHVTZEltt3PCnr0RXMcq4J9YMdgKghY2DegzlPrK+8g+
	o66XDxgPYy6Imy5lPy7FPV7K/3TpLdYZCULexzl381TKztexeXhabcHLv7cIX9kh5NDBjMLoidc
	MHNcdQ/4zIe/FNRvOZoiA8JQvwraBflYYCqq6FCdMfeYGaQHORX9KY/shMmypk6D9Q/aYSt7kOS
	FWbjySaT3pb32/s0YIBn9DFNul1F1gHZeWgImTFl3SicVXpUkjLdHseWnjGawU/43fYi3MfFV0e
	pmVCLRZgh1afud36qrvjpU9U1VxGEmiyZAnI=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr214092755e9.21.1798234042718;
        Fri, 25 Dec 2026 13:27:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:22 -0800 (PST)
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
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v11 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 22:26:59 +0100
Message-ID: <20261225212705.67862-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
index e54320cc4cca5..e1c9f3ca7f296 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -352,10 +352,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
