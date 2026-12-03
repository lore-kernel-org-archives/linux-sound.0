Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281534;
	b=wOO/LVQmLaeydfmxSApu6vo2pbwyT6l07PLLBfD+/khi4EwTcVnlaDRnfVZTOVyo4nCg
	 u8H7ahGJiwAJaYVDdurqFpm2Cn8HQ/DKojqUrd/m/Ve/6+4D3fUQAqzk00WToJJYziO6Y
	 tkV8lYBXC4t2HnkvKV7jd0gJ3OSUOHjNwnP5C4gFRzRscXCCD5/9Ld3P529vbCps45Xgh
	 zLDqxsPYqMpe7YXqhTNbcaZrTDURJgdzv32FDtXpu/4lifBK9rcwBdYJpogMTalfdA+Fx
	 vK25wbsQg+cL6T1F7T8cUbMs8Fwj4xj6enU3CuEa3XN0B4Dt5d97OV2QcblB4JGLBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0hCACM8liDFAZXt7FjDrJAAWXySzDXuWK22nZ82ykBI=;
	b=PPYiRk19fDbVtANvjcGymSonmTdfsyCxIcxe8D9l8o7BSg+xyIpE9UXfzMyGJq2ZJi6k
	 DadP8s3jXHz2m7JHuFVawHf4TOYCWWPC9B2CP2QWuoL5WHFDXeiOglV8HuMJE02wQ644S
	 gLZKpis/78IpegaEAxc4aUuufov6GzLmR3MpRBtsI4MAbwosupTbhoj8THedy8l+V+jv7
	 mlqdWr8JQGPprHMfK3Qx6L+IihPgpKPY/JgQa80ncwvFsbzzp8XxyEvwPU9S9NkAi7qZP
	 36QF+f6dPoXSRlbccgweT/2NY4i5GlvS+KHUrE/jVopc81bamrK/EfHheNnS32BIZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l2NSfB3X;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECCF606A32F
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ECCF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l2NSfB3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796281534; x=1827817534;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0hCACM8liDFAZXt7FjDrJAAWXySzDXuWK22nZ82ykBI=;
  b=l2NSfB3XfO5EVQ+N+RBSbEEHmP+VMFjCYLkUaixzjHEOyLMfFNoyYmEE
   pYo5ydFdToyza8xZZaKVY4tLnbn6HNj76RGWEk63Jjl4gILspvw3hOsUP
   k433XHwg/wAf9cZsCjRMkOYMC2s734Tg2MHX4Q8jnCKKAhnRrH9cu4xC6
   dUtw3/WThg9gGa5qgmB87nTE7Xa5t/AdPKKIKzq0iE+o/E4VN/pGBv9up
   Cta40OB7csVu9G+lcjcHby0H7Z2mIf7LeAlJD6XgKEeP3b80oLQq4gg9/
   oPp1gwKYvAaZpBxbCiwUzYXiguz1fbTejQheDz9KmfStOdOEn3u2Vjy4G
   g==;
X-CSE-ConnectionGUID: /Ls5vLljT2SBzGRSJAPmfQ==
X-CSE-MsgGUID: uktpatmbT+SKpOY8ob8pmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5306525"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5306525"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:05:34 -0800
X-CSE-ConnectionGUID: MybOLW6+QkG+rBRY2OC5rg==
X-CSE-MsgGUID: 7Qp+BmkURaq+ZFOzZNdDnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13554532"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:05:32 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: broonie@kernel.org,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	bard.liao@intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: add rt721 on link 0 config
Date: Thu,  3 Dec 2026 15:05:19 +0800
Message-ID: <20261203070519.3434782-1-yung-chuan.liao@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Add a SoundWire machine entry for a single RT721 SDCA codec
(part id 0x0721, version 0x3) on link 0. Use the dummy topology
since the audio functions are provided by the function topologies.

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
---
 .../intel/common/soc-acpi-intel-arl-match.c   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-arl-match.c b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
index bddeb1225e5d..6c76edf7c939 100644
--- a/sound/soc/intel/common/soc-acpi-intel-arl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
@@ -291,6 +291,15 @@ static const struct snd_soc_acpi_adr_device rt722_0_agg_adr[] = {
 	}
 };
 
+static const struct snd_soc_acpi_adr_device rt721_0_single_adr[] = {
+	{
+		.adr = 0x000030025D072101ull,
+		.num_endpoints = ARRAY_SIZE(jack_amp_g1_dmic_endpoints),
+		.endpoints = jack_amp_g1_dmic_endpoints,
+		.name_prefix = "rt721"
+	}
+};
+
 static const struct snd_soc_acpi_adr_device rt712_0_agg_adr[] = {
 	{
 		.adr = 0x000030025D071201ull,
@@ -542,6 +551,15 @@ static const struct snd_soc_acpi_link_adr arl_rt712_l0_rt1320_l3[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr arl_rt721_l0[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt721_0_single_adr),
+		.adr_d = rt721_0_single_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_link_adr arl_rt712_l0[] = {
 	{
 		.mask = BIT(0),
@@ -733,6 +751,13 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_arl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-arl-dummy.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
+	{
+		.link_mask = BIT(0),
+		.links = arl_rt721_l0,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(0),
 		.links = arl_cs42l43_l0,
-- 
2.43.0

