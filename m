Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983414;
	b=xW4yBvshKhP5/2L2Reg0zlCmChXTqObOi87Rd0gNiRXuRu+9wcifQmjD7Mo3PwLQKJBb
	 A4MbJNe7AnVvnTZFImP3lVW0mY1IqxR5ibyLTCnKTYPDk1fY7DiGnQqkJImAqLxb+KV0d
	 pBkocnu4twP8ww4727Y+zHn37C2uAjhBBdG/IC5KfgR0dhwvy6hgmU5gjpyd/bSgkB9h+
	 PB0B5jbVmoI+qVbHGvCQ8JjtG68vz/BcOQRlnKCJvz8nzjD4OvwA5GZaxY1mMczXu28J8
	 iX2geC5LRzsO3uOxlbLJGrk5MauX3c24eXPCd1BpAOUdfUifRgBIo4gNOqkcyAlZjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983414;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=MlCMqC44JqHppJHq95YWzqt46yxTZMgBj777Jxi5odc=;
	b=4AV04whRngB1CojxySFwTOtUhUVxE05fFppRzB0j88jK5mrkPnOVK7yZqwV+H7/a5mRu
	 2xbuVGTko9STFw8I/vApKVmDc4UHUdUk7UlQk29VrffeoY6tHLTcycKxsjNpMiRziAwDO
	 AGMq6WjQJ0Idsb2DF9rKPoW07at+MMUy1trljApcLUo/9pB9BZPIqhOsj1+7kJzu2hdjL
	 zhAKkAxTXBo7zUtC/HO/f6cNTtq4gOSkikq+ppKXmsHGfcaAgyyoN8eoU1qrSK0/mD+7x
	 2Z6zb6KtxXHTLHgWD+CYZMqClOJQzfyW5dGOE62YSXD09D/Cpq1VRBEF3UkDqML+z+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="r31Wtas/";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81528606A6B1;
	Fri, 11 Dec 2026 10:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81528606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=r31Wtas/
X-UUID: 1a9d05e2f54a11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=MlCMqC44JqHppJHq95YWzqt46yxTZMgBj777Jxi5odc=;
	b=r31Wtas/vZJgItkyeS3jmaVJC/9v5mzryMzVtKO0WXoXLGXka41iGNz5PrElruq8iQSEdWb8oni78om9n6AvLm1AUcArYgxzWEpPn8dBp4/P7lnOb/BgnIMTrK2pd/cC/RpVYZ2QBCpdXM1eBYXkZccFXEbEVD9ViZBfP94FfSY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:dabf9f74-a7da-4b76-a3d1-a23c41ce6277,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:193e21c1-388d-4d42-8e10-c447c0712be5,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a9d05e2f54a11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1815641908; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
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
Subject: [PATCH 10/15] ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
Date: Fri, 11 Dec 2026 18:03:15 +0800
Message-ID: <20261211100320.55882-11-trevor.wu@mediatek.com>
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

Add the memif and IRQ data tables, the regmap configuration with its
volatile register check, the AFE IRQ handler, the registration of the
memif DAIs and the register initialization.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c | 564 +++++++++++++++++++++
 1 file changed, 564 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index bdbeb714b7e3..d4866ff2bdcc 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -17,6 +17,8 @@
 #define STEREO_CH 2
 #define CLK_RATE_26M		26000000
 #define CM_UPDATE_CNT_OFFSET	10
+#define MT8901_MEMIF_MINLEN 64
+#define MT8901_MEMIF_MAXLEN 64
 #define MT8901_CM0_MAX_CH 8
 #define MT8901_CM1_MAX_CH 16
 #define MT8901_CM2_MAX_CH 32
@@ -1171,3 +1173,565 @@ static const struct snd_soc_dapm_route mt8901_memif_routes[] = {
 	{"O026", "I186 Switch", "I186"},
 	{"O027", "I187 Switch", "I187"},
 };
