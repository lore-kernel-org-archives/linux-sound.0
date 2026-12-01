Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152337;
	b=4ZvTXUl2AcKoY8ZXtgvwVyIlBoUdqrid3+jhn7JmlB2SwlxFgLgYHDuatqxYmp+P+RqM
	 reGhdgAffZ86DiQqtPa6S688m/4hb7NYjX6vmi1Xt/7q98P/AkQ8JB3boocqrFJMa3GyP
	 4OAsbr2mJUO/v+6ycjLRVdzn/pCTCauVqk27m0xurefZnYtZJNPUZPyZMC3ZZHKTvQrR3
	 m6TMmCspszWCSmahmeIXT5GahDbVYBixbC+ZOB1hwyeW9h7+SJ2pefeirRuWPMXkaClWD
	 pzXDZm34gd6hXZHCpdZoyhTsFT10iGzED7lsecGsrATPGveSKY6SEh7llY4+VVpLt0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152337;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F2WYa01Xa1D1l80dC5gHwXqgLdpdawNLz9ZjZOiCpyY=;
	b=W27/mhx40J5/LoyAFj8o6sThal0SqZdFUFPS0srELVgtBcMryjN1M1UnPs2QpxeiVBpi
	 aPh1c3VgTM8am93qutVtZjK/gOHLswcv+rmPv5UdWeqPSoV2Lzyf+EEL89Ro+faSIgCCP
	 f7nVSXWAyRRwk/gUDwJuiHiKHDMpb5aq7XRVd8MgbhPhBSypgsnJyBSUl61NBPEE5Dl8v
	 HDuZLVUoX2OPyORiF2H8aAc39ZdLMeNqwb3u/eSz16EL9P2KGxjKOzVqRvtHZtHM0Z/ph
	 I/MtioQmFnyO0Yp6BIFS5gbhVkzBXAxe4rPa3p09yp/BIZ+lZRZgrVCfzQNQyyQQ9rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9Hbm8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F63606A682;
	Tue,  1 Dec 2026 19:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9Hbm8F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152337;
	b=LN+hfoVZpKiCaau2wMlwomrwZrSn+cu4zaKiNEnSXEOjVew7c3N4H0BZ2zAAGE2inA/h
	 r+3VKs5getDSXpKKJISQuHTHvHeLdD/wk8ElmNh1BC0uvxqQMFb1+wnnQZhpABlLp8w7p
	 ZxwroOquQj8mPaNP/Y0m0MepsiVq/8QoA+e1sjIqk+1m3eU/Z1RK6+6/BjrIVLN/Wg/d/
	 yMSKvC0pU1Esot6gP8H/XNOsuyi+RWHIxlza7nyk6ZehS7VcBQ2N83PwqM5kCPcKg9/2U
	 YIy17epEqy336lNKoKUnzQ3jzVm5SINyMjE0Tu18DyQvUTPY9Aadue58LimV/LlLpQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F2WYa01Xa1D1l80dC5gHwXqgLdpdawNLz9ZjZOiCpyY=;
	b=HpwI3cXb3MrUHuEkocDnnMeHbyHtZ1cT7TIWohLlXFc0zDiw0+RqZsk5s/PvVNLyghmf
	 szCpRIsykjoqOKLkJQAnnDhTBEc9hg5Ha0NbVJLGuBERatoIkBoZJMaUjYuTNSCGgJAck
	 2kGOZzjx9Ye5c2QYN4vrvL5A59IjzHAidQzFHPEOyOGEtL65gaKfrqsS6xhrph8Amt2ri
	 H8QrHQfNSOeltQH4khr+LiBXxoZbZOXtVJ+U5OWbVTJetFRQLNZUYvL/0UxmhXujTcB+6
	 a9dRUD0z5n5RQVmM09mJz+8Sy4E0dgJA9I1aYnFPqnszSfm1I0TaDruC7VGkblmbaHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5D4B1F0089C;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152336;
	bh=F2WYa01Xa1D1l80dC5gHwXqgLdpdawNLz9ZjZOiCpyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lg9Hbm8FVfFw1C4NHghH5AxbJDZA36ePUS69WPHXQEsy2r6t3rGSYLxoWo5q9f2ka
	 VPKcGNu/ZrSIpfce+pqCutjOOEx15NgNtMKifuq5T1rn/Trfl/EHIQu+Z4pg5X75zc
	 1HGcRq1jAsQy/EKHbWxFtDIQbaanR3wwWOUuBb5Bw2Aa57P0/2IGmoSItI5DyTn9MW
	 L4ksztRIrUy2ElT2YKBywuKyqydQeKDieKDajkMy0eg2jGg4o5yuYA5yMTA/U629h1
	 q8YASCFMcaxYBQwijQyUxk6bCXlkVuwJPR4Z4Py7QyI47RqIrl9F50lTUv3rQCwFZc
	 mHMcEfVwYXe9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61DF14EF7D;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:12:00 +0400
