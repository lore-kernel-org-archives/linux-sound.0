Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981328;
	b=vOM9/PHU703073ZFA8q6UYOqp4Y1gN+q3wgq8rQwzdIuVfF4Ia8+1i8hY1YHLZ/cnvOy
	 rspvtIZ7uZZwaJV/LBCaUG5veCNO504ZveynkA2ta+bVBOmODRroHnSm0+xYTCeINYgXy
	 jJrVRnEqerhXuHKUAsK4AZACT9ANC1rjMIq2XztXXfwAesbwHjIA4VOJm7qBE+7+hiKTa
	 boVAewqZAD+v6zOrmO7Sf5NQ92WKZ9PkPaKSE/cm8REP2LMuQvoyfFdlRlfrl7Ciuec9d
	 fwhNS3pNTXc0pA3IY3DmLTvFq57enreLgdxbj3m9ohD7Zw4dvzB27RX+nv7HMM+Hp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981328;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=zSQ/LYnc4ajcZT7JqQpYJT5nK4cPUhiv4hICGoGW0Eg=;
	b=mTqRSU7HmKKfa8Q7ICn2Dyjcdj/5dx4Ok6J/os3Fomr4/T8TstKLxYpt/VwWuK/1xnhO
	 yn//6xjwEZPGDFbSjwQJf8dCPYf1tijCw7oeETftBmFUotmuhe1lpDl2m1Peb4lhZdF0J
	 6bMxdT9f8VMv6CkFRxVrQHmhiM+O/gTd7dkKP0qXpH1Vy5c2ADhPu1eVrQ1Ka2at7TvA7
	 8snX781SjxRKQOG8NDr6JZ9Hxv3Aq8ihhNt2eCsqDkDsqjCMfNx+lOSxQLP2rPw148Mse
	 GiNorw9nh/lmatv/Xux/1kQlldWduvrFzlTR5gnzXbiVPar9j6geRkQoqSwt7Rz6Y7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=o3i15vWt;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282F4606A32F;
	Fri, 11 Dec 2026 09:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=o3i15vWt
X-UUID: 41002444f54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=zSQ/LYnc4ajcZT7JqQpYJT5nK4cPUhiv4hICGoGW0Eg=;
	b=o3i15vWt/a/LCHDCKTpRm7jOgGDSjBe8cg+5B+P7BDkx77pNHqE2d1QcqfmhNqQ3zy1sbpF1bPI8z9JOmw28e29FF47TSrrxUj4/PhbPP1dc6gANeI/Nxuu6UnrWa32DAIRLepHRGMV8af+bVTKCcJZbrhPKkFagWc1HGJPwgt4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4aafede8-f646-45c1-961a-e204bc5728ce,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:1544accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 41002444f54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1848686638; Fri, 11 Dec 2026 17:28:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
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
Subject: [PATCH 11/12] soundwire: mediatek: add platform driver
Date: Fri, 11 Dec 2026 17:27:45 +0800
Message-ID: <20261211092750.47819-12-trevor.wu@mediatek.com>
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

Add the probing of the controller from its ACPI description, its
removal, and the platform driver.

The SoundWire top registers are part of the AFE register space, so
the driver looks up the AFE device by its ACPI HID (NVDA9022) and uses
the regmap of the AFE driver rather than mapping the window a second
time. The probe is deferred until the AFE driver has bound and
registered its regmap.
The name of the AFE device is also passed to the machine driver as the
platform name.

NVDA9100 is the ACPI HID that the platform firmware uses for the
SoundWire manager.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw.c | 227 +++++++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h |   2 +
 2 files changed, 229 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
index fb564f89768f..3c879b28ac64 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.c
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -6,9 +6,13 @@
  * Author: Trevor Wu <trevor.wu@mediatek.com>
  */
 
+#include <linux/acpi.h>
 #include <linux/bitops.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/regmap.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -915,3 +919,226 @@ static int mtk_sdw_parse_acpi_scd_props(struct mtk_sdw *mst)
 
 	return 0;
 }
