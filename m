Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983411;
	b=pC5mRLUMQ0A+CIGmNNPAz9cC7UdSiEVZfkNUkOSPjXiUaKtdyP6y0E7yszsZVTR45ZyQ
	 jkaueXbPfH10hk8qHCODf3pnAhWSTG+v7qWe2bhQd9K+5hjMfFGs3FjPgHZNRg9p78iOP
	 7Mkr30lEzmO6FMjgxE+CjaASDwz6s9LeizZFljE2gPT/RTkFeDeBoeZSUlLIOLI6pgtEo
	 sv3gSZlnZiYIfGNV5xyYw7ZmJDDaC4g6QUXHuoeckVea7M+JWjGt/gNAdIFJNU6jZLRG7
	 TTlOtG9MgRPHZhYsiqWL6IiJ0b6XE5cLmzu7LNHQUI8b1QcN4Ij7wCq/zQyOsTSr4Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983411;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=ZL0p37DTCS9AEm0DnXy0GwlHT/H17SsszWPMzrSuJ3w=;
	b=EFtBykIpt+FatXiqY4XSwET0aK3G10LkTiqgVUztopBpIwmHjDW5plUX+M3oh5SAYOz1
	 ttksqbKETpE6oIZfjAsTzyyg3q75qJ389NpLYTX6tZRuhYStoGfw9P3PzC/UG9cS6qJrQ
	 +OhQtaDJmK67w5vQ02upQ4/xTUQFUKSwS0jvz59D+q8WHrUwRnZcIzHjV9D7k/bFyMgX2
	 XQV3rwNrtzgx3xBXr99Dc8kLmybrB7dzUSkkfYg/qAIkbPP6r+YPMskmT+UWK8wkuTuJG
	 zVwhfntnSQUX8sgDp9XB41uT+YmkPjVcSaoL0Qw//G5//7ORT5l63HxP5ev4NRtNyog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=VWSSQHoJ;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2F1606A31A;
	Fri, 11 Dec 2026 10:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=VWSSQHoJ
X-UUID: 1a5aeb6cf54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=ZL0p37DTCS9AEm0DnXy0GwlHT/H17SsszWPMzrSuJ3w=;
	b=VWSSQHoJXGuTnI5g4E9HFuqwynLRpxxZFJwxxXWHrwSoZ4mnsEn8tAtBN9zoc/3liLKrOb+Ssx+hQvQ1skO9Kh9IDSW7EPmbyT4S0iHM6ewxG+jkeGC8loaORaJDi8JYgSbiVBMnYk4BwjzNlC2/R1Jz8tnhvdj3+o/sSTT9Vg0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:901bfdd2-5edb-47f3-9d17-d1eb61cea541,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e4b26770-85e1-40b9-ba07-dd666f8f1ed6,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a5aeb6cf54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1528296294; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 01/15] ASoC: mediatek: common: add memif and IRQ parameters
Date: Fri, 11 Dec 2026 18:03:06 +0800
Message-ID: <20261211100320.55882-2-trevor.wu@mediatek.com>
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

Some newer MediaTek AFE hardware needs more per-memif and per-IRQ
control than the common data structures can describe:

 - a maximum burst length and a clock domain selection per memif
 - a "one heart" mode select per memif
 - a clock domain select and a mask register per IRQ

Add the corresponding fields to struct mtk_base_memif_data and
struct mtk_base_irq_data. They are unused by existing drivers: those
leave the new fields at zero, and the drivers that will use them
check the register fields for a negative value before touching them.

Also program the channel number register from mtk_memif_set_channel()
when the memif describes one, so each driver no longer has to do it
itself in its hw_params callback. The register is only written when
ch_num_reg is positive, so drivers that do not set it are unaffected.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/common/mtk-afe-fe-dai.c |  5 +++++
 sound/soc/mediatek/common/mtk-base-afe.h   | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-afe-fe-dai.c b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
index 54d760a0b9e3..34a6990c4941 100644
--- a/sound/soc/mediatek/common/mtk-afe-fe-dai.c
+++ b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
@@ -461,6 +461,11 @@ int mtk_memif_set_channel(struct mtk_base_afe *afe,
 	struct mtk_base_afe_memif *memif = &afe->memif[id];
 	unsigned int mono;
 
+	if (memif->data->ch_num_reg > 0)
+		mtk_regmap_update_bits(afe->regmap, memif->data->ch_num_reg,
+				       memif->data->ch_num_maskbit, channel,
+				       memif->data->ch_num_shift);
+
 	if (memif->data->mono_shift < 0)
 		return 0;
 
diff --git a/sound/soc/mediatek/common/mtk-base-afe.h b/sound/soc/mediatek/common/mtk-base-afe.h
index b5300c9ed415..c56c066bac52 100644
--- a/sound/soc/mediatek/common/mtk-base-afe.h
+++ b/sound/soc/mediatek/common/mtk-base-afe.h
@@ -72,6 +72,16 @@ struct mtk_base_memif_data {
 	int minlen_reg;
 	int minlen_mask;
 	int minlen_shift;
+	int maxlen_reg;
+	int maxlen_mask;
+	int maxlen_shift;
+	int domain_reg;
+	int domain_shift;
+	int domain_mask;
+	/* one heart mode */
+	int one_heart_mode_sel_reg;
+	int one_heart_mode_shift;
+	int one_heart_mode_mask_shift;
 };
 
 struct mtk_base_irq_data {
@@ -87,6 +97,11 @@ struct mtk_base_irq_data {
 	int irq_clr_reg;
 	int irq_clr_shift;
 	int irq_status_shift;
+	int irq_domain_reg;
+	int irq_domain_shift;
+	int irq_domain_maskbit;
+	int irq_mask_reg;
+	int irq_mask_shift;
 };
 
 struct device;
-- 
2.45.2

