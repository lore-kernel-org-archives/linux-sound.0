Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981330;
	b=wg6nW5/NmHe+hiTQzM268Iy+9uFbV0AtcOAYMv1xAaGZZwh9d4zerxaqHDVznb3PBX3W
	 0/syxt3QsJZWvh2qBv1Kam0zWQ4RRUAYFzW5olTNT0qVPM8lXzuCgIWkt4Xv40gFsTnge
	 DseJTjP1VrAlY2inFRNgL7Htdzy8cQLhDKIHAf61FEsh5yAFfQ7JmAgRumW4pHVf2/LdJ
	 wrRkaS73cbRYtaA0gAsni/04J2KJSTRmE7OisClH2DzfGPZw1pWrvH9znh4xGiRafZ+zd
	 zqEunz7U06NcN2PWttzRulg47810GPLTbx8ZHNpYRvWOXzXFQBLUF8U6XgV1MxyK0ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981330;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=kUDPmMNcwIpmGgYOr7gEnUqzuTaUUfrj5CkBTg/6BIo=;
	b=nDiRScPP+amaridSLZF+gQkpqUEg5GXmFqNHiojIcV3usZ5vaggHE3BV1BEDpKUeH0Pg
	 Nrc9AmyJOz9sfE3rh8H2B1jiwCx1hztic+KtADrfX2t/aNTkD+JLeSUD5tnf9LdQuL2Yn
	 uxWmZUc7CrxEvHxnr3QmyH7LZhFO0HE+Vjju5V7vApSi2XgUPe4MIvjFJpa80XXNPeMHm
	 Ll0gDidkiV+sT4xUFvoR8pjbtTNLp3rO6BwfUgXSI38yLNl7fhiQd1BS6rlPib7PAfnEc
	 3yMSDZBBLfndmuY+KXw3IMcSJ2RZVSAjwuOVk1E2J4B4uxAAfJg8R9YbVNBw+EN445g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KiuyKdIE;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B8606A6B0;
	Fri, 11 Dec 2026 09:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448B8606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KiuyKdIE
X-UUID: 403fda72f54511f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=kUDPmMNcwIpmGgYOr7gEnUqzuTaUUfrj5CkBTg/6BIo=;
	b=KiuyKdIElg6qw09kqRBZkavImPG2ZRu2lW/pjx42UplUsyEbeAmgQCmJqcJrx1i+MwVZz3WQZx1t/aJQsuqkTfljsabeCrz0kG47+oQ4f+jrxoMTaHlrAif5kcPu2phsJg//G6iYgbm6cnWOY2aiZlQXBseXNVgbcddzfzIK63U=;
X-CID-CACHE: Type:Local,Time:202612111632+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:009e52b4-3382-450f-8bf6-6264eed9c857,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:72b5abcc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 403fda72f54511f1b9cf3d4034dccee2-20261211
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1928838224; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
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
Subject: [PATCH 03/12] soundwire: mediatek: add slave status and interrupt handling
Date: Fri, 11 Dec 2026 17:27:37 +0800
Message-ID: <20261211092750.47819-4-trevor.wu@mediatek.com>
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

Add the enabling of the master and slave interrupts, the slave status
update with its work item, the data port interrupt handling and the
controller interrupt handler.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-core.c | 277 ++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h |   3 +
 2 files changed, 280 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwire/mediatek/mtk-sdw-core.c
index 5702cd515817..e61004e3f925 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.c
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/interrupt.h>
 #include <linux/iopoll.h>
 #include <linux/overflow.h>
 #include <linux/soundwire/sdw.h>
@@ -35,6 +36,20 @@ static void core_updatel(struct mtk_sdw_core *core, u32 off, u32 mask, u32 val)
 	core_writel(core, off, (tmp & ~mask) | (val & mask));
 }
 
