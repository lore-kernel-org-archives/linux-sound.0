Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093816;
	b=d7XEcPXlkPdJPKYn4KwEjZzKULkytCORdreZrYmkMVCoIjcGf3dXy7CDS0/dvZwSBh18
	 lFpvj95RnnUVfm8jldiWBtUmIZ1ZjKmeoaReXyA4NXuC7P2lFa3y6b+jKkD+e2ZjKuxQq
	 tu96fuZSQlxEgehpDjfF+A2+DZtqXdfb0RfvCzPOHSJjiGCoeKWmlyd0j5XhpsvAbxz+N
	 1HwjgQyoWEIx2UrL7fK3jSLHTmpP2M32gjuJp1HTXsaka02nmweCZQPY/oTof/Wfe+C/H
	 uQU2E1Yv5fabfeHbZmQF8CVZ4Z1ul7r4AwK/VulkcqVAWe7MPLhTj/zs8qPUs5RCOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093816;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=RFdVZDMvngg4wc6uMd0RTXPiJR1FZa7am6qmaXsal34=;
	b=nSFuyc1AW9eNac2FGyT7bdX+gxCeNBAXhlqgC3DCbAmuMvbW/ptnfqzCC+yxchRCcEAe
	 jDkMgIIvoFUhe6G0JwgtaOvJyhElMzS3Fc1lacwsxqQIBwJUr0lhdXyRoE71jHL3VFhJb
	 ND40DLu1BCZKv7S17dGIq5Q3M0/nozalE18Pq5DjE5dwzkioUHvK9eCnAQ5OXEknhclhU
	 QCiEXQveQbbrWwYNlJ581EpJ7ipI3LDl++M+INI9DMw5oUOTOgfmRXEi9VYsPVkwXgbx1
	 dyK5H4e3hqnkgRM1UNTLrh5Kl1wbZ2686DxC2Z3AtW7xPhROwtrq+AdTjv8B9NZ2CxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=GO1R2tFB;
	arc=none smtp.remote-ip=156.224.83.207
