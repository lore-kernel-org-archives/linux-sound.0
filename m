Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981327;
	b=He4cweVJeKWrd4I8+hSYIun7emUvwoVMiiMw+wpQHA9K1eOhvIdaTppFOPxVipqmmW8t
	 rj1lL7IWtFwToVe4NoBqAlPMRcIka5+Znh82OxUp4XQLEQP0OclVUKz03bNuDg/goy8/W
	 Xdm46rFEaUnP5PBg/NWyoyhMPmAPwC4vEl7VDersxyLbKOwckOLJwjj6kgE2v0gvrA9Hg
	 vDoJm2D8Xme+nbTwOEjfLFUjoFHBk60KJHZr8TaE4HfJEpPH2X1MpF0hPvdZ6Q86z+D8E
	 nzx3/g09twKmGHTlDIl9UkvtmmLKV/L1SlhU1YLFoiutWm4O+/byAfWwRLmUIEtY+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981327;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=l5p0TK5F63eoVaf7zxftfG30OwTzf2+1z1mC3xiTwVM=;
	b=2t0o7eKPntLoUrc1ntZ0dQDSN2064WZ5KoSmN5jxri3GqDYkAO30yJPnk5eAIVEH2uSO
	 K50mKi3Tm2UHLgTi14roSYE+/BG9UADS8iKNOkWm3sXNvu1/wDnqFn3b79M8bjTDsJhNY
	 yrEKSoyIgB4Q32TuWkqA7YeC4zWnhzk1c07zLDcbH5J4lteVr92thCnq6NRlbtu2aQCg6
	 BHPvogqvFPvt2q5iC/i/FqU27gDFDwUhbJgRiz9xuXvWeI6AR80HUC/A/Nw4rTSgu5iRN
	 H61q+2w0PruoZyOWtUUe1GYMv5EV+WOHInyHQ3afY3Iu6FocyXI1721yXr2zMxyOwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=p942HxKT;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F3F606A31D;
	Fri, 11 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=p942HxKT
X-UUID: 401b0634f54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=l5p0TK5F63eoVaf7zxftfG30OwTzf2+1z1mC3xiTwVM=;
	b=p942HxKTYWUdIBA6V1rcdGcO8QfdvwraFwSGup+JIhq1aTAxfR1UlNA5O3z2ZkVXlwn+/FDwssEeZFIsTd9cPYjeNG6Yvuajq98gMwik1gdL95fjWXkPrVJ1sh0PWj6zdjt29EKii68Rb50JYRC2UF7tdJPzxR7PdgwiHarCfTg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8c7b73d4-f1d6-4e55-a5be-d1fbc197efc8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:f243accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 401b0634f54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1722643255; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:39 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:39 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 01/12] soundwire: mediatek: add common definitions and core register access
Date: Fri, 11 Dec 2026 17:27:35 +0800
Message-ID: <20261211092750.47819-2-trevor.wu@mediatek.com>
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

Add the shared structures of the MediaTek SoundWire master driver and
the interface of its controller core, and start the core with the
register accessors, the command issue and completion handling, the
SCP address programming, the message preparation and the SoundWire
message transfer path used by the bus, as well as reading the ping
status.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-common.h |  86 ++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.c   |  27 +++
 drivers/soundwire/mediatek/mtk-sdw-core.h   | 223 ++++++++++++++++++++
 3 files changed, 336 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-common.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.h