+
+#define MT8901_MEMIF_DL(n) \
+[MT8901_AFE_MEMIF_DL##n] = { \
+	.name = "DL" #n, \
+	.id = MT8901_AFE_MEMIF_DL##n, \
+	.reg_ofs_base = AFE_DL##n##_BASE, \
+	.reg_ofs_cur = AFE_DL##n##_CUR, \
+	.reg_ofs_end = AFE_DL##n##_END, \
+	.reg_ofs_base_msb = AFE_DL##n##_BASE_MSB, \
+	.reg_ofs_cur_msb = AFE_DL##n##_CUR_MSB, \
+	.reg_ofs_end_msb = AFE_DL##n##_END_MSB, \
+	.fs_reg = AFE_DL##n##_CON0, \
+	.fs_shift = DL_SEL_FS_SFT, \
+	.fs_maskbit = DL_SEL_FS_MASK, \
+	.mono_reg = AFE_DL##n##_CON0, \
+	.mono_shift = DL_MONO_SFT, \
+	.enable_reg = AFE_DL##n##_CON0, \
+	.enable_shift = DL_ON_SFT, \
+	.hd_reg = AFE_DL##n##_CON0, \
+	.hd_shift = DL_HD_MODE_SFT, \
+	.hd_align_reg = AFE_DL##n##_CON0, \
+	.hd_align_mshift = 2, \
+	.pbuf_reg = AFE_DL##n##_CON0, \
+	.pbuf_shift = DL_PBUF_SIZE_SFT, \
+	.pbuf_mask = GENMASK(1, 0), \
+	.minlen_reg = AFE_DL##n##_CON0, \
+	.minlen_shift = DL_MINLEN_SFT, \
+	.minlen_mask = GENMASK(1, 0), \
+	.ch_num_reg = -1, \
+	.ch_num_shift = 0, \
+	.ch_num_maskbit = 0, \
+	.maxlen_reg = AFE_DL##n##_CON0, \
+	.maxlen_shift = DL_MAXLEN_SFT, \
+	.maxlen_mask = GENMASK(1, 0), \
+	.domain_reg = AFE_DL##n##_CON0, \
+	.domain_shift = DL_SEL_DOMAIN_SFT, \
+	.domain_mask = DL_SEL_DOMAIN_MASK, \
+	.one_heart_mode_sel_reg = AFE_DL##n##_CON0, \
+	.one_heart_mode_shift = DL_ONE_HEART_SEL_SFT, \
+	.one_heart_mode_mask_shift = DL_ONE_HEART_SEL_MASK_SFT, \
+}
+
+/* MT8901_MEMIF_UL(n) is the same idea for ULn (n = 0..5). */
+#define MT8901_MEMIF_UL(n) \
+[MT8901_AFE_MEMIF_UL##n] = { \
+	.name = "UL" #n, \
+	.id = MT8901_AFE_MEMIF_UL##n, \
+	.reg_ofs_base = AFE_VUL##n##_BASE, \
+	.reg_ofs_cur = AFE_VUL##n##_CUR, \
+	.reg_ofs_end = AFE_VUL##n##_END, \
+	.reg_ofs_base_msb = AFE_VUL##n##_BASE_MSB, \
+	.reg_ofs_cur_msb = AFE_VUL##n##_CUR_MSB, \
+	.reg_ofs_end_msb = AFE_VUL##n##_END_MSB, \
+	.fs_reg = AFE_VUL##n##_CON0, \
+	.fs_shift = VUL_SEL_FS_SFT, \
+	.fs_maskbit = VUL_SEL_FS_MASK, \
+	.mono_reg = AFE_VUL##n##_CON0, \
+	.mono_shift = VUL_MONO_SFT, \
+	.enable_reg = AFE_VUL##n##_CON0, \
+	.enable_shift = VUL_ON_SFT, \
+	.hd_reg = AFE_VUL##n##_CON0, \
+	.hd_shift = VUL_HD_MODE_SFT, \
+	.hd_align_reg = AFE_VUL##n##_CON0, \
+	.hd_align_mshift = VUL_HALIGN_SFT, \
+	.minlen_reg = AFE_VUL##n##_CON0, \
+	.minlen_shift = UL_MINLEN_SFT, \
+	.minlen_mask = GENMASK(1, 0), \
+	.ch_num_reg = -1, \
+	.ch_num_shift = 0, \
+	.ch_num_maskbit = 0, \
+	.maxlen_reg = AFE_VUL##n##_CON0, \
+	.maxlen_shift = UL_MAXLEN_SFT, \
+	.maxlen_mask = GENMASK(1, 0), \
+	.domain_reg = AFE_VUL##n##_CON0, \
+	.domain_shift = VUL_SEL_DOMAIN_SFT, \
+	.domain_mask = VUL_SEL_DOMAIN_MASK, \
+}
+
+#define MT8901_MEMIF_VUL_CM(n) \
+[MT8901_AFE_MEMIF_VUL_CM##n] = { \
+	.name = "VUL_CM" #n, \
+	.id = MT8901_AFE_MEMIF_VUL_CM##n, \
+	.reg_ofs_base = AFE_VUL_CM##n##_BASE, \
+	.reg_ofs_cur = AFE_VUL_CM##n##_CUR, \
+	.reg_ofs_end = AFE_VUL_CM##n##_END, \
+	.reg_ofs_base_msb = AFE_VUL_CM##n##_BASE_MSB, \
+	.reg_ofs_cur_msb = AFE_VUL_CM##n##_CUR_MSB, \
+	.reg_ofs_end_msb = AFE_VUL_CM##n##_END_MSB, \
+	.fs_reg = -1, \
+	.fs_shift = 0, \
+	.fs_maskbit = 0, \
+	.mono_reg = -1, \
+	.mono_shift = 0, \
+	.int_odd_flag_reg = AFE_VUL_CM##n##_CON0, \
+	.int_odd_flag_shift = 0, \
+	.enable_reg = AFE_VUL_CM##n##_CON0, \
+	.enable_shift = 28, \
+	.hd_reg = AFE_VUL_CM##n##_CON0, \
+	.hd_shift = 4, \
+	.hd_align_reg = AFE_VUL_CM##n##_CON0, \
+	.hd_align_mshift = 7, \
+	.agent_disable_reg = -1, \
+	.agent_disable_shift = 0, \
+	.ch_num_reg = -1, \
+	.ch_num_shift = 0, \
+	.ch_num_maskbit = 0, \
+	.msb_reg = -1, \
+	.msb_shift = 0, \
+	.msb_end_reg = -1, \
+	.msb_end_shift = 0, \
+	.minlen_reg = AFE_VUL_CM##n##_CON0, \
+	.minlen_shift = UL_CM_MINLEN_SFT, \
+	.minlen_mask = GENMASK(1, 0), \
+	.maxlen_reg = AFE_VUL_CM##n##_CON0, \
+	.maxlen_shift = UL_CM_MAXLEN_SFT, \
+	.maxlen_mask = GENMASK(1, 0), \
+}
+
+static const struct mtk_base_memif_data memif_data[MT8901_AFE_MEMIF_NUM] = {
+	MT8901_MEMIF_DL(0),
+	MT8901_MEMIF_DL(1),
+	MT8901_MEMIF_DL(2),
+	MT8901_MEMIF_DL(3),
+	MT8901_MEMIF_DL(4),
+	MT8901_MEMIF_DL(5),
+	[MT8901_AFE_MEMIF_DL_24CH_0] = {
+		.name = "DL_24CH",
+		.id = MT8901_AFE_MEMIF_DL_24CH_0,
+		.reg_ofs_base = AFE_DL_24CH_BASE,
+		.reg_ofs_cur = AFE_DL_24CH_CUR,
+		.reg_ofs_end = AFE_DL_24CH_END,
+		.reg_ofs_base_msb = AFE_DL_24CH_BASE_MSB,
+		.reg_ofs_cur_msb = AFE_DL_24CH_CUR_MSB,
+		.reg_ofs_end_msb = AFE_DL_24CH_END_MSB,
+		.fs_reg = AFE_DL_24CH_CON0,
+		.fs_shift = DL_SEL_FS_SFT,
+		.fs_maskbit = DL_SEL_FS_MASK,
+		.mono_reg = -1,
+		.mono_shift = 0,
+		.enable_reg = AFE_DL_24CH_CON0,
+		.enable_shift = 31,
+		.hd_reg = AFE_DL_24CH_CON0,
+		.hd_shift = DL_HD_MODE_SFT,
+		.hd_align_reg = AFE_DL_24CH_CON0,
+		.hd_align_mshift = 2,
+		.ch_num_reg = AFE_DL_24CH_CON0,
+		.ch_num_shift = 24,
+		.ch_num_maskbit = GENMASK(5, 0),
+		.pbuf_reg = AFE_DL_24CH_CON0,
+		.pbuf_shift = DL_PBUF_SIZE_SFT,
+		.pbuf_mask = GENMASK(1, 0),
+		.minlen_reg = AFE_DL_24CH_CON0,
+		.minlen_shift = DL_MINLEN_SFT,
+		.minlen_mask = GENMASK(1, 0),
+		.maxlen_reg = AFE_DL_24CH_CON0,
+		.maxlen_shift = DL_MAXLEN_SFT,
+		.maxlen_mask = GENMASK(1, 0),
+		.domain_reg = AFE_DL_24CH_CON0,
+		.domain_shift = DL_SEL_DOMAIN_SFT,
+		.domain_mask = DL_SEL_DOMAIN_MASK,
+		.one_heart_mode_sel_reg = AFE_DL_24CH_CON0,
+		.one_heart_mode_shift = DL_ONE_HEART_SEL_SFT,
+		.one_heart_mode_mask_shift = DL_ONE_HEART_SEL_MASK_SFT,
+	},
+	MT8901_MEMIF_UL(0),
+	MT8901_MEMIF_UL(1),
+	MT8901_MEMIF_UL(2),
+	MT8901_MEMIF_UL(3),
+	MT8901_MEMIF_UL(4),
+	MT8901_MEMIF_UL(5),
+
+	MT8901_MEMIF_VUL_CM(0),
+	MT8901_MEMIF_VUL_CM(1),
+	MT8901_MEMIF_VUL_CM(2),
+};
+
+#define MT8901_AFE_IRQ(n) \
+[MT8901_AFE_IRQ_##n] = { \
+	.id = MT8901_AFE_IRQ_##n, \
+	.irq_cnt_reg = AFE_IRQ##n##_MCU_CFG1, \
+	.irq_cnt_shift = 0, \
+	.irq_cnt_maskbit = GENMASK(23, 0), \
+	.irq_fs_reg = AFE_IRQ##n##_MCU_CFG0, \
+	.irq_fs_shift = 4, \
+	.irq_fs_maskbit = GENMASK(4, 0), \
+	.irq_en_reg = AFE_IRQ##n##_MCU_CFG0, \
+	.irq_en_shift = 0, \
+	.irq_clr_reg = AFE_IRQ##n##_MCU_CFG1, \
+	.irq_clr_shift = 31, \
+	.irq_status_shift = n, \
+	.irq_domain_reg = AFE_IRQ##n##_MCU_CFG0, \
+	.irq_domain_shift = 9, \
+	.irq_domain_maskbit = 0x7, \
+	.irq_mask_reg = AFE_IRQ_MCU_EN, \
+	.irq_mask_shift = n, \
+}
+
+static const struct mtk_base_irq_data irq_data[MT8901_AFE_IRQ_NUM] = {
+	MT8901_AFE_IRQ(0),
+	MT8901_AFE_IRQ(1),
+	MT8901_AFE_IRQ(2),
+	MT8901_AFE_IRQ(3),
+	MT8901_AFE_IRQ(4),
+	MT8901_AFE_IRQ(5),
+	MT8901_AFE_IRQ(6),
+	MT8901_AFE_IRQ(7),
+	MT8901_AFE_IRQ(8),
+	MT8901_AFE_IRQ(9),
+	MT8901_AFE_IRQ(10),
+	MT8901_AFE_IRQ(11),
+	MT8901_AFE_IRQ(12),
+	MT8901_AFE_IRQ(13),
+	MT8901_AFE_IRQ(14),
+	MT8901_AFE_IRQ(15),
+	MT8901_AFE_IRQ(16),
+	MT8901_AFE_IRQ(17),
+	MT8901_AFE_IRQ(18),
+	MT8901_AFE_IRQ(19),
+	MT8901_AFE_IRQ(20),
+	MT8901_AFE_IRQ(21),
+};
+
+static const int mt8901_afe_memif_const_irqs[MT8901_AFE_MEMIF_NUM] = {
+	[MT8901_AFE_MEMIF_DL0] = MT8901_AFE_IRQ_0,
+	[MT8901_AFE_MEMIF_DL1] = MT8901_AFE_IRQ_1,
+	[MT8901_AFE_MEMIF_DL2] = MT8901_AFE_IRQ_2,
+	[MT8901_AFE_MEMIF_DL3] = MT8901_AFE_IRQ_3,
+	[MT8901_AFE_MEMIF_DL4] = MT8901_AFE_IRQ_4,
+	[MT8901_AFE_MEMIF_DL5] = MT8901_AFE_IRQ_5,
+	[MT8901_AFE_MEMIF_DL_24CH_0] = MT8901_AFE_IRQ_6,
+	[MT8901_AFE_MEMIF_UL0] = MT8901_AFE_IRQ_7,
+	[MT8901_AFE_MEMIF_UL1] = MT8901_AFE_IRQ_8,
+	[MT8901_AFE_MEMIF_UL2] = MT8901_AFE_IRQ_9,
+	[MT8901_AFE_MEMIF_UL3] = MT8901_AFE_IRQ_10,
+	[MT8901_AFE_MEMIF_UL4] = MT8901_AFE_IRQ_11,
+	[MT8901_AFE_MEMIF_UL5] = MT8901_AFE_IRQ_12,
+	[MT8901_AFE_MEMIF_VUL_CM0] = MT8901_AFE_IRQ_13,
+	[MT8901_AFE_MEMIF_VUL_CM1] = MT8901_AFE_IRQ_14,
+	[MT8901_AFE_MEMIF_VUL_CM2] = MT8901_AFE_IRQ_15,
+};
+
+static bool mt8901_is_volatile_reg(struct device *dev, unsigned int reg)
+{
+	/* registers with read-only bits cannot be cached */
+	switch (reg) {
+	/* AUDIO_TOP: contains RO status bits */
+	case AUDIO_TOP_CON0:
+	case AUDIO_TOP_CON1:
+	case AUDIO_TOP_CON3:
+	case AUDIO_TOP_CON4:
+	case AUDIO_TOP_CON5:
+	/* AUDIO_ENGEN_CON0_USER1: written by the SoundWire manager */
+	case AUDIO_ENGEN_CON0_USER1:
+	/* CM monitor */
+	case AFE_CM0_MON:
+	case AFE_CM1_MON:
+	case AFE_CM2_MON:
+	/* DL current pointer and monitor registers */
+	case AFE_DL0_CUR_MSB:
+	case AFE_DL0_CUR:
+	case AFE_DL0_RCH_MON:
+	case AFE_DL0_LCH_MON:
+	case AFE_DL0_MON0:
+	case AFE_DL1_CUR_MSB:
+	case AFE_DL1_CUR:
+	case AFE_DL1_RCH_MON:
+	case AFE_DL1_LCH_MON:
+	case AFE_DL1_MON0:
+	case AFE_DL2_CUR_MSB:
+	case AFE_DL2_CUR:
+	case AFE_DL2_RCH_MON:
+	case AFE_DL2_LCH_MON:
+	case AFE_DL2_MON0:
+	case AFE_DL3_CUR_MSB:
+	case AFE_DL3_CUR:
+	case AFE_DL3_RCH_MON:
+	case AFE_DL3_LCH_MON:
+	case AFE_DL3_MON0:
+	case AFE_DL4_CUR_MSB:
+	case AFE_DL4_CUR:
+	case AFE_DL4_RCH_MON:
+	case AFE_DL4_LCH_MON:
+	case AFE_DL4_MON0:
+	case AFE_DL5_CUR_MSB:
+	case AFE_DL5_CUR:
+	case AFE_DL5_RCH_MON:
+	case AFE_DL5_LCH_MON:
+	case AFE_DL5_MON0:
+	case AFE_DL_24CH_CUR_MSB:
+	case AFE_DL_24CH_CUR:
+	case AFE_DL_24CH_MON0:
+	/* VUL current pointer and monitor registers */
+	case AFE_VUL0_CUR_MSB:
+	case AFE_VUL0_CUR:
+	case AFE_VUL0_RCH_MON:
+	case AFE_VUL0_LCH_MON:
+	case AFE_VUL0_MON0:
+	case AFE_VUL1_CUR_MSB:
+	case AFE_VUL1_CUR:
+	case AFE_VUL1_RCH_MON:
+	case AFE_VUL1_LCH_MON:
+	case AFE_VUL1_MON0:
+	case AFE_VUL2_CUR_MSB:
+	case AFE_VUL2_CUR:
+	case AFE_VUL2_RCH_MON:
+	case AFE_VUL2_LCH_MON:
+	case AFE_VUL2_MON0:
+	case AFE_VUL3_CUR_MSB:
+	case AFE_VUL3_CUR:
+	case AFE_VUL3_RCH_MON:
+	case AFE_VUL3_LCH_MON:
+	case AFE_VUL3_MON0:
+	case AFE_VUL4_CUR_MSB:
+	case AFE_VUL4_CUR:
+	case AFE_VUL4_RCH_MON:
+	case AFE_VUL4_LCH_MON:
+	case AFE_VUL4_MON0:
+	case AFE_VUL5_CUR_MSB:
+	case AFE_VUL5_CUR:
+	case AFE_VUL5_RCH_MON:
+	case AFE_VUL5_LCH_MON:
+	case AFE_VUL5_MON0:
+	case AFE_VUL8_CUR_MSB:
+	case AFE_VUL8_CUR:
+	case AFE_VUL8_RCH_MON:
+	case AFE_VUL8_LCH_MON:
+	case AFE_VUL8_MON0:
+	case AFE_VUL9_CUR_MSB:
+	case AFE_VUL9_CUR:
+	case AFE_VUL9_RCH_MON:
+	case AFE_VUL9_LCH_MON:
+	case AFE_VUL9_MON0:
+	case AFE_VUL10_CUR_MSB:
+	case AFE_VUL10_CUR:
+	case AFE_VUL10_RCH_MON:
+	case AFE_VUL10_LCH_MON:
+	case AFE_VUL10_MON0:
+	/* VUL_CM current pointer (MON0 not defined in reg.h) */
+	case AFE_VUL_CM0_CUR_MSB:
+	case AFE_VUL_CM0_CUR:
+	case AFE_VUL_CM1_CUR_MSB:
+	case AFE_VUL_CM1_CUR:
+	case AFE_VUL_CM2_CUR_MSB:
+	case AFE_VUL_CM2_CUR:
+	/* IRQ status and monitor registers */
+	case AFE_IRQ_MCU_STATUS:
+	case AFE_CUSTOM_IRQ_MCU_STATUS:
+	case AFE_IRQ0_CNT_MON:
+	case AFE_IRQ1_CNT_MON:
+	case AFE_IRQ2_CNT_MON:
+	case AFE_IRQ3_CNT_MON:
+	case AFE_IRQ4_CNT_MON:
+	case AFE_IRQ5_CNT_MON:
+	case AFE_IRQ6_CNT_MON:
+	case AFE_IRQ7_CNT_MON:
+	case AFE_IRQ8_CNT_MON:
+	case AFE_IRQ9_CNT_MON:
+	case AFE_IRQ10_CNT_MON:
+	case AFE_IRQ11_CNT_MON:
+	case AFE_IRQ12_CNT_MON:
+	case AFE_IRQ13_CNT_MON:
+	case AFE_IRQ14_CNT_MON:
+	case AFE_IRQ15_CNT_MON:
+	case AFE_IRQ16_CNT_MON:
+	case AFE_IRQ17_CNT_MON:
+	case AFE_IRQ18_CNT_MON:
+	case AFE_IRQ19_CNT_MON:
+	case AFE_IRQ20_CNT_MON:
+	case AFE_IRQ21_CNT_MON:
+	case AFE_IRQ22_CNT_MON:
+	case AFE_IRQ23_CNT_MON:
+	case AFE_IRQ24_CNT_MON:
+	case AFE_IRQ25_CNT_MON:
+	case AFE_IRQ26_CNT_MON:
+	case AFE_IRQ_MCU_MON3:
+	case AFE_IRQ_MCU_MON0:
+	case AFE_IRQ_MCU_MON1:
+	case AFE_IRQ_MCU_MON2:
+	/* GASRC ratio/status monitor registers */
+	case AFE_GASRC0_NEW_CON8:
+	case AFE_GASRC0_NEW_CON9:
+	case AFE_GASRC0_NEW_CON12:
+	case AFE_GASRC0_NEW_IP_VERSION:
+	case AFE_GASRC1_NEW_CON8:
+	case AFE_GASRC1_NEW_CON9:
+	case AFE_GASRC1_NEW_CON12:
+	case AFE_GASRC1_NEW_IP_VERSION:
+	case AFE_GASRC2_NEW_CON8:
+	case AFE_GASRC2_NEW_CON9:
+	case AFE_GASRC2_NEW_CON12:
+	case AFE_GASRC2_NEW_IP_VERSION:
+	case AFE_GASRC3_NEW_CON8:
+	case AFE_GASRC3_NEW_CON9:
+	case AFE_GASRC3_NEW_CON12:
+	case AFE_GASRC3_NEW_IP_VERSION:
+	case AFE_GASRC4_NEW_CON8:
+	case AFE_GASRC4_NEW_CON9:
+	case AFE_GASRC4_NEW_CON12:
+	case AFE_GASRC4_NEW_IP_VERSION:
+	case AFE_GASRC5_NEW_CON8:
+	case AFE_GASRC5_NEW_CON9:
+	case AFE_GASRC5_NEW_CON12:
+	case AFE_GASRC5_NEW_IP_VERSION:
+	case AFE_GASRC6_NEW_CON8:
+	case AFE_GASRC6_NEW_CON9:
+	case AFE_GASRC6_NEW_CON12:
+	case AFE_GASRC6_NEW_IP_VERSION:
+	case AFE_GASRC7_NEW_CON8:
+	case AFE_GASRC7_NEW_CON9:
+	case AFE_GASRC7_NEW_CON12:
+	case AFE_GASRC7_NEW_IP_VERSION:
+	case AFE_GASRC8_NEW_CON8:
+	case AFE_GASRC8_NEW_CON9:
+	case AFE_GASRC8_NEW_CON12:
+	case AFE_GASRC8_NEW_IP_VERSION:
+	case AFE_GASRC9_NEW_CON8:
+	case AFE_GASRC9_NEW_CON9:
+	case AFE_GASRC9_NEW_CON12:
+	case AFE_GASRC9_NEW_IP_VERSION:
+	case AFE_GASRC10_NEW_CON8:
+	case AFE_GASRC10_NEW_CON9:
+	case AFE_GASRC10_NEW_CON12:
+	case AFE_GASRC10_NEW_IP_VERSION:
+	case AFE_GASRC11_NEW_CON8:
+	case AFE_GASRC11_NEW_CON9:
+	case AFE_GASRC11_NEW_CON12:
+	case AFE_GASRC11_NEW_IP_VERSION:
+		return true;
+	default:
+		/* SoundWire registers are controlled by another driver */
+		if (reg >= AFE_SOUNDWIRE_REG_BEGIN &&
+		    reg < AFE_SOUNDWIRE_REG_END)
+			return true;
+		else
+			return false;
+	};
+}
+
+static const struct regmap_config mt8901_afe_regmap_config = {
+	.name = "afe",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.volatile_reg = mt8901_is_volatile_reg,
+	.max_register = AFE_MAX_REGISTER,
+	.num_reg_defaults_raw = ((AFE_MAX_REGISTER / 4) + 1),
+	.cache_type = REGCACHE_FLAT,
+};
+
+static irqreturn_t mt8901_afe_irq_handler(int irq_id, void *dev_id)
+{
+	struct mtk_base_afe *afe = dev_id;
+	unsigned int val = 0;
+	unsigned int mcu_irq_en = 0;
+	int i = 0;
+	int ret = 0;
+
+	ret = regmap_read(afe->regmap, AFE_IRQ_MCU_STATUS, &val);
+	if (ret) {
+		dev_err(afe->dev, "%s irq status err\n", __func__);
+		goto err_irq;
+	}
+
+	ret = regmap_read(afe->regmap, AFE_IRQ_MCU_EN, &mcu_irq_en);
+	if (ret) {
+		dev_err(afe->dev, "%s read irq en err\n", __func__);
+		goto err_irq;
+	}
+
+	/* only handle MCU-enabled IRQs */
+	val &= mcu_irq_en;
+
+	for (i = 0; i < MT8901_AFE_MEMIF_NUM; i++) {
+		struct mtk_base_afe_memif *memif = &afe->memif[i];
+		struct mtk_base_irq_data const *irq_data;
+
+		if (memif->irq_usage < 0)
+			continue;
+
+		irq_data = afe->irqs[memif->irq_usage].irq_data;
+
+		if (!(val & BIT(irq_data->irq_status_shift)))
+			continue;
+
+		/* clear IRQ by writing bit 31 of each IRQ's CFG1 register */
+		mt8901_afe_irq_clear(afe, irq_data);
+
+		snd_pcm_period_elapsed(memif->substream);
+	}
+
+	return IRQ_HANDLED;
+
+err_irq:
+	/* clear all enabled IRQs on error */
+	for (i = 0; i < MT8901_AFE_IRQ_NUM; i++)
+		mt8901_afe_irq_clear(afe, &irq_data[i]);
+
+	return IRQ_HANDLED;
+}
+
+static int init_memif_priv_data(struct mtk_base_afe *afe)
+{
+	struct mt8901_afe_private *afe_priv = afe->platform_priv;
+	struct mtk_dai_memif_priv *memif_priv;
+	int i;
+
+	for (i = MT8901_AFE_MEMIF_START; i < MT8901_AFE_MEMIF_END; i++) {
+		memif_priv = devm_kzalloc(afe->dev,
+					  sizeof(struct mtk_dai_memif_priv),
+					  GFP_KERNEL);
+		if (!memif_priv)
+			return -ENOMEM;
+
+		memif_priv->domain = MT8901_DOMAIN_APLL;
+		/* burst mode: minlen = 64-byte, maxlen = 64-byte burst */
+		memif_priv->minlen = MT8901_MEMIF_MINLEN;
+		memif_priv->maxlen = MT8901_MEMIF_MAXLEN;
+		afe_priv->dai_priv[i] = memif_priv;
+	}
+
+	return 0;
+}
+
+static int mt8901_dai_memif_register(struct mtk_base_afe *afe)
+{
+	struct mtk_base_afe_dai *dai;
+
+	dai = devm_kzalloc(afe->dev, sizeof(*dai), GFP_KERNEL);
+	if (!dai)
+		return -ENOMEM;
+
+	list_add(&dai->list, &afe->sub_dais);
+
+	dai->dai_drivers = mt8901_memif_dai_driver;
+	dai->num_dai_drivers = ARRAY_SIZE(mt8901_memif_dai_driver);
+
+	dai->dapm_widgets = mt8901_memif_widgets;
+	dai->num_dapm_widgets = ARRAY_SIZE(mt8901_memif_widgets);
+	dai->dapm_routes = mt8901_memif_routes;
+	dai->num_dapm_routes = ARRAY_SIZE(mt8901_memif_routes);
+	dai->controls = mt8901_memif_controls;
+	dai->num_controls = ARRAY_SIZE(mt8901_memif_controls);
+	return init_memif_priv_data(afe);
+}
+
+typedef int (*dai_register_cb)(struct mtk_base_afe *);
+static const dai_register_cb dai_register_cbs[] = {
+	mt8901_dai_memif_register,
+};
+
+static int mt8901_afe_init_regs(struct mtk_base_afe *afe)
+{
+	static const struct reg_sequence init_regs[] = {
+		{ AFE_IRQ_MCU_EN,      GENMASK(MT8901_AFE_MEMIF_NUM - 1, 0) },
+		{ AFE_APLL1_TUNER_CFG, 0x332 },
+		{ AFE_APLL2_TUNER_CFG, 0x374 },
+		{ AFE_MEMIF_CON0,      0x9 },
+	};
+
+	return regmap_multi_reg_write(afe->regmap,
+				      init_regs, ARRAY_SIZE(init_regs));
+}
-- 
2.45.2

