Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981329;
	b=tcNx+kWBVcsXDy97L8fwjF7LdBMpoWfeRps9BLBvsMK9BhmYB2OuLyZJXQfKZLxqheHV
	 jqpZ38GYBJWJaaWFW2zvQZ59cZEfC4Q6k8abp3ndITtJ5UcWxnWlxteK2i3cfXcqCP8Hl
	 Ufafc/oi+AQWExAlQuhF+pEu21swkN2utXjTs0u9hpKQyugtibHDvWTVYmSCRwppXFBOY
	 j+R+1PGg30KeEfwMXOWPfHl133+XWz6e0Ky7zC9VMEkW71ZIXqihjL2TxrdwNyqTWxoos
	 yf+5l1n/0VhHEFJAq2sKWe6TuP6k4Dr7xeYieNT0jcUVwzsTRG5VTVbX5KPFfOHQx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981329;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=XeBE82Xd3Z/C55xoBv3rG1EKhgy8/4w2n46/jRXBPtY=;
	b=WOk2m/ixbrjq4xOzuU+Pxdt7hjJjdWR1V1EyjYTfxDgN10KbzswtK19/3IWlImDLBBP5
	 rlM8NBJtAl04GHk6x8Kn+CvRVvz7TWbRvgjJ7J8okauW+yQfBYLdMA2EZQXSGXCn0oydr
	 VkgA9xEKK5IqnqdASgdKMlaTOkz3p7poBJp8zx6GqrHclPOpS6Zqq+UDZs9WRwJlRHeFh
	 xR0e/o1vnVFxq7lBx2YgvBVddOSzCS7Q/MaZfe0HiKDPAoapapjc/UAxWcFXJUJISif3d
	 0t+sPrCUtyZYfLsp0ivtdO0DIxGfr/e0GXQN64F3FTkP1lrgbY0EKSDILz6bBCi9RCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=LE2bsBuc;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51E9606A682;
	Fri, 11 Dec 2026 09:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51E9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=LE2bsBuc
X-UUID: 4092389ef54511f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=XeBE82Xd3Z/C55xoBv3rG1EKhgy8/4w2n46/jRXBPtY=;
	b=LE2bsBucoXbG1Ve2GojNsGTtx419yoNZuxWjeIzMn55O/uTf4diOD+f5cXkRc/zJqiJGCT8nnru8bHe4iQriSmkOO73CCHyEamLo6MvwzIt2rQY/ZZ3JRmiNKidXhinkSwP//qjojq7yT7D5JeIUcXuSBlHlLTa6kFKTXuG+3sk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c8bff39c-3bee-49fa-b326-c551a41b8ca6,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:0844accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4092389ef54511f1b9cf3d4034dccee2-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1504870780; Fri, 11 Dec 2026 17:28:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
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
Subject: [PATCH 12/12] soundwire: mediatek: add Kconfig and Makefile
Date: Fri, 11 Dec 2026 17:27:46 +0800
Message-ID: <20261211092750.47819-13-trevor.wu@mediatek.com>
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

Add the SOUNDWIRE_MTK option and build the MediaTek SoundWire master
driver, including the MT8901 clock operations.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/Kconfig           | 12 ++++++++++++
 drivers/soundwire/Makefile          |  3 +++
 drivers/soundwire/mediatek/Makefile |  9 +++++++++
 3 files changed, 24 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/Makefile

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaabdb..e3ac47c8dc27 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -57,6 +57,18 @@ config SOUNDWIRE_QCOM
 	  enable this config option to get the SoundWire support for that
 	  device
 
+config SOUNDWIRE_MTK
+	tristate "MediaTek SoundWire Master driver"
+	depends on SND_SOC && ACPI
+	select REGMAP
+	select SOUNDWIRE_GENERIC_ALLOCATION
+	select SND_SOC_ACPI
+	help
+	  SoundWire MediaTek Master driver.
+	  If you have an MediaTek platform which has a SoundWire Master then
+	  enable this config option to get the SoundWire support for that
+	  device.
+
 config SOUNDWIRE_GENERIC_ALLOCATION
 	tristate
 
diff --git a/drivers/soundwire/Makefile b/drivers/soundwire/Makefile
index e80a2c2cf3e7..9663e80501c5 100644
--- a/drivers/soundwire/Makefile
+++ b/drivers/soundwire/Makefile
@@ -36,3 +36,6 @@ obj-$(CONFIG_SOUNDWIRE_INTEL) += soundwire-intel.o
 #Qualcomm driver
 soundwire-qcom-y :=	qcom.o
 obj-$(CONFIG_SOUNDWIRE_QCOM) += soundwire-qcom.o
+
+#MediaTek driver
+obj-$(CONFIG_SOUNDWIRE_MTK) += mediatek/
diff --git a/drivers/soundwire/mediatek/Makefile b/drivers/soundwire/mediatek/Makefile
new file mode 100644
index 000000000000..908983145dbc
--- /dev/null
+++ b/drivers/soundwire/mediatek/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for MediaTek SoundWire driver
+#
+
+ccflags-y := -I$(srctree)/drivers/soundwire
+
+soundwire-mtk-y := mtk-sdw.o mtk-sdw-top.o mtk-sdw-core.o mtk-sdw-mach.o mtk-sdw-clk.o mt8901-afe-clk.o
+obj-$(CONFIG_SOUNDWIRE_MTK) += soundwire-mtk.o
-- 
2.45.2

