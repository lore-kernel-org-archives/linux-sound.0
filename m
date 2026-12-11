Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981328;
	b=kk8eDxgeSJqw77u+s+2iVZ0AnE2y486NCHHKnmgRaKU++uXsiWoS7a5BOY2nGpv/SoW6
	 UuMjVsQT3YJpJLZx6MJlL/4wC91upNctyFFTz+hOXA/ESXjWusiYlrT2J9DK4XQwD/ieh
	 yPHFL8585vk5C8VCYAEtTlc/2zecGPpEnwHjLTyG0KnSotPDno0DM7qDra0pIScja6VEs
	 MFBGqVbAp7OjKO3Qq+qfH92jscHiJZ8zeruwXeQlMGDk5DDT2A3CkvJcOp1mH52YoB3Lx
	 CDfqLcvSX4ftSL+XcITkyFNY3NNb99gtF3uHeSTQmkUb0/V4tGWecrpVCNy46DOLPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981328;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=C7tUO+bmMq3hI+2HMRFnlSHTA6nfjzeJYPcQj/LxNdc=;
	b=OA6jJ3TWigvNKy9OEfdIi27IAgBlC4enO85wOlqi1JYBUQqprVoqPJ0uZk1DGB2BI4Sy
	 Q+3kS/2bzgei+vGR8MTcqPae+BiOKHCbtVFD6dfYeJ+CbVX8psYlDI6g5dnfO4zsZAR/q
	 s0+cv/XF8Uv+FiaX3FYMxIOECir2Udtjt7w/bUzMBInOiwMjudvu4FKBtpoD+HQ8y2Xco
	 mKWrewz5crgvnYIsOpLkGwKc7XPUmPKkdFDF9a5qLn38T5GqyDNoZIBkX5pBX1gzOE0Hm
	 ntZHNHDPHfC9cetOLdTaf1Ebiw2KOjteadIKCaTnz7yWIOnuPB9+Mh5OMFhJjdl3Unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Ge9AxnQC;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D595606A33A;
	Fri, 11 Dec 2026 09:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D595606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Ge9AxnQC
X-UUID: 40c4c2dcf54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=C7tUO+bmMq3hI+2HMRFnlSHTA6nfjzeJYPcQj/LxNdc=;
	b=Ge9AxnQCZNMpv9hN47I2IomFuUmOvnmfB9199XJ3oN0l06eEB8sfAsecz1wctyQmzkbEm0vyOibWGuXCj/ckNJvJs8uGnu4zu7E6fzgoAU/TzQafLL4hvkGHHrvDB3iT9Q1iDOk841AbXYSmt+YASP6IKqUfZW9IOi/4bd6kixw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:925a8b8f-22b1-48bf-bb37-a863fffe45d1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d59a33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 40c4c2dcf54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 519449114; Fri, 11 Dec 2026 17:28:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:40 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 08/12] soundwire: mediatek: add MT8901 clock operations
Date: Fri, 11 Dec 2026 17:27:42 +0800
Message-ID: <20261211092750.47819-9-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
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

Add the per-chip clock operations through which the master driver
enables the AFE clock while a link is up and maps the sample rate to
the code programmed into the top block, with the implementation for
the MT8901, and the glue that selects the operations for the
hardware version.

Only these operations are implemented for now. The other clock
operations will be added when the change they depend on has landed.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mt8901-afe-clk.c | 126 ++++++++++++++++++++
 drivers/soundwire/mediatek/mt8901-afe-clk.h |  39 ++++++
 drivers/soundwire/mediatek/mtk-sdw-clk.c    |  75 ++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-clk.h    |  24 ++++
 drivers/soundwire/mediatek/mtk-sdw-common.h |   5 +
 drivers/soundwire/mediatek/mtk-sdw.c        |  15 ++-
 6 files changed, 282 insertions(+), 2 deletions(-)
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.c
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.h