+static u32 core_get_slave_status(struct mtk_sdw_core *core, u32 dev_addr)
+{
+	u32 slave_stat = 0;
+
+	if (dev_addr > SDW_MAX_DEVICES) {
+		dev_err(core->dev, "Unexpected device id %u\n", dev_addr);
+		return slave_stat;
+	}
+	slave_stat = core_readl(core, MCP_SLAVESTAT);
+	slave_stat = MCP_SLAVESTAT_STATUS(slave_stat, dev_addr);
+
+	return slave_stat;
+}
+
 static int core_send_cmd(struct mtk_sdw_core *core, u32 cmd, u8 *rdata)
 {
 	u32 resp;
@@ -381,6 +396,187 @@ const struct sdw_master_ops mtk_sdw_core_ops = {
 	.set_bus_conf     = mtk_sdw_set_bus_conf,
 };
 
+static void mtk_sdw_enable_master_irq(struct mtk_sdw_core *core, bool enable)
+{
+	u32 mask = MCP_INT_MST_ERR_MASK;
+
+	core_updatel(core, MCP_INTMASK, mask, enable ? mask : 0);
+}
+
+void mtk_sdw_enable_irq(struct mtk_sdw_core *core, bool enable)
+{
+	u32 stat;
+
+	if (enable) {
+		/* Clear slave status latched while the interrupts were off */
+		stat = core_readl(core, MCP_SLAVEINTSTAT0);
+		core_writel(core, MCP_SLAVEINTSTAT0, stat);
+		stat = core_readl(core, MCP_SLAVEINTSTAT1);
+		core_writel(core, MCP_SLAVEINTSTAT1, stat);
+
+		core_writel(core, MCP_SLAVEINTMASK0, MCP_SLAVE_INTMASK0_MASK);
+		core_writel(core, MCP_SLAVEINTMASK1, MCP_SLAVE_INTMASK1_MASK);
+	} else {
+		core_writel(core, MCP_SLAVEINTMASK0, 0);
+		core_writel(core, MCP_SLAVEINTMASK1, 0);
+	}
+
+	mtk_sdw_enable_slave_irq(core, enable);
+
+	mtk_sdw_enable_master_irq(core, enable);
+
+	core->interrupt_enabled = enable;
+
+	if (!enable)
+		cancel_work_sync(&core->status_work);
+
+	core_updatel(core, MCP_INTMASK, MCP_INT_IRQ, enable ? MCP_INT_IRQ : 0);
+}
+
+void mtk_sdw_enable_slave_irq(struct mtk_sdw_core *core, bool enable)
+{
+	core_updatel(core, MCP_INTMASK, MCP_INT_SLV_MASK,
+		     enable ? MCP_INT_SLV_MASK : 0);
+}
+
+static int mtk_sdw_update_slave_status(struct mtk_sdw_core *core,
+				       u64 slave_intstat)
+{
+	enum sdw_slave_status status[SDW_MAX_DEVICES + 1];
+	bool need_handle_slave = false;
+	u32 intstat;
+	u32 val;
+	int i, set_status;
+	int ret;
+
+	memset(status, 0, sizeof(status));
+
+	for (i = 0; i <= SDW_MAX_DEVICES; i++) {
+		intstat = MCP_SLAVEINTSTAT_STATUS(slave_intstat, i);
+
+		set_status = 0;
+
+		if (intstat) {
+			need_handle_slave = true;
+
+			if (intstat & MCP_SLAVEINTSTAT_RESERVED) {
+				status[i] = SDW_SLAVE_RESERVED;
+				set_status++;
+			}
+
+			if (intstat & MCP_SLAVEINTSTAT_ALERT) {
+				status[i] = SDW_SLAVE_ALERT;
+				set_status++;
+			}
+
+			if (intstat & MCP_SLAVEINTSTAT_ATTACHED) {
+				status[i] = SDW_SLAVE_ATTACHED;
+				set_status++;
+			}
+
+			if (intstat & MCP_SLAVEINTSTAT_NOT_PRESENT) {
+				status[i] = SDW_SLAVE_UNATTACHED;
+				set_status++;
+			}
+		}
+
+		if (set_status != 1) {
+			val = core_get_slave_status(core, i);
+
+			switch (val) {
+			case 0:
+				status[i] = SDW_SLAVE_UNATTACHED;
+				break;
+			case 1:
+				status[i] = SDW_SLAVE_ATTACHED;
+				break;
+			case 2:
+				status[i] = SDW_SLAVE_ALERT;
+				break;
+			case 3:
+			default:
+				status[i] = SDW_SLAVE_RESERVED;
+				break;
+			}
+		}
+	}
+
+	if (!need_handle_slave)
+		return 0;
+
+	ret = sdw_handle_slave_status(&core->bus, status);
+	if (ret)
+		return ret;
+
+	for (i = 0; i <= SDW_MAX_DEVICES; i++) {
+		if (core->slv_ctx[i].status == status[i])
+			continue;
+
+		core->slv_ctx[i].status = status[i];
+	}
+
+	return 0;
+}
+
+static void mtk_sdw_slave_status_work(struct work_struct *work)
+{
+	struct mtk_sdw_core *core =
+		container_of(work, struct mtk_sdw_core, status_work);
+	u32 stat0;
+	u32 stat1;
+	u32 dev0_stat;
+	int retries = 0;
+	u64 slv_intstat;
+
+	core_writel(core, MCP_INTSTAT, MCP_INT_SLV_MASK);
+
+	stat0 = core_readl(core, MCP_SLAVEINTSTAT0);
+	stat1 = core_readl(core, MCP_SLAVEINTSTAT1);
+
+	core_writel(core, MCP_SLAVEINTSTAT0, stat0);
+	core_writel(core, MCP_SLAVEINTSTAT1, stat1);
+	dev_dbg_ratelimited(core->dev,
+			    "[%u]Slave intstat0: 0x%x, intstat1 0x%x\n",
+			    core->bus.link_id, stat0, stat1);
+
+	slv_intstat = ((u64)stat1 << 32) | stat0;
+
+	do {
+		mtk_sdw_update_slave_status(core, slv_intstat);
+
+		dev0_stat = core_get_slave_status(core, 0);
+
+		if (dev0_stat == MCP_SLAVESTAT_ATTACHED) {
+			slv_intstat = MCP_SLAVEINTSTAT_ATTACHED;
+
+			dev_dbg(core->dev,
+				"[%u]slave attached Dev0Stat:0x%x Retries:%d",
+				core->bus.link_id, dev0_stat, retries);
+		} else {
+			break;
+		}
+
+	} while (retries++ < SDW_MAX_DEVICES);
+
+	mtk_sdw_enable_slave_irq(core, true);
+}
+
+static void mtk_sdw_handle_master_dp_interrupt(struct mtk_sdw_core *core)
+{
+	u32 portintstatus = core_readl(core, MCP_PORTINTSTAT);
+	u32 pdistatus = core_readl(core, MCP_PDISTAT);
+	struct sdw_bus *bus = &core->bus;
+
+	dev_dbg(core->dev, "[%u]PortIntStatus:0x%x PdiStatus:0x%x\n",
+		bus->link_id, portintstatus, pdistatus);
+
+	if (portintstatus)
+		core_writel(core, MCP_PORTINTSTAT, portintstatus);
+
+	if (pdistatus)
+		core_writel(core, MCP_PDISTAT, pdistatus);
+}
+
 static void mtk_sdw_recalc_block_offset(struct sdw_port_runtime *p_rt)
 {
 	struct sdw_transport_params *tp = &p_rt->transport_params;
@@ -561,6 +757,87 @@ static int mtk_sdw_compute_params(struct sdw_bus *bus,
 	return 0;
 }
 
+irqreturn_t mtk_sdw_core_irq(int irq, void *data)
+{
+	struct mtk_sdw_core *core = data;
+	struct sdw_bus *bus = &core->bus;
+	u32 intstat = core_readl(core, MCP_INTSTAT);
+	u32 clearstat;
+
+	if (!(intstat & MCP_INT_IRQ)) {
+		dev_warn(core->dev,
+			 "[%u]interrupt request not enabled IntStatus:0x%x",
+			 bus->link_id, intstat);
+		return IRQ_NONE;
+	}
+
+	clearstat = intstat;
+
+	if (intstat & MCP_INT_SLV_MASK) {
+		if (intstat & MCP_INT_SLV_RESERVED) {
+			dev_dbg(core->dev,
+				"[%u]slave reserved int IntStatus:0x%x\n",
+				bus->link_id, intstat);
+		}
+
+		if (intstat & MCP_INT_SLV_ALERT) {
+			dev_dbg(core->dev,
+				"[%u]slave alert int IntStatus:0x%x\n",
+				bus->link_id, intstat);
+		}
+
+		if (intstat & MCP_INT_SLV_ATTACHED) {
+			dev_dbg(core->dev,
+				"[%u]slave attached int IntStatus:0x%x\n",
+				bus->link_id, intstat);
+		}
+
+		if (intstat & MCP_INT_SLV_NOT_ATTACH) {
+			dev_dbg(core->dev,
+				"[%u]slave not attached int IntStatus:0x%x\n",
+				bus->link_id, intstat);
+		}
+		if (core->interrupt_enabled) {
+			mtk_sdw_enable_slave_irq(core, false);
+			schedule_work(&core->status_work);
+			clearstat &= ~MCP_INT_SLV_MASK;
+		}
+	}
+
+	if (intstat & MCP_INT_DP_INT) {
+		dev_dbg(core->dev, "[%u]dp int IntStatus:0x%x\n", bus->link_id,
+			intstat);
+
+		mtk_sdw_handle_master_dp_interrupt(core);
+	}
+
+	if (intstat & (MCP_INT_CTL_BUS_CLASH))
+		dev_err_ratelimited(core->dev, "[%u]control bus clash 0x%x\n",
+				    bus->link_id, intstat);
+
+	if (intstat & (MCP_INT_DATA_BUS_CLASH))
+		dev_err_ratelimited(core->dev, "[%u]data bus clash 0x%x\n",
+				    bus->link_id, intstat);
+
+	if (intstat & MCP_INT_PARITY_ERR)
+		dev_err_ratelimited(core->dev, "[%u]parity error 0x%x\n",
+				    bus->link_id, intstat);
+
+	if (intstat & MCP_INT_CMD_ERR)
+		dev_err_ratelimited(core->dev, "[%u]command error 0x%x\n",
+				    bus->link_id, intstat);
+
+	if (intstat & MCP_INT_RXWL)
+		dev_dbg(core->dev, "[%u]rw wl 0x%x\n", bus->link_id, intstat);
+
+	dev_dbg(core->dev, "[%u]ClearStatus 0x%x, IntStatus 0x%x\n",
+		bus->link_id, clearstat, intstat);
+
+	core_writel(core, MCP_INTSTAT, clearstat);
+
+	return IRQ_HANDLED;
+}
+
 void mtk_sdw_configure_pdi_params(struct mtk_sdw_core *core,
 				  struct mtk_sdw_pdi_params *params)
 {
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwire/mediatek/mtk-sdw-core.h
index 9730a01ce8ca..d71b2faf26dc 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
@@ -240,6 +240,9 @@ static inline struct mtk_sdw_core *bus_to_core(struct sdw_bus *bus)
  */
 extern const struct sdw_master_ops      mtk_sdw_core_ops;
 extern const struct sdw_master_port_ops mtk_sdw_core_port_ops;
+void mtk_sdw_enable_irq(struct mtk_sdw_core *core, bool enable);
+void mtk_sdw_enable_slave_irq(struct mtk_sdw_core *core, bool enable);
+irqreturn_t mtk_sdw_core_irq(int irq, void *data);
 void mtk_sdw_configure_port_params(struct mtk_sdw_core *core,
 				   struct mtk_sdw_port_params *params, u32 dir);
 void mtk_sdw_configure_pdi_params(struct mtk_sdw_core *core,
-- 
2.45.2

