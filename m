Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794096;
	b=NH3Voxvlxd0zy4g1Ll2Zk83RPNJMzMFrSHhSK2fsOCyGnvDl+89/TTSKgpbV15EDD6pL
	 E+Wh7aKXpYiOmvmMZxX3AbmKd06oMa/2NSeyHcLl0Hn1XCicsPj8DYOamKVpIKNllrglY
	 ySTv0WsG0wCzFCrAUP66D8EucIMqSRY+nTm9chacJ6I09IVUnC2Tha4nyFOYoLwsvzmwC
	 V8m7I5czUnAMETlkvNmCXeYvdf4n01Vl4udTxxroGmDMdF3opD80hKqLVCv5v8cAp7xTP
	 3szSewpqxsr8iex1hEj9IPUAiOZOE8MAXe+OXoOLJ57EwWZEPKGtG2Zs0AqT7D54dYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
	b=SfUas/4HjCMhcVFXRAkYza7MlJRumDAWAD7dStN4dH4O1aHpml2m/p94Vzunxq1uKLWZ
	 892XECM0YfSqoiJWRSwdEJ8dwNrW3c4ex7Vb5hhDDm07phV4138MZYTOl6taBu29dm17R
	 AgZYmx3L9ENI4oukYZkbDEjQNGX61kWjzi7S5u4OHYXStoJ8yMRYpGrvLmaOgvuoKXUu1
	 mCV0xKwHTWHHm38vuDQJLupOvtVIrmh/QX+lYwC7fLASIua85eyDnUZBp89/O50AIyWiw
	 kQzQ5jJhvJ7zLFwnuQJHTLzgM7tU1fqWLYL3MS1f8pioCYPAQXS0XC4R37E7JVL33yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FC0606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 19:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso710208f8f.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 11:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794094; x=1798398894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=mbIJ6BFNS+BKmjbFEAqlYBo83VVZqBCF8FzvunksA3GcVC0aoPvKhWVmvu1G1BNWcr
         uglqBwsmsWSxJLEYiXHUGu+geeJRU9t1uqf+nHIjYKqa77TgtLhhBTZaMKVWi5TsNJ+L
         9EL8Ec1pzfic6lYa8J2YiHubzgQkWqMuNI4ARK1KZcjZjKpTZn7SgYDHan1Qq9oeEM6k
         QUeZWCTyassNx1JKkv44iEnrpZrZkww0UVZLPaWidUsgWynwXX4CzjA9jkD5/baviXpS
         qior0WQGZ6RcsqtaQwB+kZAUtnYpaxyKliK5YVZ7DWX0YcmUMS3jQGSoCVqoJimfurxD
         KLuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794094; x=1798398894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=rL5RbUx9atg5z57La/LuC5CmgesnRwD++e9yDj8FRg+ec/rjvH3v0ZgJ6WxcgE3yU2
         r82+MBupztp5KkiD+um9o3hg7pDzET2np3yXRK41VGEg6i8/R569KWMo0ZDhJjgc2vDR
         mB85UbTTlHnmu6wYQM6qswmlR0UpeB7v49C0iGzRpcEsVMWeYFOvHUTOg42DwayuKvY/
         8GsufDwXbLAg0DShSitPrxReT8ZjSV99nLe7JzPeLVc86tkbSEM3AytaRGBjgf5O6g2s
         G12jn2e7KU976ns95FHyHeuNIfka/2tfyYv/2ryACeRYP9eaO5SnfAONYIwgep2hwUtY
         Qvrw==
X-Forwarded-Encrypted: i=1; AL+hErGvs3XkPnFyAIG8pMPm6E8Dtm0JZpzgZACF8/NW+2lypEi48CQtd1SfsVOgx3TZVNCsv74WEVcEqduefg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqac+7s1Rygw54j+6c+nG8Axz4cQBDn8tXGIyKp7w3mtqQVP2g
	qeNihZsohtx6yWUWw2Hy06IEBe3Swh31BBSYlIcjbzO+bzk7e89/my3n
