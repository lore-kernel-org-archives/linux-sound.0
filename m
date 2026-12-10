Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881906;
	b=w/gUidw71s+Q7UfAfZHwvfVQ9QshLZdnoba0i2qAF75fhb8hhxV/JnMGWWLr85t2bNur
	 5QscRLGCKhkw2ar9lse1Iljxk06WbbEpVuVmw5fTQHaaSbGQp8oGSNQFTgCo033QLWFeL
	 lhqB3WU8XoZ0iLKBcxGf7yb5215awU1EriiKjxfHrlI55I/I8+aWP3nm0ocdQlYpk6NLA
	 hbSJn7CHWxZfvmc4R8ykPX9KFfaKkdaKQ7l/kryDjzdfmNG2fWdP9qP2E3AgRHGLQ48pW
	 iphyvDMups9lV+LAbwW03ui2nPBg/CwE9ePhpQ7gmqpOOwHUiCi09p5klG8mAXBe9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881906;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UK2W9pnLPqWtBRd4pC4j1FhtWZZLItMqU/W9wLlWMWs=;
	b=csnx7ZiEwsOtmww2pVTWdx9Ev4gpkim+i+ht7lvpX61/VNA63j7xmeHuSUVY+Xb3mLCh
	 NHdZz0Vytv2YVT0vCQ+2FKOisrABcFIL2bz35Tv9o7tyaJIVJ2D1gbfeliSITLpUhymxz
	 US/lxQNUk4/dBxuKEBKVKrhBQ1JHOvlOg/5k7g0Y9T/0aahhg+fWlxKYh0lDvbxkurI0o
	 LA/l9JD3h4ILIuyhfL+tY3VysREBuRLxHUc7jw+yFWgxV/ptcg7myLIvPs9de7XKxS8k4
	 lwo+Di5F8nazXXl4g2WdxaPuSijXhBY8otMPelS08bxfkC2vjsv+fBHRWB/h2s3+4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rw0AiZSD;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7F3606A325
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rw0AiZSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796881907; x=1828417907;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=lpO7sV26aMaBm29qpIDnJFTKfmEGdjE5cDUUhKLC+as=;
  b=Rw0AiZSDrulusg+s2SPvw4cv2727JkrRZfUt9Xv63mL02Y02bqODB+RC
   7hsWFvJLQMoN5Uw3ujGnggyOEBtFBrStinvml87CyEWtZg2NOb8WOdE6B
   t5ZHofLM2KHROJODi8+AUNWZjmx4ljUh7LIMJVe6rTIjGJP9aAzcfcBSU
   K+7ZrqzjqTzVpoV3o8NSVbCJgv1BcMxYJE0ticLofYLF//xjeVXR/JVwy
   23oJibz7iDwsTynf2jzlNy4WjUVu6MSXhYF4Kc1EbEahQTCvxULh71OtX
   f7trs72neb952BLEAHZZzHNNchRejFrB9NPJwj0S6sW+uRz6w0s4FBZkp
   g==;
X-CSE-ConnectionGUID: QuTYOB3JQF6bVpLV71OBaw==
X-CSE-MsgGUID: cXLJBJFNRkeIIb7PvySrQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="628403"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="628403"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:51:46 -0800
X-CSE-ConnectionGUID: b7AKBHrpR1ahVnZg2R3Izg==
X-CSE-MsgGUID: N8ujKgFOQeWP3YhoVYCDjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15671419"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:51:43 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: broonie@kernel.org,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	bard.liao@intel.com,
	peter.ujfalusi@linux.intel.com,
	Deep.Harsora@Dell.com
Subject: [PATCH] ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
Date: Thu, 10 Dec 2026 13:51:36 +0800
Message-ID: <20261210055136.3908364-1-yung-chuan.liao@linux.intel.com>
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

Add a match table entry for the RPL platforms that have a single
rt722 SDCA codec on SoundWire link 0:

  link 0 mfg_id 0x025d part_id 0x0722 version 0x3

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>
---
 .../intel/common/soc-acpi-intel-rpl-match.c   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-rpl-match.c b/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
index b83ac2e6337c..e798e88da8f3 100644
--- a/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
@@ -57,6 +57,27 @@ static const struct snd_soc_acpi_endpoint cs42l43_endpoints[] = {
 	},
 };
 
+static const struct snd_soc_acpi_endpoint rt722_endpoints[] = {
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
+	{
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
 static const struct snd_soc_acpi_adr_device cs42l43_0_adr[] = {
 	{
 		.adr = 0x00003001FA424301ull,
@@ -192,6 +213,15 @@ static const struct snd_soc_acpi_adr_device rt714_3_adr[] = {
 	}
 };
 
+static const struct snd_soc_acpi_adr_device rt722_0_single_adr[] = {
+	{
+		.adr = 0x000030025D072201ull,
+		.num_endpoints = ARRAY_SIZE(rt722_endpoints),
+		.endpoints = rt722_endpoints,
+		.name_prefix = "rt722"
+	}
+};
+
 static const struct snd_soc_acpi_link_adr rpl_cs42l43_l0[] = {
 	{
 		.mask = BIT(0),
@@ -373,6 +403,15 @@ static const struct snd_soc_acpi_link_adr rpl_sdw_rt1316_link12_rt714_link0[] =
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr rpl_rt722_only[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt722_0_single_adr),
+		.adr_d = rt722_0_single_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_link_adr rpl_sdca_rvp[] = {
 	{
 		.mask = BIT(0),
@@ -545,6 +584,12 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_rpl_sdw_machines[] = {
 		.drv_name = "sof_sdw",
 		.sof_tplg_filename = "sof-rpl-rt711-l2-rt1316-l01.tplg",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = rpl_rt722_only,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-rpl-rt722-l0.tplg",
+	},
 	{
 		.link_mask = 0x1, /* link0 required */
 		.links = rpl_rvp,
-- 
2.43.0

