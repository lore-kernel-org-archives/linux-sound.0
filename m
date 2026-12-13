Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138266;
	b=qB+2hFIp9AgCFilvjw7zZ4v4GZPeSZVTW3Ut2n7txOTzgPyluYfMnKZDQIwWaEEZp+tJ
	 etqmevwo6Hev8r82MUv9V+7pg25H3yHvo7qrj6qYUXVeDwAGkeT20jI6KObrKa6BeQfPh
	 bR0mauT8+FKCo98YT7IViPe/Fkuc2GK0EaoiZNNVQcGs090Nnv6aumW7NgW7MnkMGmJKG
	 fepC7uyYay24FV2yTnwj/gnzgMmSGPE6NFQYGQTOJfgA60rnQtIRf4bCNPMWGlQlVBp2C
	 XsaPhsg+3EDQIY5gEu9l8TO6oyZ2vTBkdE/KqqUjtYqcl4lCxUjceb/2dZRmXYcNKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
	b=EeF6ASQb8uWU2KAYmD1JKcz+UbC0Hcuq/b1FS6HvZ1FN2pHc+A9mD8ghGAq20T8/iOj+
	 O7GaykhnDLyjknZ/jxHG9Y/hE9IvrH+34TZF2Mr3YnPXgVNiC6yARn6WZH02NHo1Y1s3H
	 Ay6mt9r7H+J4jVG/4xNEjeHWhaWadEq+w7spDpveb1ucZrIQP15LfnBqyp0LAsFj6XU2O
	 DiUlLnvqTgF8lkGY1vcN0RkNspOKlyWQaaCQWMoOgjK4NsTthKXjmdgfJdeHJPsIfVVIB
	 XPzUj7WaL7QQXmRgbY9/BZKxBUx4CFLvn2T0dmOzESl9eyHUR3JIeDjr+FWf3cU/5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PPOh/aM3";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC22606A32E
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC22606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPOh/aM3
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71b30ed75a1so1512490eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138264; x=1797743064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=PPOh/aM3rhmJyTphHUB8U0A4kytY94nG1CV+sohvGp4yipPioCRmpqNZSGkBWOG18Q
         AwzoFN58bg0U3HQr5T24qOnYS8nUZwVui1rDhLqD1gi45ENyYfXITObqEfWp3ZfVroeN
         fTgSdRGInJiAZQDKdvUytj0y9SwV6m9Mxe0heDbw4jlwXuqZInyMEmHwUmtLFk9ff8zw
         QuRIHkrXORbrZjTU6xc7vC/LNZpxmh8lUJsq0Z/XX0WsLNXSm+eYX8r6ttej2czinotp
         /KvYBRa7TWAhqwtijADg/MN1KcqDx1oTdF12nql7EBPOazaJ+lFQYNvjQQ9+krgdZweN
         Yx0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138264; x=1797743064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=uvazmKF3XcoZ/PdvIPYZdUriGof15WBtWsmEpf/1IkY/ZRK6bs/U3iSGJdxLTrFQ3h
         CJSAdm1N+M/dOMu3P67nm3Z6HX3kMQKL9+AKv+iBA3wf/u8ihZzMzMFFOgW9aJPlpglR
         WOuXqcOWygyRTHMWC6r9AOgplUSPD62NXZp9d+jio59eA83YLtvsUDwlrZ9hz1FiEvvR
         7709OlZDnGYHW2ohkx8IiDnMxQ5IDZUjrI5mZdKr5ofo+cNRbOiaD+oyCXd1eQ8HmX6/
         HiXuhiyf8afJ6bsKuY3dox+bkJFZij4gbNpWzGra2Kw4raAdvKFljjFjOojgZsALoHrm
         93zg==
X-Forwarded-Encrypted: i=1; AL+hErHa7+Sk3NacIDMfCMaVI/YyRB158n4cMrh0EHD2QvjUBz3M1xZ9b4qUrJFUEg0v0qhI90Vlivds7VcfYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ckJL4CnZFSq3yJgLiMbtThENji6JsnVt1hDhoAoehJWJJbXmj
	dE9+Z7HBV1sc/emtilFyjaM/5uoE+tkmIHlFgVFgL5jHE0K7b+29iCmL
X-Gm-Gg: AZFdTZcBCywa5ADaTf5BcUshNbHyhdxDOAvvLsdhZ7wS7JUALzxrIU00RUAdAhkRmWV
	rQGPFYSdFu70EVjRv54SGBDTPnbpqunxTX6rXytAH05fNWXgmMrk2mltvu4tsCC9ch+PrZnej+r
	zfKaTqdMtV18JO/CV6FcuHaD+0hzgoT357M8/hmklizhoGKlvQBAf7H/fg4t46/zt+85iSDGBKm
	mv5O/Acncnf1SuKSkuWsig6glW3dzh7QBHTF2Tp1Ul5jFHkd4arG2BMnffclhXh3wn6FAkQr6aj
	KLwg41YcNQYbe9v4G/s+cO4yNqySMIwUvleT7mNErgf65VVo9CT8uemoGV9xO5HShIk++G2y6BE
	mhb5CxEsWPaLZDMQU/FCUKnmLUP3OyLohhA6wMThcBZcxYgDtZrLRJb5bAcnJ8T+fnEZfZ3YXHH
	IieVB8gg1Lkr4JYkOd3CASwsOtyt+Zqb9QARHUwrc8c+XRM+PpxWQTD6s4KXI/Ybapp46YvbEk8
	v9ZMavRchRPYhvzLv6xZkB2xES1kEmXnFeg81hSRGIur5Jd1T8c9ehRbKGfq8iLtziV9P32Dtn5
	/v2qxMtwwzXQzDjhIwYEIVIdoW2eUl92ByXtb/8RSyaVHw==
X-Received: by 2002:a05:6820:820:b0:71a:de3e:e334 with SMTP id 006d021491bc7-71c6236222dmr2949398eaf.16.1797138264657;
        Sat, 12 Dec 2026 21:04:24 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:23 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 13/22] ALSA: mixer_audient: Add readback-free parameter set
Date: Sat, 12 Dec 2026 23:03:25 -0600
Message-ID: <20261213050334.4145299-14-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