X-Gm-Gg: AZFdTZfODsOEOKRbVxFKy5m6uhnsiYhPIZaP8OMCVEDKfNZYXA1Kq+LXHzQhSr/tcDj
	TfAKyg7Jq0bkf+TV9JxlcBHa2G7vn4m1AkxlTxKCR1eyzfJJ+EQJ5tSprY1tlZmijuzk3CT93Gm
	cp8QdSisbj4hccMogfMYrs4kkG/bV5bwrMoREQrcYW6tMav0ooLr0uB7S+TyYePDirls/kE7qmC
	/jOQb2D3uCutMUvj6hACWASKaMWYfH3/XWc9PLaDWHGtJ/mbuEYL3+AujcTZjO1w357DUAZy6uG
	UB2QV4HdZ3sBlxJQqbLITfe5ho8XS65oDp8r46WxwDPXXcidVVjF65+2ZUsKvulowP4GVS0zIlx
	3/ahv2bfMnmaHTGYqx6iTGW4C8OArSyM97nJx7zgQiAL0/nwna9OkY/R3FRQp1y7CAjp/alPEZz
	52vSOoIOD/aKWur/EUKtl+gsj4jwzMCapANidfWM0vVqvUAuEXGaJYH5EkRb0E4J5ErbeP0w+GN
	H9sjQ013/4Z4RamVepF6wUUVp7d3FNpd5U1YqJm+Kn8IcZnJmgsYac5j9DBAbjkx7wAZa9JhTVw
	Rc5ZUmkcHo4f8VTq4hev1XJk6fZaGZP8F/gUkq+d7l+Hdmt+2l9E1Mb3EZsBGXGLId96ydir++E
	ns076xu2pC0IRew==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr40896515e9.20.1797794094140;
        Sun, 20 Dec 2026 11:14:54 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm135294525e9.3.2026.12.20.11.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:14:53 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Sun, 20 Dec 2026 20:14:37 +0100
Message-ID: <20261220191437.165424-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.56.1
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

RX_COMP1 Switch / RX_COMP2 Switch only stored rx->comp_enabled[].
The hardware compander is programmed in rx_macro_config_compander()
on DAPM PRE_PMU/POST_PMD, so toggling either switch on an already
powered HPH path had no effect until the next power cycle.

Make the switch take effect on a powered path: when the requested
value differs and main_clk_users[comp] > 0, program the live
compander under the DAPM mutex (the lock under which
rx_macro_enable_interp_clk() maintains main_clk_users[]), reusing
the existing DAPM sequences:
- enable: load coefficients, then config_compander(PRE_PMU)
  (clock on, soft reset, COMP_EN=1)
- disable: new rx_macro_compander_disable() helper extracted from
  the POST_PMD path (halt, COMP_EN=0, clock off, halt released)

When the path is down the flag is still only recorded, as before.

This also lets userspace disable the companders as a workaround
for a latch seen on the ASUS Zenbook A16 (UX3607OA, WCD9378):
under fast level swings one HPH channel goes quiet and the other
loud until the path powers down. With the companders genuinely
disabled (COMP_EN=0) the output stays balanced.

Tested on Zenbook A16 with a pumped-tone reproducer (rapid
amplitude swings at constant volume): companders on latches,
toggling off on the live stream stays balanced, toggling back
on latches again. Also confirmed on a second unit with the patch
built into the kernel.

Tested-by: Volodymyr Patuta <fiplox@users.noreply.github.com>
Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
 sound/soc/codecs/lpass-rx-macro.c | 65 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -2165,6 +2165,19 @@
 	return 0;
 }
 
+static void rx_macro_compander_disable(struct snd_soc_component *component,
+				       struct rx_macro *rx, int comp)
+{
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
+	snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
+				      CDC_RX_RXn_COMP_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
+}
+
 static int rx_macro_config_compander(struct snd_soc_component *component,
 				struct rx_macro *rx,
 				int comp, int event)
@@ -2207,16 +2220,8 @@
 					      CDC_RX_RXn_COMP_EN_MASK, 0x1);
 	}
 
-	if (SND_SOC_DAPM_EVENT_OFF(event)) {
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
-		snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
-					      CDC_RX_RXn_COMP_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
-	}
+	if (SND_SOC_DAPM_EVENT_OFF(event))
+		rx_macro_compander_disable(component, rx, comp);
 
 	return 0;
 }
@@ -2443,14 +2448,39 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
 	int value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
 
-	rx->comp_enabled[comp] = value;
+	/* rx_macro_enable_interp_clk() maintains main_clk_users[] under the DAPM
+	 * mutex, so take it to keep the live update consistent with power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/* The path may already be powered: apply the change to the live
+		 * compander instead of only recording the flag for the next
+		 * power-up.
+		 */
+		if (rx->main_clk_users[comp] > 0) {
+			if (value) {
+				rx_macro_load_compander_coeff(component, rx, comp,
+							      SND_SOC_DAPM_PRE_PMU);
+				rx_macro_config_compander(component, rx, comp,
+							  SND_SOC_DAPM_PRE_PMU);
+			} else {
+				rx_macro_compander_disable(component, rx, comp);
+			}
+		}
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
 	return 0;
 }
