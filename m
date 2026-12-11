Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981328;
	b=hKoVKfZ5ZpvzP5aYIcSPbfS9wveFjphqns4kEW9Ah/lJPTcELqbJQFJoEDWGDqf4MIyt
	 yBEs/8zvyxA/xRdGkBEUgyoCdfziCexi7QsJfN8dIWlAKHstRQPKKrhdc2DK3GeZNalUB
	 4PD1vDEhndWYXPLR5OAE7rEgxdW3pVaoh9aDp9TCSxPBGE8WJKN/2oy3EPwrX4UkngrJE
	 YKtRTzEAeh9z1Gn1qNk0ZJaUhclpxBP5EnKknT8PSOMbTDDDlUBw3i48sWwxPVVXL/i0y
	 t6MnryA+MEHq8dHfqTbOO+/3Zvn1PtssscEL28DHLlofL9I1+/4U8O22+iI2952q9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981328;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=H3pRb0l3AjhYIwNiQakvN8XgBj64vUmIdd8HBN2urAA=;
	b=tbePwwkDx+ES8abvMwwRKa2Li1QK/mecbVfoRb0r4jXgSaES72afquKAx4SJsbFneOBQ
	 bX9cMm+O+MqQlVwmO38MFSaiH1+0O0+O7ex5zO85u9iil9vm8vQNoySiay9klT1jGDGlS
	 oFRks7HlHcDmaXLmYsgKBc4l+njT93zut2IjmJbO7Qu/f++UqeHRObmOEHENv4IZhmX0K
	 XwA1AutUmjwL7yYZV9r1gHYk2+mPOqdkZaTrB0u6Nbo8h/8ma6V2SHk/tlxeYdAfpmBRm
	 VV3Oy9p+TqZq6YDtc43bcwByLpHUBP0032AXGevy2HZ3NHQVYmikC5NCFvqT8hLPNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=A2YMCAC+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1925A606A688;
	Fri, 11 Dec 2026 09:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1925A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=A2YMCAC+
X-UUID: 40a7004ef54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=H3pRb0l3AjhYIwNiQakvN8XgBj64vUmIdd8HBN2urAA=;
	b=A2YMCAC+tJKIymS0TzhbGc7Qi14HEScpvwKUKogYG4PiRbSHtkBDWh/YceCw6S5h4uLydQtPjHYsYseR2wjjXhZOpztt19+TFQaGIx4t5FctxszLbPTnT8neZ7lRDQnG2U7qgj6ppW7fuvZVzOKH6qAoMvORVU6Nbh2TRbSb0oY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:dfd37815-d489-460b-993c-a3af7cc6022c,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:d39a33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 40a7004ef54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2108860508; Fri, 11 Dec 2026 17:28:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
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
Subject: [PATCH 07/12] soundwire: mediatek: add ACPI property parsing and link setup
Date: Fri, 11 Dec 2026 17:27:41 +0800
Message-ID: <20261211092750.47819-8-trevor.wu@mediatek.com>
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

Start the master driver with the parsing of the data port
allocation and device list from the ACPI description, and the setup
and machine registration of each link.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw.c | 241 +++++++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h |  13 ++
 2 files changed, 254 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.h

diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
new file mode 100644
index 000000000000..90893fd916cc
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -0,0 +1,241 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek SoundWire master driver
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+
+#include <linux/bitops.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/soundwire/sdw.h>
+#include <sound/soc.h>
+#include <sound/soc-acpi.h>
+#include "mtk-sdw.h"
+#include "mtk-sdw-mach.h"
+#include "bus.h"
+
+static int mtk_sdw_parse_dp_allocation(struct mtk_sdw *mst, int idx,
+				       struct fwnode_handle *node)
+{
+	struct mtk_sdw_link *link = &mst->links[idx];
+	u32 dp[4];
+	int ret;
+
+	ret = fwnode_property_read_u32_array(node, "acpi-scd-dp-allocation", dp,
+					     ARRAY_SIZE(dp));
+	if (ret)
+		return dev_err_probe(mst->dev, ret,
+				     "link %d: bad acpi-scd-dp-allocation\n",
+				     idx);
+
+	/* { source_base, source_num, sink_base, sink_num } */
+	link->src_base = dp[0];
+	link->src_num = dp[1];
+	link->sink_base = dp[2];
+	link->sink_num = dp[3];
+
+	dev_dbg(mst->dev, "link %d DP alloc: src %u..%u, sink %u..%u\n", idx,
+		link->src_base, link->src_base + link->src_num - 1,
+		link->sink_base, link->sink_base + link->sink_num - 1);
+	return 0;
+}
+
+static int mtk_sdw_parse_dev_list(struct mtk_sdw *mst, int idx,
+				  struct fwnode_handle *node)
+{
+	struct mtk_sdw_link *link = &mst->links[idx];
+	int count;
+
+	count = fwnode_property_count_u32(node, "acpi-scd-dev-list");
+	if (count <= 0) {
+		link->dev_count = 0;
+		return 0;
+	}
+
+	if (count % 2)
+		return dev_err_probe(mst->dev, -EINVAL,
+				     "link %d: acpi-scd-dev-list has odd u32 count %d\n",
+				     idx, count);
+
+	link->dev_count = count / 2;
+
+	return 0;
+}
+
+static int mtk_sdw_parse_link_subprops(struct mtk_sdw *mst, int idx)
+{
+	struct fwnode_handle *node;
+	char key[48];
+	int ret;
+
+	snprintf(key, sizeof(key), "acpi-scd-%d-subproperties", idx);
+	node = device_get_named_child_node(mst->dev, key);
+	if (!node)
+		return dev_err_probe(mst->dev, -ENODEV,
+				     "link %d: missing %s node\n", idx, key);
+
+	ret = mtk_sdw_parse_dp_allocation(mst, idx, node);
+	if (ret)
+		goto out;
+
+	ret = mtk_sdw_parse_dev_list(mst, idx, node);
+out:
+	fwnode_handle_put(node);
+	return ret;
+}
+
+/* =======================================================================
+ * Per-IP bring-up
+ * =======================================================================
+ */
+
+static int mtk_sdw_link_init(struct mtk_sdw *mst, int idx)
+{
+	struct mtk_sdw_link *link = &mst->links[idx];
+	struct mtk_sdw_core *core = &link->core;
+	int ret;
+
+	link->ip_idx = idx;
+
+	core->dev = mst->dev;
+
+	core->bus.link_id  = idx;
+	core->bus.clk_stop_timeout = 20;
+	core->bus.prop.mclk_freq = SDW_DEFAULT_MCLK_CLK_FREQ;
+
+	ret = mtk_sdw_core_init(core);
+	if (ret)
+		return ret;
+
+	ret = sdw_bus_master_add(&core->bus, mst->dev, mst->dev->fwnode);
+	if (ret) {
+		dev_err(mst->dev, "IP%d: bus_master_add failed: %d\n",
+			idx, ret);
+		return ret;
+	}
+
+	mtk_sdw_enable_irq(core, true);
+
+	ret = mtk_sdw_core_hw_init(core);
+	if (ret) {
+		mtk_sdw_enable_irq(core, false);
+		sdw_bus_master_delete(&core->bus);
+		return ret;
+	}
+
+	dev_info(mst->dev, "IP%d: SoundWire bus ready\n", idx);
+	return 0;
+}
+
+static void mtk_sdw_link_deinit(struct mtk_sdw *mst, int idx)
+{
+	struct mtk_sdw_core *core = &mst->links[idx].core;
+
+	mtk_sdw_enable_irq(core, false);
+	sdw_bus_master_delete(&core->bus);
+}
+
+static void mtk_init_sdw_master(struct mtk_sdw *mst)
+{
+	int i;
+
+	mst->top.tzd_delay = 3;
+	mst->top.tzd_inverse = 0;
+	mst->top.phy_delay = 2;
+	mst->top.phy_double_delay = 0;
+	mst->num_links = MTK_SDW_CONTROLLER_NUM;
+
+	for (i = 0; i < MTK_SDW_CONTROLLER_NUM; i++)
+		mst->controller_en_list |= (1UL << i);
+}
+
+static int mtk_sdw_register_machine(struct mtk_sdw *mst)
+{
+	struct snd_soc_acpi_mach *mach;
+	int ret;
+
+	mach = mtk_sdw_machine_select(mst);
+	if (!mach) {
+		dev_info(mst->dev, "no card from this controller\n");
+		return 0;   /* no card from this controller; not an error */
+	}
+
+	mst->mach_dev = platform_device_register_data(mst->dev, mach->drv_name,
+						      PLATFORM_DEVID_NONE,
+						      mach, sizeof(*mach));
+	if (IS_ERR(mst->mach_dev)) {
+		dev_err(mst->dev, "failed to register machine %s\n",
+			mach->drv_name);
+		ret = PTR_ERR(mst->mach_dev);
+		mst->mach_dev = NULL;
+		return ret;
+	}
+
+	dev_info(mst->dev, "registered SoundWire machine %s\n", mach->drv_name);
+	return 0;
+}
+
+static int mtk_sdw_parse_acpi_scd_props(struct mtk_sdw *mst)
+{
+	struct device *dev = mst->dev;
+	u32 hw_ver = MTK_SDW_HW_VER_MT8901;
+	u32 controller_list;
+	u32 controller_en_list;
+
+	device_property_read_u32(dev, "acpi-scd-hw-ver", &hw_ver);
+	if (hw_ver >= MTK_SDW_HW_VER_MAX)
+		return dev_err_probe(dev, -EINVAL,
+				     "unknown acpi-scd-hw-ver %u\n", hw_ver);
+
+	mst->hw_ver = hw_ver;
+
+	/* Timing delays from ACPI _DSD. */
+	device_property_read_u32(dev, "acpi-scd-tzd-delay",
+				 &mst->top.tzd_delay);
+	device_property_read_u32(dev, "acpi-scd-phy-delay",
+				 &mst->top.phy_delay);
+	device_property_read_u32(dev, "acpi-scd-phy-double-delay",
+				 &mst->top.phy_double_delay);
+
+	if (mst->top.tzd_delay <= mst->top.phy_delay) {
+		dev_err(dev, "invalid delay, tzd %u - phy %u",
+			mst->top.tzd_delay, mst->top.phy_delay);
+		return -EINVAL;
+	}
+
+	/*
+	 * "acpi-scd-controller-list" is a bitmask of
+	 * which ones (bit N = controller N) actually have an
+	 * "acpi-scd-%d-subproperties" node to parse.
+	 */
+	mst->controller_list = GENMASK(MTK_SDW_CONTROLLER_NUM - 1, 0);
+	if (!device_property_read_u32(dev, "acpi-scd-controller-list",
+				      &controller_list)) {
+		if (!controller_list ||
+		    (controller_list & ~GENMASK(MTK_SDW_CONTROLLER_NUM - 1, 0)))
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid acpi-scd-controller-list 0x%x\n",
+					     controller_list);
+
+		mst->controller_list = controller_list;
+	}
+
+	/*
+	 * "acpi-scd-controller-enable-list" is a separate bitmask (bit N =
+	 * controller N) of which of the described controllers above are
+	 * actually enabled for use.
+	 */
+	if (!device_property_read_u32(dev, "acpi-scd-controller-enable-list",
+				      &controller_en_list)) {
+		if (controller_en_list & ~GENMASK(MTK_SDW_CONTROLLER_NUM - 1, 0))
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid acpi-scd-controller-enable-list 0x%x\n",
+					     controller_en_list);
+
+		mst->controller_en_list = controller_en_list;
+	}
+
+	return 0;
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw.h b/drivers/soundwire/mediatek/mtk-sdw.h
new file mode 100644
index 000000000000..447586abb78f
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire master driver header.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_H
+#define __MTK_SDW_H
+
+#define SDW_DEFAULT_MCLK_CLK_FREQ       (24576000)
+
+#endif /* __MTK_SDW_H */
-- 
2.45.2

