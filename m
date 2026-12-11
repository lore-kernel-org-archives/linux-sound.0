Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981330;
	b=r237dlKdXEky1AMM9Rx9sHCOwaOwUyqYbNqy+iEWtjf5HuRxhMv81Njl65Cr+qN1ZHUW
	 kpevUSbxu9IJenpLIgPEbe32XENE0aoRy/Ou6vHMJWTj+iniaNPF1QOMXAGbN1f50p3Kf
	 mX+wWH0qQT8PrvTScfkXv4gmN9+MhfCIbMGT8gOC2ssqdwTWboQHgxenTNJv8jn6Ce4dr
	 osSKToRIUA9aepsNYEbHi7SvNLeDWf43RmzhncxjTH/jPZh2N28NYTHkYvGLoNx8IpJj3
	 VI6MWLUpWxMmYohVWkF0956lP8a2D575x4wJTRVFp/TOmi2TAnEiRuCpjlCPWQg789w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981330;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=Wcc09HYYWVeDM20ZHZCCpdg7IcGxe3v0zzNMwmWci4k=;
	b=1v8srErVxE27ZaDQ4s/NJn+t9OVwpX8JiNyVffhUBUvqWe+ZCNGrfk2Dp6s+5EHwxCLJ
	 nrA8LfAB17VEolFEaBhNRrZDUaLcHREM54SKpN2TQwZo8xkzxepYNxGWhZC1UDQvshscs
	 MYJQyjori0VqB/2deXNssAavpQqfLOAYxnowJeXd9gtsbOYZNPqm1ezXNlfe44UcvHtPr
	 MTHyheQIRgvAw9etuspoq02xSqCuPXcJ4lMR0kklQpwFZ4Jo3G8NsjXmLHYCIvxAjptZM
	 0M9KiRHpQNLT0Wou4iaxBlcgy6PtUIP3Mgn2qEEYULaNxDHroGkBE6XHO7UkOVacy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sXjVORZe;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2FB606A6B7;
	Fri, 11 Dec 2026 09:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2FB606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sXjVORZe
X-UUID: 408f1eb6f54511f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=Wcc09HYYWVeDM20ZHZCCpdg7IcGxe3v0zzNMwmWci4k=;
	b=sXjVORZeagVppH2Wmi6zopte32C6XYnBeEHEpfM61YUmeR62sAXSrYKOAAaGMD41yFWYc+4blfO3CLwCUjDoEG2xwStx+sG6UwwAFm91Q1Rv1GbDPfJFaHtZuDDi6/I1eyTFp0gDU6xI7q4iRqUj/K6FWVDV4x3vR7aWdx9lPBg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f1a40a0a-6464-4175-aaca-c234fa2ca410,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:0e44accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 408f1eb6f54511f1b9cf3d4034dccee2-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1069034268; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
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
Subject: [PATCH 06/12] soundwire: mediatek: add machine selection tables
Date: Fri, 11 Dec 2026 17:27:40 +0800
Message-ID: <20261211092750.47819-7-trevor.wu@mediatek.com>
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

Add the codec combination tables that are used to pick the ASoC
machine driver for the SoundWire devices found on a link.

Also read the OEM subsystem ID from the ACPI _SUB of the manager or of
the AFE, and pass it to the machine driver in the machine parameters,
as the AMD platforms do, so that the codec drivers can select their
firmware by it.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-mach.c | 537 ++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-mach.h |  20 +
 2 files changed, 557 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.h