diff --git a/drivers/soundwire/mediatek/mtk-sdw-common.h b/drivers/soundwire/mediatek/mtk-sdw-common.h
new file mode 100644
index 000000000000..9b9e7a0ec51c
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-common.h
@@ -0,0 +1,86 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire master - shared driver structure.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_COMMON_H
+#define __MTK_SDW_COMMON_H
+
+#include <linux/bitops.h>
+#include "mtk-sdw-core.h"
+
+struct regmap;
+struct mtk_sdw;
+struct mtk_sdw_dai;
+
+enum mtk_sdw_sample_rate {
+	RATE_384000 = 384000,
+	RATE_352800 = 352800,
+	RATE_192000 = 192000,
+	RATE_176400 = 176400,
+	RATE_96000 = 96000,
+	RATE_88200 = 88200,
+	RATE_48000 = 48000,
+	RATE_44100 = 44100,
+	RATE_32000 = 32000,
+	RATE_29400 = 29400,
+	RATE_24000 = 24000,
+	RATE_22050 = 22050,
+	RATE_16000 = 16000,
+	RATE_14700 = 14700,
+	RATE_12000 = 12000,
+	RATE_11025 = 11025,
+	RATE_8000 = 8000,
+	RATE_7350 = 7350,
+};
+
+enum mtk_sdw_hw_ver {
+	MTK_SDW_HW_VER_MT8195 = 0,   /* first chip       */
+	MTK_SDW_HW_VER_MT8901,       /* second chip      */
+	MTK_SDW_HW_VER_MT8971,
+	MTK_SDW_HW_VER_MAX,
+};
+
+enum mtk_sdw_controller_id {
+	MTK_SDW_CONTROLLER_0 = 0,
+	MTK_SDW_CONTROLLER_1,
+	MTK_SDW_CONTROLLER_NUM
+};
+
+#define SDW_PDI_CONFIG_NUM (8)
+#define MTK_SDW_MAX_DP   16
+
+struct mtk_sdw_link {
+	struct mtk_sdw_core core;
+	int ip_idx;
+	u32 src_base;
+	u32 src_num;
+	u32 sink_base;
+	u32 sink_num;
+	u32 dev_count;
+};
+
+struct mtk_sdw {
+	struct device *dev;
+	struct device *afe_dev;
+	struct regmap *afe_regmap;
+	struct mtk_sdw_link links[MTK_SDW_CONTROLLER_NUM];
+	int num_links;
+	u32 controller_list;
+	u32 controller_en_list;
+	u32 hw_ver;
+	struct mtk_sdw_dai *dais;
+	int num_dais;
+	u16 dp_pdi_mask[MTK_SDW_MAX_DP];
+	struct platform_device *mach_dev;
+};
+
+static inline bool mtk_sdw_link_enabled(struct mtk_sdw *mst, int idx)
+{
+	return (mst->controller_en_list & BIT(idx)) &&
+	       mst->links[idx].dev_count;
+}
+
+#endif /* __MTK_SDW_COMMON_H */
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwire/mediatek/mtk-sdw-core.c
new file mode 100644
index 000000000000..4b2af13cd786
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.c
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek SoundWire master - controller core.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+
+#include "mtk-sdw-core.h"
+
+/* ---- register helpers ---- */
+static u32 core_readl(struct mtk_sdw_core *core, u32 off)
+{
+	return readl(core->regs + off);
+}
+
+static void core_writel(struct mtk_sdw_core *core, u32 off, u32 val)
+{
+	writel(val, core->regs + off);
+}
+
+static void core_updatel(struct mtk_sdw_core *core, u32 off, u32 mask, u32 val)
+{
+	u32 tmp = core_readl(core, off);
+
+	core_writel(core, off, (tmp & ~mask) | (val & mask));
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwire/mediatek/mtk-sdw-core.h
new file mode 100644
index 000000000000..e65a0f309132
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
@@ -0,0 +1,223 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire master - controller core.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_CORE_H
+#define __MTK_SDW_CORE_H
+
+#include <linux/soundwire/sdw.h>
+
+enum {
+	SDWC_OM_NORMAL = 0,
+	SDWC_OM_DATA_OFF,
+	SDWC_OM_CLK_DATA_LOW,
+	SDWC_OM_CLK_DATA_OFF,
+	SDWC_OM_KEEPER_OFF,
+	SDWC_OM_CLK_LOW_DATA_OFF_KEEPER_ON,
+	SDWC_OM_CLK_LOW_DATA_HIGH,
+	SDWC_OM_ALL_OFF,
+};
+
+#define SDW_GSYNC_HZ (8000)
+#define SDW_DEFAULT_MAX_CMD_RETRY (5)
+/* =======================================================================
+ * MCP (Master Control Port) registers
+ * =======================================================================
+ */
+#define MCP_DP_SIZE                 128
+#define MCP_PDI_SIZE                 16
+
+#define MCP_CONFIG                  0x0000
+#define MCP_CONTROL                 0x0004
+#define MCP_CMDCTRL                 0x0008
+#define MCP_SSPSTAT                 0x000c
+#define MCP_FRAMESHAPE              0x0010
+#define MCP_FRAMESHAPEINIT          0x0014
+#define MCP_CONFIGUPDATE            0x0018
+#define MCP_PHYCTRL                 0x001c
+#define MCP_SSP_CTRL_B0             0x0020
+#define MCP_SSP_CTRL_B1             0x0028
+#define MCP_CLOCKCTRL_B0            0x0030
+#define MCP_CLOCKCTRL_B1            0x0038
+#define MCP_STAT                    0x0040
+#define MCP_INTSTAT                 0x0044
+#define MCP_INTMASK                 0x0048
+#define MCP_INTSET                  0x004c
+#define MCP_SLAVESTAT               0x0050
+#define MCP_SLAVEINTSTAT0           0x0054
+#define MCP_SLAVEINTSTAT1           0x0058
+#define MCP_SLAVEINTMASK0           0x005c
+#define MCP_SLAVEINTMASK1           0x0060
+#define MCP_PORTINTSTAT             0x0064
+#define MCP_PDISTAT                 0x006c
+#define MCP_COMMAND(n)              (0x0080 + (n) * 4)
+
+#define MCP_DPN_CONFIG_B0(n)        (0x0100 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_CHANNELEN_B0(n)     (0x0104 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_SAMPLECTRL_B0(n)    (0x0108 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_OFFSETCTRL_B0(n)    (0x010c + (n) * MCP_DP_SIZE)
+#define MCP_DPN_HCTRL_B0(n)         (0x0110 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_CONFIG_B1(n)        (0x0118 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_CHANNELEN_B1(n)     (0x011c + (n) * MCP_DP_SIZE)
+#define MCP_DPN_SAMPLECTRL_B1(n)    (0x0120 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_OFFSETCTRL_B1(n)    (0x0124 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_HCTRL_B1(n)         (0x0128 + (n) * MCP_DP_SIZE)
+#define MCP_DPN_PORTCTRL(n)         (0x0130 + ((n) & 0xf) * MCP_DP_SIZE)
+#define MCP_PDIN_CONFIG(n)          (0x1100 + ((n) & 0xf) * MCP_PDI_SIZE)
+
+/* Bank selectors: each takes (port, bank) / (bank) */
+#define MCP_DPN_CONFIG(n, b) \
+	((b) ? MCP_DPN_CONFIG_B1(n) : MCP_DPN_CONFIG_B0(n))
+#define MCP_DPN_CHANNELEN(n, b) \
+	((b) ? MCP_DPN_CHANNELEN_B1(n) : MCP_DPN_CHANNELEN_B0(n))
+#define MCP_DPN_SAMPLECTRL(n, b) \
+	((b) ? MCP_DPN_SAMPLECTRL_B1(n) : MCP_DPN_SAMPLECTRL_B0(n))
+#define MCP_DPN_OFFSETCTRL(n, b) \
+	((b) ? MCP_DPN_OFFSETCTRL_B1(n) : MCP_DPN_OFFSETCTRL_B0(n))
+#define MCP_DPN_HCTRL(n, b) \
+	((b) ? MCP_DPN_HCTRL_B1(n) : MCP_DPN_HCTRL_B0(n))
+#define MCP_CLOCKCTRL(b) ((b) ? MCP_CLOCKCTRL_B1 : MCP_CLOCKCTRL_B0)
+
+/* MCP_CONFIG */
+#define MCP_CONFIG_OP_MODE          GENMASK(2, 0)
+#define MCP_CONFIG_MCR              GENMASK(27, 24)
+
+/* MCP_CONTROL */
+#define MCP_CONTROL_CMD_ACCEPT_MODE BIT(1)
+#define MCP_CONTROL_CLOCK_STOP_CLR  BIT(2)
+#define MCP_CONTROL_HW_BUS_RST      BIT(4)
+#define MCP_CONTROL_SOFT_RST        BIT(6)
+#define MCP_CONTROL_CMD_RST         BIT(7)
+#define MCP_CONTROL_RST_DELAY       GENMASK(10, 8)
+
+/* MCP_FRAMESHAPE(INIT) */
+#define MCP_FRAMESHAPE_NC           GENMASK(2, 0)
+#define MCP_FRAMESHAPE_NR           GENMASK(7, 3)
+
+/* MCP_CONFIGUPDATE */
+#define MCP_CONFIGUPDATE_CU         BIT(0)
+
+/* MCP_SSP_CTRL */
+#define MCP_SSP_CTRL_SSP_INTERVAL   GENMASK(7, 0)
+
+/* MCP_CLOCKCTRL */
+#define MCP_CLOCKCTRL_MCLKD         GENMASK(7, 0)
+
+/* MCP_STAT */
+#define MCP_STAT_RX_NE              BIT(3)
+#define MCP_STAT_CLK_STOP           BIT(16)
+
+/* MCP_INTMASK / MCP_INTSTAT */
+#define MCP_INT_RXWL                BIT(2)
+#define MCP_INT_RXNE                BIT(3)
+#define MCP_INT_CMD_ERR             BIT(7)
+#define MCP_INT_PARITY_ERR          BIT(8)
+#define MCP_INT_DATA_BUS_CLASH      BIT(9)
+#define MCP_INT_CTL_BUS_CLASH       BIT(10)
+#define MCP_INT_DP_INT              BIT(11)
+#define MCP_INT_SLV_NOT_ATTACH      BIT(12)
+#define MCP_INT_SLV_ATTACHED        BIT(13)
+#define MCP_INT_SLV_ALERT           BIT(14)
+#define MCP_INT_SLV_RESERVED        BIT(15)
+#define MCP_INT_WAKEUP              BIT(16)
+#define MCP_INT_IRQ                 BIT(31)
+#define MCP_INT_SLV_MASK            (MCP_INT_SLV_RESERVED | \
+				     MCP_INT_SLV_ALERT | \
+				     MCP_INT_SLV_ATTACHED | \
+				     MCP_INT_SLV_NOT_ATTACH)
+#define MCP_INT_MST_ERR_MASK        (MCP_INT_RXWL | \
+				     MCP_INT_PARITY_ERR | \
+				     MCP_INT_DATA_BUS_CLASH | \
+				     MCP_INT_CTL_BUS_CLASH)
+
+/* MCP_SLAVESTAT: 2 bits/slave; MCP_SLAVEINTSTAT: 4 bits/slave */
+#define MCP_SLAVESTAT_STATUS(x, n)    (((x) >> ((n) * 2)) & 0x3)
+#define MCP_SLAVESTAT_NOT_PRESENT     0x0
+#define MCP_SLAVESTAT_ATTACHED        0x1
+#define MCP_SLAVESTAT_ALERT           0x2
+
+#define MCP_SLAVEINTSTAT_STATUS(x, n) (((x) >> ((n) * 4)) & 0xf)
+#define MCP_SLAVEINTSTAT_NOT_PRESENT  BIT(0)
+#define MCP_SLAVEINTSTAT_ATTACHED     BIT(1)
+#define MCP_SLAVEINTSTAT_ALERT        BIT(2)
+#define MCP_SLAVEINTSTAT_RESERVED     BIT(3)
+
+/* MCP_SLAVEINTMASK  */
+#define MCP_SLAVE_INTMASK0_MASK GENMASK(31, 0)
+#define MCP_SLAVE_INTMASK1_MASK GENMASK(15, 0)
+
+/* MCP command word. dev_addr is 4-bit [27:24]. */
+#define MCP_CMD_READ                0x2
+#define MCP_CMD_WRITE               0x3
+#define MCP_CMD_SSP_TAG             BIT(31)
+#define MCP_CMD_FIELD               GENMASK(30, 28)
+#define MCP_CMD_DEV_ADDR            GENMASK(27, 24)
+#define MCP_CMD_REG_ADDR            GENMASK(23, 8)
+#define MCP_CMD_REG_DATA            GENMASK(7, 0)
+
+/* MCP command response. */
+#define MCP_RESP_ACK                BIT(0)
+#define MCP_RESP_NAK                BIT(1)
+#define MCP_RESP_RDATA              GENMASK(15, 8)
+
+/* Per-port transport fields (used by streaming) */
+#define MCP_DPN_CONFIG_PFM          GENMASK(1, 0)    /* port flow mode  */
+#define MCP_DPN_CONFIG_PDM          GENMASK(3, 2)    /* port data mode  */
+/* word length, encoded (wl-1) */
+#define MCP_DPN_CONFIG_WL           GENMASK(12, 8)
+#define MCP_DPN_CONFIG_BGC          GENMASK(17, 16)  /* block group control */
+#define MCP_DPN_CONFIG_BPM          BIT(18)          /* block packing mode  */
+#define MCP_DPN_CHANNELEN_EN        GENMASK(7, 0)
+#define MCP_DPN_SAMPLECTRL_INTERVAL GENMASK(15, 0)   /* encoded (interval-1) */
+#define MCP_DPN_OFFSETCTRL_OFFSET1  GENMASK(7, 0)
+#define MCP_DPN_OFFSETCTRL_OFFSET2  GENMASK(15, 8)
+#define MCP_DPN_HCTRL_HSTOP         GENMASK(3, 0)
+#define MCP_DPN_HCTRL_HSTART        GENMASK(7, 4)
+#define MCP_DPN_HCTRL_LANECTRL      GENMASK(10, 8)   /* data lane select */
+
+#define MCP_DPN_PORTCTRL_BPT_TYPE   GENMASK(23, 22)
+#define MCP_DPN_PORTCTRL_BPT_EN	    BIT(16)
+#define MCP_DPN_PORTCTRL_DIR        BIT(7)
+
+#define MCP_PDIN_CONFIG_SOFTRST     BIT(24)
+#define MCP_PDIN_CONFIG_CHANNELMASK GENMASK(15, 8)
+#define MCP_PDIN_CONFIG_PORTNUM     GENMASK(4, 0)
+
+/* =======================================================================
+ * Core object
+ * =======================================================================
+ */
+struct mtk_sdw_slv_status_ctx {
+	enum sdw_slave_status status;
+};
+
+struct mtk_sdw_core {
+	struct sdw_bus bus;
+	struct device *dev;
+	void __iomem *regs;
+	bool interrupt_enabled;
+	struct work_struct status_work;
+	struct mtk_sdw_slv_status_ctx slv_ctx[SDW_MAX_DEVICES + 1];
+};
+
+struct mtk_sdw_pdi_params {
+	u32 pdi_num;
+	u32 port_num;
+	u32 ch_mask;
+};
+
+struct mtk_sdw_port_params {
+	u32 port_num;
+	u32 bpt_payload_type;
+	bool bpt_en;
+};
+
+static inline struct mtk_sdw_core *bus_to_core(struct sdw_bus *bus)
+{
+	return container_of(bus, struct mtk_sdw_core, bus);
+}
+
+#endif /* __MTK_SDW_CORE_H */
-- 
2.45.2

