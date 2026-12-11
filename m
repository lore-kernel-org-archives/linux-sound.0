Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983414;
	b=AS0wpSW5ZWbhOUuihW85IUfmbtI+HXZKh7ikh/jJAjRHOkVrTvLZp+QYkHpnCHJe7jcM
	 SOcSsgxh3b40N7jUH/L6jgg3nRW0D9rxsIQ0l20Cc9BIbbst62gusnsylNMxpBur+vVXb
	 C5II4dveJvD0WGDpQoBgS5bZayOMlBKenvRtlDWXRJWT6egjCDYxxHwOy7xsX9YqeVp1o
	 w0gYdZ6uG2FX01OnE/M4cgF30+nJSfEOkvXtghdVEWCE3YLibVSsP4FLThLvJJ6uQ+Sou
	 plpG1qYs6dBhuzJaLVO1xxuqVc5GUPG+H1w0p4HWbzzNerrrqaPnJyoo3kFhrNdT1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983414;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=G9jYG6xbCWsf2/eSUgEhQFGYNAgSjKJtESfrrbgp8nw=;
	b=EZJLPPApENBozUV4xVAKrcTqoUPD9vi+To2ZumPJE2ypHnmUwD1rCyxu6PU4MSlp1act
	 OBPKrcsm+pPO8TilF5KeR//NbWbLQ896aCIUp0egURLLHxnwi5gnokkvTaiwG/joTuK1O
	 qAMPMrdCi/Vnn6o1nHvTszxGAT3sLXKOtMQ1+SW5skFcOHlmCTor/BG73en9zCvNj+l3P
	 f/wvrKQnWWjaVq9OcVwcgKhx8nnsqMA4cdNYJJTLsYormIFQLsjzRDydyAqXQYzE+OICC
	 6G+ROzjKWW6akchjyux0dcm/Aq6GVXW0D/Hty60wiahzAr7TdIJ486KnpUL3sst10Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DWRHTNgM;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863B8606A6B2;
	Fri, 11 Dec 2026 10:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863B8606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DWRHTNgM
X-UUID: 1b6e8d60f54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=G9jYG6xbCWsf2/eSUgEhQFGYNAgSjKJtESfrrbgp8nw=;
	b=DWRHTNgMgasoskwfUkSx/LleBc9wSpt2IEeecqZtVkW+ZhTB7n438zPLnopZRHETkMsMT3ORtxoyYmu8ya4lAfxX5zr2OBb4GH4CLtVvthnyG6nrHwKnw4Gu30T0oEyvDreY3HwIG0rISG4OwGAlL+l3Eu6F+3wpTTH7BWpVZlE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0238ff17-31e8-44ef-90b6-2686de9c80f0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:7597accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b6e8d60f54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 294129712; Fri, 11 Dec 2026 18:03:26 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:24 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 14/15] ASoC: mediatek: mt8901: set the card SSID from the machine parameters
Date: Fri, 11 Dec 2026 18:03:19 +0800
Message-ID: <20261211100320.55882-15-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

The Cirrus CS35L56 amplifiers select their firmware and speaker tuning
by a system name. On x86 the ASoC core derives it from the sound card's
PCI subsystem ID. This card has no PCI parent and no cirrus,firmware-uid
property, so the amplifiers run their ROM firmware with no tuning on
every platform that uses them.

The platform firmware does publish the OEM subsystem ID as ACPI _SUB,
on the SoundWire manager node or on the AFE node, written in SUBSYS
order (device first, vendor last). The SoundWire manager reads it and
passes it in the machine parameters. Hand it to the card with
snd_soc_card_set_pci_ssid(), so the codec drivers build the same
"<vendor><device>" firmware names as on x86 and the tuning files can be
published under the usual linux-firmware layout.

Platforms without a _SUB keep the current behaviour.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index 8b27474e795d..5b57c6bae878 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -12,6 +12,7 @@
 #include <linux/module.h>
 #include <sound/soc.h>
 #include <sound/soc-acpi.h>
+#include <sound/soc-card.h>
 #include <sound/soc_sdw_utils.h>
 
 static int dmic_settle_ms = -1;
@@ -534,6 +535,10 @@ static int mt8901_card_probe(struct platform_device *pdev)
 	card->num_dapm_routes = ARRAY_SIZE(mt8901_card_routes);
 
 	snd_soc_card_set_drvdata(card, ctx);
+	if (mach->mach_params.subsystem_id_set)
+		snd_soc_card_set_pci_ssid(card,
+					  mach->mach_params.subsystem_vendor,
+					  mach->mach_params.subsystem_device);
 
 	/* reset amp_num to ensure amp_num++ starts from 0 in each probe */
 	for (i = 0; i < ctx->codec_info_list_count; i++)
-- 
2.45.2