diff --git a/drivers/soundwire/mediatek/mtk-sdw-mach.c b/drivers/soundwire/mediatek/mtk-sdw-mach.c
new file mode 100644
index 000000000000..e8a9bfcfcb80
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-mach.c
@@ -0,0 +1,537 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek SoundWire audio machine selection (codec-combination tables).
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#include <linux/acpi.h>
+#include <linux/cleanup.h>
+#include <linux/slab.h>
+#include <linux/soundwire/sdw.h>
+#include <sound/soc-acpi.h>
+#include "mtk-sdw-mach.h"
+
+static const struct snd_soc_acpi_endpoint rt1320_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 0,
+		.group_id = 1,
+	},
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 1,
+		.group_id = 1,
+	},
+};
+
+static const struct snd_soc_acpi_endpoint rt712_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+/*
+ * Config 0: SDW0 = RT1320 (amp), SDW1 = RT712 (jack codec).
+ */
+static const struct snd_soc_acpi_adr_device rt1320_l0_adr[] = {
+	{
+		.adr = 0x000030025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[0],
+		.name_prefix = "rt1320-1",
+	},
+	{
+		.adr = 0x000032025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[1],
+		.name_prefix = "rt1320-2",
+	},
+};
+
+static const struct snd_soc_acpi_adr_device rt712_l1_adr[] = {
+	{
+		.adr = 0x000130025D071201ull,
+		.num_endpoints = ARRAY_SIZE(rt712_endpoints),
+		.endpoints = rt712_endpoints,
+		.name_prefix = "rt712",
+	},
+};
+
+/*
+ * Variant of the RT1320 pair with the second amp at unique ID 0x31
+ * (the reference layout has it at 0x32).
+ */
+static const struct snd_soc_acpi_adr_device rt1320x2_l0_adr[] = {
+	{
+		.adr = 0x000030025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[0],
+		.name_prefix = "rt1320-1",
+	},
+	{
+		.adr = 0x000031025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[1],
+		.name_prefix = "rt1320-2",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_rt1320x2_l0_rt712_l1[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt1320x2_l0_adr),
+		.adr_d = rt1320x2_l0_adr,
+	},
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(rt712_l1_adr),
+		.adr_d = rt712_l1_adr,
+	},
+	{}
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_rt1320_l0_rt712_l1[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt1320_l0_adr),
+		.adr_d = rt1320_l0_adr,
+	},
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(rt712_l1_adr),
+		.adr_d = rt712_l1_adr,
+	},
+	{}
+};
+
+/*
+ * Config 1: SDW0 = 4x CS35L56 (amps, aggregated), SDW1 = CS42L43 (jack codec).
+ * Topology: uids 0x30-0x33 on link0, 0x30 on link1.
+ */
+static const struct snd_soc_acpi_endpoint cs35l56_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 0,
+		.group_id = 1,
+	},
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 1,
+		.group_id = 1,
+	},
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 2,
+		.group_id = 1,
+	},
+	{
+		.num = 0,
+		.aggregated = 1,
+		.group_position = 3,
+		.group_id = 1,
+	},
+};
+
+static const struct snd_soc_acpi_endpoint cs42l43_endpoints[] = {
+	{ /* Jack Playback Endpoint */
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* DMIC Capture Endpoint */
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* Jack Capture Endpoint */
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+static const struct snd_soc_acpi_adr_device cs35l56x4_l0_adr[] = {
+	{
+		.adr = 0x00003001FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[0],
+		.name_prefix = "AMP1",
+	},
+	{
+		.adr = 0x00003101FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[1],
+		.name_prefix = "AMP2",
+	},
+	{
+		.adr = 0x00003201FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[2],
+		.name_prefix = "AMP3",
+	},
+	{
+		.adr = 0x00003301FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[3],
+		.name_prefix = "AMP4",
+	},
+};
+
+static const struct snd_soc_acpi_adr_device cs42l43_l1_adr[] = {
+	{
+		.adr = 0x00013001FA424301ull,
+		/*
+		 * The cs42l43 Speaker Playback endpoint (num 3, the sidecar-amp
+		 * path) is intentionally not in cs42l43_endpoints: on these
+		 * boards the speaker amps are separate SoundWire peripherals.
+		 */
+		.num_endpoints = ARRAY_SIZE(cs42l43_endpoints),
+		.endpoints = cs42l43_endpoints,
+		.name_prefix = "cs42l43",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_cs35l56_l0_cs42l43_l1[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(cs35l56x4_l0_adr),
+		.adr_d = cs35l56x4_l0_adr,
+	},
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(cs42l43_l1_adr),
+		.adr_d = cs42l43_l1_adr,
+	},
+	{}
+};
+
+/*
+ * Config 2: SDW0 = 2x RT1321 (amps, aggregated), SDW1 = RT713 (jack codec).
+ * Topology: uids 0x30/0x31 on link0, 0x30 on link1.
+ */
+static const struct snd_soc_acpi_adr_device rt1321_l0_adr[] = {
+	{
+		.adr = 0x000030025D132101ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[0],
+		.name_prefix = "rt1320-1",
+	},
+	{
+		.adr = 0x000031025D132101ull,
+		.num_endpoints = 1,
+		.endpoints = &rt1320_endpoints[1],
+		.name_prefix = "rt1320-2",
+	},
+};
+
+static const struct snd_soc_acpi_endpoint rt713_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+static const struct snd_soc_acpi_adr_device rt713_l1_adr[] = {
+	{
+		.adr = 0x000130025D071301ull,
+		.num_endpoints = ARRAY_SIZE(rt713_endpoints),
+		.endpoints = rt713_endpoints,
+		.name_prefix = "rt713",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_rt1321_l0_rt713_l1[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt1321_l0_adr),
+		.adr_d = rt1321_l0_adr,
+	},
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(rt713_l1_adr),
+		.adr_d = rt713_l1_adr,
+	},
+	{}
+};
+
+/*
+ * Config 3: SDW1 = CS42L43 (jack codec) + 2x CS35L56 (amps, aggregated),
+ * link0 unused. Topology: all three devices
+ * on link1, CS42L43 at uid 0x30, amps at uids 0x30/0x31 (peripherals of
+ * different part numbers may share unique IDs on one link).
+ */
+static const struct snd_soc_acpi_adr_device cs35l56x2_cs42l43_l1_adr[] = {
+	{
+		.adr = 0x00013001FA424301ull,
+		/*
+		 * Speaker Playback endpoint (num 3) excluded as in the single
+		 * link cs42l43 entry above: the amps are SoundWire peripherals,
+		 * not the cs42l43 sidecar path.
+		 */
+		.num_endpoints = ARRAY_SIZE(cs42l43_endpoints),
+		.endpoints = cs42l43_endpoints,
+		.name_prefix = "cs42l43",
+	},
+	{
+		.adr = 0x00013001FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[0],
+		.name_prefix = "AMP1",
+	},
+	{
+		.adr = 0x00013101FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[1],
+		.name_prefix = "AMP2",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_cs42l43_cs35l56x2_l1[] = {
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(cs35l56x2_cs42l43_l1_adr),
+		.adr_d = cs35l56x2_cs42l43_l1_adr,
+	},
+	{}
+};
+
+/*
+ * Config 4: SDW1 = CS42L43 (jack codec) + 4x CS35L56 (amps, aggregated),
+ * link0 unused. All five devices on link1: CS42L43 at uid 0x30, amps at
+ * uids 0x30/0x31/0x34/0x35 (peripherals of different part numbers may
+ * share unique IDs on one link).
+ */
+static const struct snd_soc_acpi_adr_device cs35l56x4_cs42l43_l1_adr[] = {
+	{
+		.adr = 0x00013001FA424301ull,
+		/* Speaker Playback endpoint (num 3) excluded as on the other
+		 * Cirrus entries: the amps are SoundWire peripherals, not the
+		 * cs42l43 sidecar path.
+		 */
+		.num_endpoints = ARRAY_SIZE(cs42l43_endpoints),
+		.endpoints = cs42l43_endpoints,
+		.name_prefix = "cs42l43",
+	},
+	{
+		.adr = 0x00013001FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[0],
+		.name_prefix = "AMP1",
+	},
+	{
+		.adr = 0x00013101FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[1],
+		.name_prefix = "AMP2",
+	},
+	{
+		.adr = 0x00013401FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[2],
+		.name_prefix = "AMP3",
+	},
+	{
+		.adr = 0x00013501FA355601ull,
+		.num_endpoints = 1,
+		.endpoints = &cs35l56_endpoints[3],
+		.name_prefix = "AMP4",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr mtk_sdw_cs42l43_cs35l56x4_l1[] = {
+	{
+		.mask = BIT(1),
+		.num_adr = ARRAY_SIZE(cs35l56x4_cs42l43_l1_adr),
+		.adr_d = cs35l56x4_cs42l43_l1_adr,
+	},
+	{}
+};
+
+static struct snd_soc_acpi_mach mtk_sdw_machines[] = {
+	{
+		.link_mask = BIT(0) | BIT(1),
+		.links     = mtk_sdw_rt1320_l0_rt712_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	{
+		.link_mask = BIT(0) | BIT(1),
+		.links     = mtk_sdw_rt1321_l0_rt713_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	{
+		.link_mask = BIT(0) | BIT(1),
+		.links     = mtk_sdw_rt1320x2_l0_rt712_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	{
+		.link_mask = BIT(0) | BIT(1),
+		.links     = mtk_sdw_cs35l56_l0_cs42l43_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	/*
+	 * The four-amp single-link entry must precede the two-amp one:
+	 * matching is first-fit and tolerates extra enumerated peripherals,
+	 * so on a four-amp board the two-amp entry would otherwise win and
+	 * register a card with only half the speakers.
+	 */
+	{
+		.link_mask = BIT(1),
+		.links     = mtk_sdw_cs42l43_cs35l56x4_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	{
+		.link_mask = BIT(1),
+		.links     = mtk_sdw_cs42l43_cs35l56x2_l1,
+		.drv_name  = "mtk_sdw_mc",
+	},
+	{}
+};
+
+static void mtk_sdw_log_peripheral(struct device *dev,
+				   struct sdw_slave *slave)
+{
+	dev_info(dev,
+		 "[%d] class=0x%02x mfg=0x%04x part=0x%04x uniq=0x%x ver=0x%x\n",
+		 slave->bus->link_id, slave->id.class_id, slave->id.mfg_id,
+		 slave->id.part_id, slave->id.unique_id, slave->id.sdw_version);
+}
+
+static struct sdw_peripherals *mtk_sdw_get_peripherals(struct mtk_sdw *mst)
+{
+	struct sdw_peripherals *peripherals;
+	struct sdw_slave *slave;
+	struct sdw_bus *bus;
+	int max_peripherals_num;
+	int i, idx = 0;
+
+	max_peripherals_num = mst->num_links * SDW_MAX_DEVICES;
+
+	peripherals = kmalloc_flex(*peripherals, array, max_peripherals_num,
+				   GFP_KERNEL);
+	if (!peripherals)
+		return NULL;
+
+	for (i = 0; i < mst->num_links; i++) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+
+		bus = &mst->links[i].core.bus;
+		mutex_lock(&bus->bus_lock);
+		list_for_each_entry(slave, &bus->slaves, node) {
+			if (idx >= max_peripherals_num) {
+				dev_warn(mst->dev, "slave count exceeds capacity, truncating");
+				break;
+			}
+			peripherals->array[idx++] = slave;
+			mtk_sdw_log_peripheral(mst->dev, slave);
+		}
+		mutex_unlock(&bus->bus_lock);
+	}
+	peripherals->num_peripherals = idx;
+
+	return peripherals;
+}
+
+/*
+ * The platform firmware publishes the OEM subsystem ID as ACPI _SUB, either
+ * on the SoundWire manager node or on the AFE node, as eight hexadecimal
+ * digits in SUBSYS order: the device first and the vendor last. Pass it to
+ * the machine driver the way the PCI based platforms do, so that the codec
+ * drivers can build their firmware names from it.
+ */
+static void mtk_sdw_set_subsystem_id(struct mtk_sdw *mst,
+				     struct snd_soc_acpi_mach *mach)
+{
+	struct device *devs[] = { mst->dev, mst->afe_dev };
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(devs); i++) {
+		const char *sub __free(kfree) = NULL;
+		u32 val;
+
+		if (!ACPI_HANDLE(devs[i]))
+			continue;
+
+		sub = acpi_get_subsystem_id(ACPI_HANDLE(devs[i]));
+		if (IS_ERR(sub)) {
+			sub = NULL;
+			continue;
+		}
+
+		if (strlen(sub) != 8 || kstrtou32(sub, 16, &val)) {
+			dev_warn(mst->dev, "unexpected ACPI _SUB '%s'\n", sub);
+			continue;
+		}
+
+		mach->mach_params.subsystem_vendor = val & 0xffff;
+		mach->mach_params.subsystem_device = val >> 16;
+		mach->mach_params.subsystem_id_set = true;
+		dev_dbg(mst->dev, "SSID %04x%04x from ACPI _SUB of %s\n",
+			mach->mach_params.subsystem_vendor,
+			mach->mach_params.subsystem_device,
+			dev_name(devs[i]));
+		return;
+	}
+}
+
+struct snd_soc_acpi_mach *mtk_sdw_machine_select(struct mtk_sdw *mst)
+{
+	struct sdw_peripherals *peripherals;
+	struct snd_soc_acpi_mach *mach;
+	const struct snd_soc_acpi_link_adr *link;
+
+	peripherals = mtk_sdw_get_peripherals(mst);
+	if (!peripherals)
+		return NULL;
+
+	if (!peripherals->num_peripherals) {
+		dev_dbg(mst->dev, "no SoundWire peripherals enumerated\n");
+		kfree(peripherals);
+		return NULL;
+	}
+
+	for (mach = mtk_sdw_machines; mach->link_mask; mach++) {
+		for (link = mach->links; link && link->num_adr; link++) {
+			if (!snd_soc_acpi_sdw_link_slaves_found(mst->dev, link,
+								peripherals))
+				break;
+		}
+		if (link && !link->num_adr) {
+			mach->mach_params.links     = mach->links;
+			mach->mach_params.link_mask = mach->link_mask;
+			mach->mach_params.platform  = dev_name(mst->afe_dev);
+			mtk_sdw_set_subsystem_id(mst, mach);
+			kfree(peripherals);
+			return mach;
+		}
+	}
+	dev_dbg(mst->dev, "no SoundWire machine matched\n");
+	kfree(peripherals);
+	return NULL;
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw-mach.h b/drivers/soundwire/mediatek/mtk-sdw-mach.h
new file mode 100644
index 000000000000..158aae2652b1
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-mach.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire audio machine selection (codec-combination tables).
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_MACH_H
+#define __MTK_SDW_MACH_H
+
+#include "mtk-sdw-common.h"
+
+struct snd_soc_acpi_mach;
+
+/* mtk-sdw-mach.c: match enumerated SoundWire peripherals against the codec-
+ * combination tables; returns the machine row to spawn, or NULL.
+ */
+struct snd_soc_acpi_mach *mtk_sdw_machine_select(struct mtk_sdw *mst);
+
+#endif /* __MTK_SDW_MACH_H */
-- 
2.45.2

