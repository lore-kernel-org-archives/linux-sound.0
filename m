Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753278;
	b=C4RGEL/4abemiiOoUcO8SCTtMqQNOHkMRX7paporl8Kk7tH7/F73ahdw9K5J2XWQpjFJ
	 R6EZES82CgaZcvsVtOOsoIRNPSCvdyN2P7bSxptTGFHepBCLjB5PYndtCkHGlp2dpqqMX
	 dNi2WdCWBcJgQnX8c6MrVsSXBBrxz1cUQsq/cxV2DyZexAmeGwb2ob1rT8NH3iSXBD3zt
	 VUJ0j4NCvTkxxdNtTPrRuQVPKfQsjq+yRWl6eMNJ4XxuWZ81R6UWC0wZAdklI6KXsm/bk
	 Sy6PPilQ5c97Vg8UAZqH5OVz2OXG7yYZO/IYjbVgbrdAT0wvCq3FBIBjAkX6lE24RIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753278;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=uIkZSwH7dPm9cfoDaVy6dSPVVDd8wU5ss+YKAPmCf7E=;
	b=V42OdZqJMOtFMnHFICk6N1vD8jA/BtXRYxw5X7rHX/Qabo29WOmK2LUAWuvHfnxL2o9v
	 02xtLwTQbC+qE09CcN6VyZ44/JYOzNOA+YpY1mizh1gPl/gpmqA90LBZAU1AKVl2D9R7n
	 1cPZ7iLO0pPkExFIDjjBuiWyp84s+q76woxfTzVBRXCYycTR9Xt8O9mjMetpVMMJnLdvX
	 pWnH0yBJR3DmzaMZFDWVvaH3+8IRbk7kFbebvbt2MsRrUhxdRGfNskQyMZODgf5mXMWaK
	 WEQf780mIwnWKpf06YWiG9/Qr+qt2b98uUlO3DPQeM5Jee9h7jWn3aSP3YTcVl7mm4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=gFGE5aSU;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3635606A31D;
	Tue,  8 Dec 2026 18:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3635606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=gFGE5aSU
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jkRlX2T3wzKnDX;
	Tue, 08 Dec 2026 19:07:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796753272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uIkZSwH7dPm9cfoDaVy6dSPVVDd8wU5ss+YKAPmCf7E=;
	b=gFGE5aSUydnMz4kdDXxtzmthHQ7on5qEICtmmPG6NjWM3qH8Lpk9dz2pFg5Smqs9zAb9WR
	ukcIoEizUjubqJCjFGJDl62VRsxe0fHG6QuUEK+ghOxcFVUQzigpc0li3RfpskIIwX+yl2
	qeLbwUer90E4v/yiWUL4U8If1Jxw/AOleh8/wxYFqsn7G2onb1x8CHFtGpUrilpqQ8cuiA
	abxpyCnhb9wq9osOwV/pe3TDT8NMrOK+UirNQGkiITYgb36diifI9ESw+iLUTKJm+kzvwt
	K1D9xAU0sLpvz9icTaKr9WEQZtEdMCj8bWF3wYlxWaIYHbBGC2kkSYsHkeO6dA==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: codecs: nau8310: remove unused variable
Date: Tue,  8 Dec 2026 19:06:31 +0100
Message-ID: <20261208180631.2363980-2-manuelebnerli@mailbox.org>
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
X-MBO-RS-META: r74a8f8eipcd53f9k9u544ym4juueo5m
X-MBO-RS-ID: 65b1b2e0813cd3810f3

Remove unused variable ret. Reported by coccicheck.

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
[v2]
  Fix own code.

[v1]
 https://lore.kernel.org/all/20261208172350.2308855-2-manuelebnerli@mailbox.org/
---
 sound/soc/codecs/nau8310.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index 257b538f6b..712e86ca5f 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1311,7 +1311,6 @@ void nau8310_software_reset(struct regmap *regmap)
 
 static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
 {
-	int ret = 0;
 	struct snd_soc_component *cp = snd_soc_dapm_to_component(nau8310->dapm);
 
 	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
@@ -1323,7 +1322,7 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
 	nau8310->load_fw_done = false;
 	schedule_work(&nau8310->load_fw_work);
 
-	return ret;
+	return 0;
 }
 
 static void nau8310_load_fw_work(struct work_struct *work)
-- 
2.56.0