+
+static void mtk_sdw_put_afe(void *data)
+{
+	put_device(data);
+}
+
+/*
+ * The SoundWire top registers live in the AFE register space, so share the
+ * regmap of the AFE driver instead of mapping the same window a second time.
+ */
+static int mtk_sdw_get_afe(struct mtk_sdw *mst)
+{
+	struct device *dev = mst->dev;
+	struct acpi_device *adev;
+	struct device *afe_dev;
+
+	adev = acpi_dev_get_first_match_dev(MTK_SDW_AFE_HID, NULL, -1);
+	if (!adev)
+		return dev_err_probe(dev, -ENODEV, "AFE %s not found\n",
+				     MTK_SDW_AFE_HID);
+
+	afe_dev = bus_find_device_by_acpi_dev(&platform_bus_type, adev);
+	acpi_dev_put(adev);
+	if (!afe_dev)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE device not created yet\n");
+
+	if (devm_add_action_or_reset(dev, mtk_sdw_put_afe, afe_dev))
+		return -ENOMEM;
+
+	/* The regmap exists before the AFE driver has finished its probe */
+	if (!device_is_bound(afe_dev))
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE driver not bound yet\n");
+
+	mst->afe_regmap = dev_get_regmap(afe_dev, "afe");
+	if (!mst->afe_regmap)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE regmap not ready\n");
+
+	if (!device_link_add(dev, afe_dev, DL_FLAG_AUTOREMOVE_CONSUMER))
+		return dev_err_probe(dev, -EINVAL,
+				     "failed to link to AFE\n");
+
+	mst->afe_dev = afe_dev;
+
+	return 0;
+}
+
+static int mtk_sdw_probe_controller(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_sdw *mst;
+	int enabled_links = 0;
+	int i = 0;
+	int ret;
+
+	mst = devm_kzalloc(dev, sizeof(*mst), GFP_KERNEL);
+	if (!mst)
+		return -ENOMEM;
+
+	mtk_init_sdw_master(mst);
+
+	mst->dev = dev;
+	mutex_init(&mst->afe_lock);
+	platform_set_drvdata(pdev, mst);
+
+	ret = mtk_sdw_get_afe(mst);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_parse_acpi_scd_props(mst);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_clk_ops_select(mst, mst->hw_ver);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_top_init(&mst->top, dev, mst->afe_regmap,
+			       mst->hw_ver);
+	if (ret) {
+		dev_err(dev, "failed to init sdw top, ret %d\n", ret);
+		goto err;
+	}
+
+	for (i = 0; i < mst->num_links; i++) {
+		int irq;
+		struct mtk_sdw_core *core = &mst->links[i].core;
+
+		if (!(mst->controller_list & BIT(i))) {
+			dev_dbg(dev, "link %d: not described, skipping\n", i);
+			mst->controller_en_list &= ~BIT(i);
+			continue;
+		}
+
+		irq = platform_get_irq(pdev, i);
+		if (irq < 0) {
+			ret = irq;
+			goto err;
+		}
+		mst->links[i].ip_idx = i;
+
+		ret = mtk_sdw_parse_link_subprops(mst, i);
+		if (ret)
+			goto err;
+
+		/*
+		 * mtk_sdw_link_enabled() already checks dev_count, so a
+		 * described controller with no peripherals in its
+		 * acpi-scd-dev-list is skipped here too.
+		 */
+		if (!mtk_sdw_link_enabled(mst, i)) {
+			dev_dbg(dev,
+				"link %d: disabled or no devices, skipping bring-up\n",
+				i);
+			continue;
+		}
+
+		core->regs = devm_platform_ioremap_resource(pdev, i);
+		if (IS_ERR(core->regs)) {
+			ret = PTR_ERR(core->regs);
+			goto err;
+		}
+
+		ret = devm_request_irq(dev, irq, mtk_sdw_core_irq, 0,
+				       dev_name(dev), core);
+		if (ret) {
+			dev_err(dev, "IP%d: request_irq failed: %d\n", i, ret);
+			goto err;
+		}
+
+		ret = mtk_sdw_link_init(mst, i);
+		if (ret)
+			goto err;
+	}
+
+	ret = mtk_sdw_register_dais(mst);
+	if (ret) {
+		dev_err(dev, "failed to register DAIs: %d\n", ret);
+		goto err;
+	}
+
+	for (i = 0; i < mst->num_links; i++)
+		if (mtk_sdw_link_enabled(mst, i))
+			enabled_links++;
+
+	dev_info(dev, "MediaTek SoundWire ready, %d link(s), %d DAI(s)\n",
+		 enabled_links, mst->num_dais);
+
+	return 0;
+
+err:
+	while (--i >= 0) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+		mtk_sdw_link_deinit(mst, i);
+	}
+
+	return ret;
+}
+
+static int mtk_sdw_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_sdw *mst;
+	int i, ret;
+
+	ret = mtk_sdw_probe_controller(pdev);
+	if (ret) {
+		dev_err(dev, "failed to probe_controller %d\n", ret);
+		return ret;
+	}
+
+	mst = platform_get_drvdata(pdev);
+
+	ret = mtk_sdw_register_machine(mst);
+	if (ret) {
+		for (i = mst->num_links - 1; i >= 0; i--) {
+			if (!mtk_sdw_link_enabled(mst, i))
+				continue;
+			mtk_sdw_link_deinit(mst, i);
+		}
+
+		return ret;
+	}
+
+	return 0;
+}
+
+static void mtk_sdw_remove(struct platform_device *pdev)
+{
+	struct mtk_sdw *mst = platform_get_drvdata(pdev);
+	int i;
+
+	if (mst->mach_dev)
+		platform_device_unregister(mst->mach_dev);
+	for (i = mst->num_links - 1; i >= 0; i--) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+		mtk_sdw_link_deinit(mst, i);
+	}
+}
+
+static const struct acpi_device_id mtk_sdw_acpi_match[] = {
+	{ "NVDA9100", 0 },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, mtk_sdw_acpi_match);
+
+static struct platform_driver mtk_sdw_driver = {
+	.probe  = mtk_sdw_probe,
+	.remove = mtk_sdw_remove,
+	.driver = {
+		.name             = "mtk-soundwire",
+		.acpi_match_table = mtk_sdw_acpi_match,
+	},
+};
+module_platform_driver(mtk_sdw_driver);
+
+MODULE_DESCRIPTION("MediaTek SoundWire master");
+MODULE_AUTHOR("Trevor Wu <trevor.wu@mediatek.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/soundwire/mediatek/mtk-sdw.h b/drivers/soundwire/mediatek/mtk-sdw.h
index 7ccb3101d234..cf90b8b28fd0 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.h
+++ b/drivers/soundwire/mediatek/mtk-sdw.h
@@ -19,6 +19,8 @@ enum mtk_sdw_clk_domain {
 
 #define SDW_DEFAULT_CH_PER_PDI 2
 
+#define MTK_SDW_AFE_HID "NVDA9022"
+
 #define SDW_DEFAULT_MCLK_CLK_FREQ       (24576000)
 
 struct mtk_sdw_dai {
-- 
2.45.2