Received: from mail-m83207.xmail.ntesmail.com (mail-m83207.xmail.ntesmail.com [156.224.83.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365FE606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=GO1R2tFB
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a2f87e;
	Tue, 1 Dec 2026 10:56:44 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v2 3/3] ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines
Date: Tue,  1 Dec 2026 10:56:36 +0800
Message-ID: <20261201025636.60506-4-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201025636.60506-1-qianghua.wang@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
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
X-HM-Tid: 0aa22f887f5709d8kunmbf374670ce5386
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTR1MVkwfQhkZT09JTk1MTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GO1R2tFB/krtJ+PcvwVRFsfZylJCQP4wH0KTfPPZj//mU7mKmo1VdXGJSZaIc+CKP6Q1K+I6lBOl3UgD+tg6aTcq4308mVkEzICP3lK2K38Lc2hK6DnUFlpbI6jNb/7JQjBq1rVfXBNCJygRf7pcOGJnN5NVSKjroJmPj/ZhHjo=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=RFdVZDMvngg4wc6uMd0RTXPiJR1FZa7am6qmaXsal34=;
	h=date:mime-version:subject:message-id:from;

Add Panther Lake and Nova Lake ACPI tables for Senary SN622x (speaker + DMIC)
using sof-*-dummy.tplg and function topologies, aligned with SN624x bring-up.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 .../intel/common/soc-acpi-intel-nvl-match.c   |  79 ++++++++++++
 .../intel/common/soc-acpi-intel-ptl-match.c   | 120 ++++++++++++++++++
 2 files changed, 199 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c b/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
index 4a67f6b72..4f0b4aa5d 100644
--- a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
@@ -9,6 +9,7 @@
 #include <sound/soc-acpi.h>
 #include <sound/soc-acpi-intel-match.h>
 #include <sound/soc-acpi-intel-ssp-common.h>
+#include "sof-function-topology-lib.h"
 #include "soc-acpi-intel-sdw-mockup-match.h"
 
 static const struct snd_soc_acpi_codecs nvl_essx_83x6 = {
@@ -66,6 +67,56 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_machines[] = {
 };
 EXPORT_SYMBOL_GPL(snd_soc_acpi_intel_nvl_machines);
 
+/*
+ * Senary SN622x on NVL: speaker + DMIC (headphone mux external).
+ * Same SDW part_id rules as PTL/codec_info (0x184c/0x6220, 0x1850/0x6224).
+ * Codec on SoundWire link 0, _ADR version nibble 0x3 (like SN624x on MTL).
+ */
+static const struct snd_soc_acpi_endpoint sn622x_endpoints[] = {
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
+#define NVL_SN622X_SINGLE_ADR(_sym, _adr)				\
+static const struct snd_soc_acpi_adr_device _sym[] = {			\
+	{								\
+		.adr = (_adr),						\
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),		\
+		.endpoints = sn622x_endpoints,				\
+		.name_prefix = "sn622x",				\
+	},								\
+}
+
+#define NVL_SN622X_LINK(_sym, _adr_arr)				\
+static const struct snd_soc_acpi_link_adr _sym[] = {			\
+	{								\
+		.mask = BIT(0),						\
+		.num_adr = ARRAY_SIZE(_adr_arr),			\
+		.adr_d = _adr_arr,					\
+	},								\
+	{}								\
+}
+
+NVL_SN622X_SINGLE_ADR(nvl_sn6220_184c_adr, 0x0000300496184c01ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6220_6220_adr, 0x0000300496622001ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6224_1850_adr, 0x0000300496185001ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6224_6224_adr, 0x0000300496622401ull);
+
+NVL_SN622X_LINK(nvl_link_sn6220_184c, nvl_sn6220_184c_adr);
+NVL_SN622X_LINK(nvl_link_sn6220_6220, nvl_sn6220_6220_adr);
+NVL_SN622X_LINK(nvl_link_sn6224_1850, nvl_sn6224_1850_adr);
+NVL_SN622X_LINK(nvl_link_sn6224_6224, nvl_sn6224_6224_adr);
+
 /* this table is used when there is no I2S codec present */
 struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_sdw_machines[] = {
 	/* mockup tests need to be first */
@@ -87,6 +138,34 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_sdw_machines[] = {
 		.drv_name = "sof_sdw",
 		.sof_tplg_filename = "sof-nvl-rt715-rt711-rt1308-mono.tplg",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6220_184c,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6220_6220,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6224_1850,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6224_6224,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{},
 };
 EXPORT_SYMBOL_GPL(snd_soc_acpi_intel_nvl_sdw_machines);
diff --git a/sound/soc/intel/common/soc-acpi-intel-ptl-match.c b/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
index 467709def..5276e46ac 100644
--- a/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
@@ -503,6 +503,98 @@ SN624X_PTL_LINK(ptl_link_sn6244, sn6244_single_adr);
 SN624X_PTL_LINK(ptl_link_sn6245, sn6245_single_adr);
 SN624X_PTL_LINK(ptl_link_sn6247, sn6247_single_adr);
 
+/* Senary SN622x: speaker + DMIC. Headphone mux is external. */
+static const struct snd_soc_acpi_endpoint sn622x_endpoints[] = {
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
+/* SN6220, part_id 0x184c, link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_184c_adr[] = {
+	{
+		.adr = 0x0003300496184c01ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_184c[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_184c_adr),
+		.adr_d = sn622x_l3_184c_adr,
+	},
+	{}
+};
+
+/* SN6220, part_id 0x6220 (SN624x-style), link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_6220_adr[] = {
+	{
+		.adr = 0x0003300496622001ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_6220[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_6220_adr),
+		.adr_d = sn622x_l3_6220_adr,
+	},
+	{}
+};
+
+/* SN6224, part_id 0x1850, link 2 */
+static const struct snd_soc_acpi_adr_device sn622x_l2_1850_adr[] = {
+	{
+		.adr = 0x0002300496185001ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l2_1850[] = {
+	{
+		.mask = BIT(2),
+		.num_adr = ARRAY_SIZE(sn622x_l2_1850_adr),
+		.adr_d = sn622x_l2_1850_adr,
+	},
+	{}
+};
+
+/* SN6224, part_id 0x6224, link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_6224_adr[] = {
+	{
+		.adr = 0x0003300496622401ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_6224[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_6224_adr),
+		.adr_d = sn622x_l3_6224_adr,
+	},
+	{}
+};
+
 struct snd_soc_acpi_mach snd_soc_acpi_intel_ptl_sdw_machines[] = {
 /* Order Priority: mockup > most links > most bit link-mask > alphabetical */
 	{
@@ -597,6 +689,34 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_ptl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-ptl-rt712-l3-rt1320-l3.tplg",
 	},
 
+	{
+		.link_mask = BIT(2),
+		.links = link_sn622x_l2_1850,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_184c,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_6220,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_6224,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(3),
 		.links = ptl_link_sn6242,
-- 
2.43.0

