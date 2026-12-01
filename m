Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083265;
	b=WlnQUuazkHQEbZ6EDQJGg59C54fOWaPVNgm/b2N9CDYTCquFkUFBtb2ct/rNDlcuU5Co
	 XXixuLdLZ1fl/oAMzxGOJ8ha2Q91dpAqKdbZf+yA+koAazryQ2rPkClAX2F4CxqLHzPzT
	 Kmy3AAgxHvjY52wVZ9e5YWkNYsrdNfRVfJQhD1XQaY5AKkGvQVtPvX3ArFIeKq7fAUeAL
	 jOwrkgbxLuVgo+NPTJxvx8Fh3xjRYOiWf8OU3VC4Qky6yUXGBo8JVggumVTBW+g5WJM7T
	 oB45HhYIqB14/EcGRSHqAdy2SzZDjOXuViBLNCga3XTXzwqLo5MmrzQeST7ylmQnCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=XSc254/OvjqRmUX5Ccn2MEkqVN+1GXcPoq7162geDw5khN3TO1UI8ls12xuCJIn/NBdJ
	 bTg7WfTsA0KDajKm1Fow4SHVcGYq0Ux28h/hHAorggOANVsROU79n1bNpeSFxs56Jhcd/
	 tBGCe19SDGFEt1JXIcBSQIVzsnYRI6WkVmjgtJJmISJ3/gP5YZrAdIT2dj8BrqlndXl1E
	 pdq6D6a1FZsnn1zXtkeYISiIOMgksW6nTjVYJayMedFgbbj9ZphLnr5dHBLLgY3zJRUxA
	 0Ony8utFQ5ggkV/vPv+JqGhW6TB/sF6EtCg4PVzCicmWvvD+DhrrJF2AjgoIBnQeHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B856B606A330
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 00:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B856B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d07494b0so116759957b3.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:01:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083264; x=1796688064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=BlcuGFKwlsEJTwcEAzaTGDjYYKPBirRCM+30uT3G9IizpnYO/zg8+D6bRQjJwFmuch
         D7FyLVMwUsqwU+uW09Qkoxh/77mF9qwVM8qrCivEb9sFntvcgLWDx8TU8lvLfdYsDyN0
         HHWhZbfoXVDmkPrBDaOtjuFuXf5LgVi2OPCgLEnomaQAU6XweWebO7An7oHGWFLW+58i
         HQTC3yTYdfnACa0wplAeoo5hGd6SHYBSZDRHD84jN5Dh9Jw8R1ZaUzR01CDYHCVwSfsG
         Xb8XT3wlo99lI1VGPVhkYqY1gGMxfOz4KP/x662Hppr0hFvxBd8oaiZNBh+R4Wa4kPwv
         31pQ==
X-Gm-Message-State: APuU4Z+K+Luqm2v9HeRWZwDoa5ARMwOQ6fZHTN4ew6zfjjFFrSmroS8I
	3EbZbyizrX8lAjhcu72W9yY/ODslqedhDB4vwAbDQPZwXP7IuStRklca
X-Gm-Gg: AZFdTZdoZLAMvJn8cMyYJ1pTLp+xubiGGYVe/zs01rFstIP/J/6UO+CJv124d0BwwDB
	KzoMYBS7FjHY7KoZz8wGFbm8uAjTbCsZfyRF8wEtGOBSQaHrEO6tNXIIKOVcPAgcd4zXhkb8Qxs
	LpG2CXOOG4Xz6zCAXFrs+ZfdoF6ZEYGcpfsMQ54g+1Q/WRZPnOihFvCdmnOX5pll/GQuT1L2frr
	e8FV0lEBXdbKmiSrpc+EVDSJp1oeCKMHA7RrkHcttwkgM71mjfl9DlZlQ7wiDnJ1xPjv/t1u/T6
	yXYb+Gc+dFKhofNw6LFaNSVK3eDQ4au6mlsdWKXHn/4Ug/5UQV7rZ0mR1DdVKa+JnlBvbAy7ey9
	oeye03finHb0JbhQWT0Q+l0PGFNbXmB5q3d/T9uv7k5dBMxB+KtwAPkxbj3gCY9NHo7JU7xiY8b
	opvLSW15a0/3wCnwio7NdVCWL3eS4bOEmLpTdh8zkV2nO7hKTXZtYmiCUspFN3cUlLTFPzfOHtP
	F7zySIzels1q9TjjbnM4Z0wk7++G4ozsInSKrNluXgnbyyhsfikH7naSOQ9/XAhqY6qP4HHuo2M
	rFwCWek9IMSJ4ZsUXEtnwyXKtFvFunUsgXnntfq3YSqiX7JpOldsYLzJol7BZ+1xbfefpblTC4y
	8vzsyoD4SACK46OrEIkO891J61x2EZQ20n5JkdyPAd084Hqs/agiHdKVmW2y3YBVBAculeaYVXJ
	xiAq5MjhOtetTeYUdMI6hRKZYz25UbIg==
X-Received: by 2002:a05:690c:593:b0:8b0:6722:6734 with SMTP id 00721157ae682-8b52051c958mr131110657b3.34.1796083263688;
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm137743917b3.20.2026.11.30.16.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 19:00:59 -0500
Subject: [PATCH v3 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-omap-mcbsp-tdm-slot-v3-1-f2ab4752fb03@telaak.dev>
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
In-Reply-To: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

CLKGDV is bits 7:0 of SRGR1, as its comment says and as set_clkdiv()
intends with CLKGDV(0xff), but the macro masks the value with 0x7f, so
a divider above 128 is programmed 128 lower.

Mask with 0xff. The only set_clkdiv() user, omap3pandora, divides by 8,
so nothing changes for it; this lets the set_tdm_slot() support that
follows use dividers up to 256.

Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 sound/soc/ti/omap-mcbsp-priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/ti/omap-mcbsp-priv.h b/sound/soc/ti/omap-mcbsp-priv.h
index da519ea1f303..324c5d7d431d 100644
--- a/sound/soc/ti/omap-mcbsp-priv.h
+++ b/sound/soc/ti/omap-mcbsp-priv.h
@@ -136,7 +136,7 @@ enum {
 #define XPHASE			BIT(15)
 
 /************************* McBSP SRGR1 bit definitions ************************/
-#define CLKGDV(value)		((value) & 0x7f)		/* Bits 0:7 */
+#define CLKGDV(value)		((value) & 0xff)		/* Bits 0:7 */
 #define FWID(value)		(((value) & 0xff) << 8)	/* Bits 8:15 */
 
 /************************* McBSP SRGR2 bit definitions ************************/

-- 
Git-155)