Subject: [PATCH 4/4] ASoC: ux500: Do not allocate the DMA data on every DAI
 probe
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
Message-Id: <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=2311;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=L6MqdbIStayw2TTOuOHyfHRgdF9zd40ivwu+5XN/cM4=;
 b=RfTgqUCdHCMND2MN2rKn6jL0xv2w96RfREZjYVXGPeWqME5b+4gYoeLPGbHx0M6hWxYsx9X8e
 FOOE86OSIDaC8jrRV/sZ8h9FqW/W5EYUgfdkprReKDCU7uHLieEjg/n
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ux500_msp_dai_of_probe() is the DAI probe callback and runs every
time a sound card binds the MSP DAI. It allocates the playback and
capture struct snd_dmaengine_dai_dma_data with devm_kzalloc_obj() on
the MSP platform device, so the two allocations are released only
when that device is unbound and every card bind adds two more.

Keep the two structures in struct ux500_msp_i2s_drvdata, which lives
as long as the platform device is bound, and only fill them in the
DAI probe.

Fixes: f382acbe163a ("ASoC: ux500: Store DMA data in the DAI differently in the pdata and DT case")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/ux500/ux500_msp_dai.c | 9 ++-------
 sound/soc/ux500/ux500_msp_dai.h | 4 ++++
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/sound/soc/ux500/ux500_msp_dai.c b/sound/soc/ux500/ux500_msp_dai.c
index a8ad64e91936..d191298a6574 100644
--- a/sound/soc/ux500/ux500_msp_dai.c
+++ b/sound/soc/ux500/ux500_msp_dai.c
@@ -602,13 +602,8 @@ static int ux500_msp_dai_of_probe(struct snd_soc_dai *dai)
 	struct snd_dmaengine_dai_dma_data *playback_dma_data;
 	struct snd_dmaengine_dai_dma_data *capture_dma_data;
 
-	playback_dma_data = devm_kzalloc_obj(dai->dev, *playback_dma_data);
-	if (!playback_dma_data)
-		return -ENOMEM;
-
-	capture_dma_data = devm_kzalloc_obj(dai->dev, *capture_dma_data);
-	if (!capture_dma_data)
-		return -ENOMEM;
+	playback_dma_data = &drvdata->playback_dma_data;
+	capture_dma_data = &drvdata->capture_dma_data;
 
 	playback_dma_data->addr = drvdata->msp->tx_rx_addr;
 	capture_dma_data->addr = drvdata->msp->tx_rx_addr;
diff --git a/sound/soc/ux500/ux500_msp_dai.h b/sound/soc/ux500/ux500_msp_dai.h
index 7e63e8c0b5b4..d5d9ec6b120f 100644
--- a/sound/soc/ux500/ux500_msp_dai.h
+++ b/sound/soc/ux500/ux500_msp_dai.h
@@ -13,6 +13,8 @@
 #include <linux/types.h>
 #include <linux/spinlock.h>
 
+#include <sound/dmaengine_pcm.h>
+
 #include "ux500_msp_i2s.h"
 
 #define UX500_NBR_OF_DAI	4
@@ -40,6 +42,8 @@ struct ux500_msp_i2s_drvdata {
 	unsigned int rx_mask;
 	int slots;
 	int slot_width;
+	struct snd_dmaengine_dai_dma_data playback_dma_data;
+	struct snd_dmaengine_dai_dma_data capture_dma_data;
 
 	/* Clocks */
 	unsigned int master_clk;

-- 
Git-157)