diff --git a/drivers/soundwire/mediatek/mt8901-afe-clk.c b/drivers/soundwire/mediatek/mt8901-afe-clk.c
new file mode 100644
index 000000000000..1ca60780e0aa
--- /dev/null
+++ b/drivers/soundwire/mediatek/mt8901-afe-clk.c
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * mt8901-afe-clk.c  --  MediaTek 8901 afe clock ctrl
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#include <linux/regmap.h>
+#include "mtk-sdw-clk.h"
+#include "mtk-sdw-common.h"
+#include "mt8901-afe-clk.h"
+
+#define AUDIO_ENGEN_CON0_USER1   (0x0018)
+#define AUDIO_ENGEN_CON0_APLL2_MASK         BIT(3)
+#define AUDIO_ENGEN_CON0_APLL1_MASK         BIT(2)
+#define AUDIO_ENGEN_CON0_26M_MASK           BIT(0)
+
+static int mt8901_afe_enable_afe_on(struct mtk_sdw *mst)
+{
+	unsigned int mask = AUDIO_ENGEN_CON0_APLL2_MASK |
+			    AUDIO_ENGEN_CON0_APLL1_MASK |
+			    AUDIO_ENGEN_CON0_26M_MASK;
+	int ret;
+
+	guard(mutex)(&mst->afe_lock);
+
+	if (!mst->afe_on_refcnt) {
+		ret = regmap_set_bits(mst->afe_regmap, AUDIO_ENGEN_CON0_USER1,
+				      mask);
+		if (ret)
+			return ret;
+	}
+	mst->afe_on_refcnt++;
+
+	return 0;
+}
+
+static int mt8901_afe_disable_afe_on(struct mtk_sdw *mst)
+{
+	unsigned int mask = AUDIO_ENGEN_CON0_APLL2_MASK |
+			    AUDIO_ENGEN_CON0_APLL1_MASK |
+			    AUDIO_ENGEN_CON0_26M_MASK;
+
+	guard(mutex)(&mst->afe_lock);
+
+	if (mst->afe_on_refcnt > 0)
+		mst->afe_on_refcnt--;
+
+	if (!mst->afe_on_refcnt)
+		return regmap_clear_bits(mst->afe_regmap,
+					 AUDIO_ENGEN_CON0_USER1, mask);
+
+	return 0;
+}
+
+static int mt8901_sdw_enable_link_clock(struct mtk_sdw *mst, int link)
+{
+	return mt8901_afe_enable_afe_on(mst);
+}
+
+static int mt8901_sdw_disable_link_clock(struct mtk_sdw *mst, int link)
+{
+	return mt8901_afe_disable_afe_on(mst);
+}
+
+static int mt8901_sdw_derive_fs_mode(struct mtk_sdw *mst, unsigned int rate)
+{
+	int fs;
+
+	switch (rate) {
+	case RATE_384000:
+		fs = MT8901_FS_384K;
+		break;
+	case RATE_352800:
+		fs = MT8901_FS_352D8K;
+		break;
+	case RATE_192000:
+		fs = MT8901_FS_192K;
+		break;
+	case RATE_176400:
+		fs = MT8901_FS_176D4K;
+		break;
+	case RATE_96000:
+		fs = MT8901_FS_96K;
+		break;
+	case RATE_88200:
+		fs = MT8901_FS_88D2K;
+		break;
+	case RATE_48000:
+		fs = MT8901_FS_48K;
+		break;
+	case RATE_44100:
+		fs = MT8901_FS_44D1K;
+		break;
+	case RATE_32000:
+		fs = MT8901_FS_32K;
+		break;
+	case RATE_24000:
+		fs = MT8901_FS_24K;
+		break;
+	case RATE_22050:
+		fs = MT8901_FS_22D05K;
+		break;
+	case RATE_16000:
+		fs = MT8901_FS_16K;
+		break;
+	case RATE_12000:
+		fs = MT8901_FS_12K;
+		break;
+	case RATE_8000:
+		fs = MT8901_FS_8K;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return fs;
+}
+
+const struct mtk_sdw_clk_ops mt8901_clk_ops = {
+	.enable_link_clock       = mt8901_sdw_enable_link_clock,
+	.disable_link_clock      = mt8901_sdw_disable_link_clock,
+	.derive_fs_mode          = mt8901_sdw_derive_fs_mode,
+};
diff --git a/drivers/soundwire/mediatek/mt8901-afe-clk.h b/drivers/soundwire/mediatek/mt8901-afe-clk.h
new file mode 100644
index 000000000000..c0471d9b538e
--- /dev/null
+++ b/drivers/soundwire/mediatek/mt8901-afe-clk.h
@@ -0,0 +1,39 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * mt8901-afe-clk.h  --  MediaTek 8901 afe clock ctrl definition
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#ifndef _MT8901_AFE_CLK_H_
+#define _MT8901_AFE_CLK_H_
+
+#include "mtk-sdw-common.h"
+
+enum mt8901_afe_fs_mode {
+	MT8901_FS_8K = 0,
+	MT8901_FS_11D025K = 1,
+	MT8901_FS_12K = 2,
+	MT8901_FS_16K = 4,
+	MT8901_FS_22D05K = 5,
+	MT8901_FS_24K = 6,
+	MT8901_FS_32K = 8,
+	MT8901_FS_44D1K = 9,
+	MT8901_FS_48K = 10,
+	MT8901_FS_88D2K = 13,
+	MT8901_FS_96K = 14,
+	MT8901_FS_176D4K = 17,
+	MT8901_FS_192K = 18,
+	MT8901_FS_352D8K = 21,
+	MT8901_FS_384K = 22,
+	MT8901_FS_TOP_PDI_IP0_PDI0 = 24,
+	MT8901_FS_TOP_PDI_IP1_PDI0 = 25,
+	MT8901_FS_TOP_PDI_IP0_PDI1 = 26,
+	MT8901_FS_TOP_PDI_IP1_PDI1 = 27,
+};
+
+extern const struct mtk_sdw_clk_ops mt8901_clk_ops;
+
+#endif
diff --git a/drivers/soundwire/mediatek/mtk-sdw-clk.c b/drivers/soundwire/mediatek/mtk-sdw-clk.c
new file mode 100644
index 000000000000..746e9ea8ea14
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-clk.c
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * mtk-sdw-clk.c -- clock control of the MediaTek SoundWire controller
+ * driver, dispatched to the chip-specific clock operations.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+
+#include <linux/device.h>
+#include "mtk-sdw-clk.h"
+#include "mtk-sdw-common.h"
+#include "mt8901-afe-clk.h"
+
+int mtk_sdw_clk_ops_select(struct mtk_sdw *mst, int hw_ver)
+{
+	switch (hw_ver) {
+	case MTK_SDW_HW_VER_MT8901:
+	case MTK_SDW_HW_VER_MT8971:
+		mst->clk_ops = &mt8901_clk_ops;
+		break;
+	default:
+		dev_err(mst->dev,
+			"no clock control ops for hw-ver %u\n",
+			hw_ver);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+int mtk_sdw_enable_top_clock(struct mtk_sdw *mst, int link)
+{
+	int ret;
+
+	if (!mst->clk_ops || !mst->clk_ops->enable_link_clock)
+		return 0;
+
+	ret = mst->clk_ops->enable_link_clock(mst, link);
+	if (ret)
+		dev_err(mst->dev, "[%d]failed to enable top clock, ret %d\n",
+			link, ret);
+
+	return ret;
+}
+
+int mtk_sdw_disable_top_clock(struct mtk_sdw *mst, int link)
+{
+	int ret;
+
+	if (!mst->clk_ops || !mst->clk_ops->disable_link_clock)
+		return 0;
+
+	ret = mst->clk_ops->disable_link_clock(mst, link);
+	if (ret)
+		dev_err(mst->dev, "[%d]failed to disable top clock, ret %d\n",
+			link, ret);
+
+	return ret;
+}
+
+int mtk_sdw_derive_fs_mode(struct mtk_sdw *mst, unsigned int rate)
+{
+	int ret;
+
+	if (!mst->clk_ops || !mst->clk_ops->derive_fs_mode)
+		return 0;
+
+	ret = mst->clk_ops->derive_fs_mode(mst, rate);
+	if (ret < 0)
+		dev_err(mst->dev, "failed to derive fs mode, ret %d\n",
+			ret);
+
+	return ret;
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw-clk.h b/drivers/soundwire/mediatek/mtk-sdw-clk.h
new file mode 100644
index 000000000000..bac8861dcc0a
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-clk.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire master - clock control.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_CLK_H
+#define __MTK_SDW_CLK_H
+
+struct mtk_sdw;
+
+struct mtk_sdw_clk_ops {
+	int (*enable_link_clock)(struct mtk_sdw *mst, int link);
+	int (*disable_link_clock)(struct mtk_sdw *mst, int link);
+	int (*derive_fs_mode)(struct mtk_sdw *mst, unsigned int rate);
+};
+
+int mtk_sdw_clk_ops_select(struct mtk_sdw *mst, int hw_ver);
+int mtk_sdw_enable_top_clock(struct mtk_sdw *mst, int link);
+int mtk_sdw_disable_top_clock(struct mtk_sdw *mst, int link);
+int mtk_sdw_derive_fs_mode(struct mtk_sdw *mst, unsigned int rate);
+
+#endif /* __MTK_SDW_CLK_H */
diff --git a/drivers/soundwire/mediatek/mtk-sdw-common.h b/drivers/soundwire/mediatek/mtk-sdw-common.h
index 45a518415541..9a6687c6063e 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-common.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-common.h
@@ -15,6 +15,7 @@
 struct regmap;
 struct mtk_sdw;
 struct mtk_sdw_dai;
+struct mtk_sdw_clk_ops;
 
 enum mtk_sdw_sample_rate {
 	RATE_384000 = 384000,
@@ -72,7 +73,11 @@ struct mtk_sdw {
 	u32 controller_list;
 	u32 controller_en_list;
 	struct mtk_sdw_top top;
+	const struct mtk_sdw_clk_ops *clk_ops;
 	u32 hw_ver;
+	/* afe_lock: serializes afe_on_refcnt for afe on/off */
+	struct mutex afe_lock;
+	int afe_on_refcnt;
 	struct mtk_sdw_dai *dais;
 	int num_dais;
 	u16 dp_pdi_mask[MTK_SDW_MAX_DP];
diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
index 90893fd916cc..c233fa149bd8 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.c
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -13,6 +13,7 @@
 #include <sound/soc.h>
 #include <sound/soc-acpi.h>
 #include "mtk-sdw.h"
+#include "mtk-sdw-clk.h"
 #include "mtk-sdw-mach.h"
 #include "bus.h"
 
@@ -109,11 +110,15 @@ static int mtk_sdw_link_init(struct mtk_sdw *mst, int idx)
 	if (ret)
 		return ret;
 
+	ret = mtk_sdw_enable_top_clock(mst, idx);
+	if (ret)
+		return ret;
+
 	ret = sdw_bus_master_add(&core->bus, mst->dev, mst->dev->fwnode);
 	if (ret) {
 		dev_err(mst->dev, "IP%d: bus_master_add failed: %d\n",
 			idx, ret);
-		return ret;
+		goto err_bus;
 	}
 
 	mtk_sdw_enable_irq(core, true);
@@ -122,11 +127,16 @@ static int mtk_sdw_link_init(struct mtk_sdw *mst, int idx)
 	if (ret) {
 		mtk_sdw_enable_irq(core, false);
 		sdw_bus_master_delete(&core->bus);
-		return ret;
+		goto err_bus;
 	}
 
 	dev_info(mst->dev, "IP%d: SoundWire bus ready\n", idx);
 	return 0;
+
+err_bus:
+	mtk_sdw_disable_top_clock(mst, idx);
+
+	return ret;
 }
 
 static void mtk_sdw_link_deinit(struct mtk_sdw *mst, int idx)
@@ -135,6 +145,7 @@ static void mtk_sdw_link_deinit(struct mtk_sdw *mst, int idx)
 
 	mtk_sdw_enable_irq(core, false);
 	sdw_bus_master_delete(&core->bus);
+	mtk_sdw_disable_top_clock(mst, idx);
 }
 
 static void mtk_init_sdw_master(struct mtk_sdw *mst)
-- 
2.45.2

