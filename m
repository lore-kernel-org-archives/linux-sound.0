Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322070;
	b=CRPvd/krkF0IYk7gnO6kaRfoabzmx4Sqr6fFAY4hvPl4/w2e5TXDHoIOCrqCSYM2HOyM
	 OPE3LZkio4SWF2wedPKZswXRlb9tfKtqukZpmcFnVy4JzZXtBQf7Z/qzHmtrvb7ApI/We
	 2Qq83crPvLfUNtJUlCohOnj3bjLiJ4/r8fsYXoFAobiq0yb2ExFDeXVe6dei6UB2d0Eo8
	 A5/1zxnoLaag7nbDa0YcxxR010LGdmvqLODb0RzmmPIbdCYYTaeSeP1NlpVHy5UEwR0SN
	 ymIK99Svyhue8T3ykTKPgXLVlsNaJoXsYt9jDb8urYXywp93ozkvIC8Uc+vdlgZomJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
	b=xo87zFfU3wQZVdERysiYQUuQ5wraDKbCTy+F4fSQaTNXkKP2aSTZ4Wto2hycRTiv8Dk1
	 TEb/C1hiblzEuH747wUC87p32oLGW2z5dzcf4uSUCGj/eS5/pmGQut20JE2EbiptTxBD5
	 CX0uM0LEQ+fFCvTpnDYBGrRPK/P9E0L2RsRlxbyMBLYzTgQGrba1u2oVr9u9CbPAxOUkj
	 zr2U40qhH9kauskVEHgJOTz6ot0tB5OTzvFTMellTIZfLz25IMxkUgsF73teYDTQrRgiE
	 NE62GdhDcFzgXR1rwPXnxUKCrHY/ShbKDzL5/Uvg9id+5Wn8dZ8SYIE/3h1FZaF0lfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU4xxqte;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBD5606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU4xxqte
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2674550f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322068; x=1798926868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
        b=wU4xxqteTPzOAPT7Rro647ekjZEQwerasQsM7n8kPy2YTimlPbHVnHzVbdrJvRtb4X
         krYuojcqE+yr1yHsQAciF8R1FNlnUUAbaGZn+8jtPqIG/UunTzJp0/9vwzON8znbqCku
         fiH151Ddy9AkyPPf3UVjIBAd3yBJZSpCG5visbLU5CgwrTjQxXMyO5eKnZLta4SNsBfC
         1WYgqwEzqsy3e9h2oh9RyJT8B7bMuIggEWbqxLoFxDjPGOTJ2jaX4fN/a6li3w3F3hKX
         SR7B12oCHMQ5pJ0rYzjeFviaPdH8l6SBIZSA3XME/8VVKyTfI9ykTJleyHlRNm0xhz5G
         jxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322068; x=1798926868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
        b=j0azsojyKMQaCaCi/20tq1UyVmyxq6XT37bK5YB4Y+eelodn/LhADaonD4ddHTAKTd
         TJ6xGQSfXR2Nk8i6atv7w1zL2lX968oXcbJecRM28E1mVxuwmsN8oRjoqT2bzZHOceIo
         WHOzJvqnspkS5a9wRkr3MjVn/QSlogcyAmjiY9ChpTAaqAiUbAp8aBeVmcxr+Tk0eGx6
         x6xpL4W+cC+oyr1yFu5tJipUImARVRiG3UguHNaxZ+TASmD+GG68BB5aisqS/o8DouKP
         rmHVtHY7HUhMKopmQFyZwTtmusSI1W23GW91wYbBj1LJTlo5vPg17NE5Pqrvx9LJQbqV
         fb5A==
X-Forwarded-Encrypted: i=1; AL+hErGALgtTKLe5Xqln6CpbSScRqBh7XfYNbz0HiKG+tJwQBMrlz+bHgkOnpnFV4NRGw3Fjs42nub47pYs7+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSvvgI5nH9KjUmnO17qwvldVzCKnOU0IHQOOxbHeA9BlFm01lI
	heGrXUysVpKOmnj854m2hwFoTSrfEL762B0gSVDvDPGnhzGoLIJOFwX+JEh7Kw==
X-Gm-Gg: AZFdTZcTjPVxXuJG6v+4aXZnm5Ie9BPPbzKhRjNRpsPlSiP27NpVSbRu/A+GiGcj9my
	7vx05hVkvLVebObdxdPXCjACv+bx/T4ZeqjuAc6D0GGPwrwCbSDgsDZIux4RfCKu1lbCKl9OB7o
	uJ+6V0cGolJFxk9CEScqaSJboEwis37P5qAEqcsn7yiTUD1RRC8S8Aat216uHjlBymQUWOkFQpb
	jsZQYy6DAXLsp6lv0JkFi6NWt9ECF5o5l6BfbHKJ2aTAjfNjNJo/c57PlZMOEfjDoJ5ZzGba7DP
	6pP7o8SjlN+8xDX/2l7EC/0L/TWCa7bVqXChOzFoNN15z9Ztit9kuDOd4ZqlTPqC3U6vK2xxL0J
	Vg+IZB121U9oSxuREhwp4BKst3DGDt+EGrUJuhSJourYRU8kOKOK/+3JN0IxrkrJMy6Yng7dv5Z
	VxG+in5w0OK1GAO6OVMj+ZBVh875+fxrfFSwAwboman5/E6UsRp2fAGmAvJpPRCPCpJyHiDiHuk
	wwfdPVJx8IIHgUzNFDco4HudFlNuDm1vG9OlzKoCf0D8a3gQHOPflp1rWNcZ6Hm5pwKxhUudfQc
	zw++mqgTc8+hMQ1sucW+v8Y64TIBUtWisEijwyibQkaRRyKqSbkYm8iWYlXHnOnoBVIi1E4RfQN
	j33ASXZrm5NlbuXwDtY8g3vpTj3G1CnTCStQ=
X-Received: by 2002:adf:fad1:0:b0:4ef:a701:8ae5 with SMTP id ffacd0b85a97d-4f00dc04f20mr18528731f8f.29.1798322068183;
        Sat, 26 Dec 2026 13:54:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:27 -0800 (PST)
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
Subject: [PATCH v20 05/12] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 22:53:57 +0100
Message-ID: <20261226215405.1641970-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
index 943270ebb871c4375aac8c664a35089adb3ed3da..c65fe1a7353bc3cb4743ee95a87dcd5a32b054ed 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -379,10 +379,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
