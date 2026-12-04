Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395055;
	b=qq3sCCTGuTwrz3ybejVvvy4MzCypqMLVLNh9ySUcSsMHzK2s89OUTn2anxLwK+MHiUGM
	 BtlPrS2lyzJZII1WCaqsD4EslHufwkIY1EHsT9uby1yBfWKZJAIDqN7CvzkMVmALKlvgD
	 QNnwkkLowq/rsH5wI12uUx1y0kVIQQZdZM2wZOmhoYxn/ZkQRMF0oTVkkiW4WvRHbLZ2M
	 B1MIJRNDnQ+tT8hoXyQjqz+tOLms+QiYvaB+N2oMNT0I4ljMyqbKeuUmdvNjkx5eKwiv8
	 JCMZll0zOpk/IMlJUBYRDm1nOsRGwbHrKY34yC2kltvO2TROggVV7BScNd1jaj9rcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MHyZVrEIcaf4q3Fxaqntn/l4W9eytBxKACN4vuyfi1Y=;
	b=3bmKTG7k58bEDVP6Gj3fypxldxONgadjjDxPZx2r4UolIeq1XKSF5jPY+q/isN/Qr/pF
	 xKhedqp5Pg05AAIn7T7miGwA0YeNlpP0piIKk2vZmVbOScKV745NslX6VlgEdyUHY3tTz
	 BPZgnKuo8WUj5T4DuUES50pn5is2dzlbs/2ymbSsqEKOofpkoqH51DEdzSIyPJBfFQtEl
	 rUHZYFc88Xs0GMxlXqnPS7Y4ST2TNW4WEAH+OjYw2pOFvjkynNuB9ci/XhF+Hf6ZQdK90
	 CmBQN3YfKNdEyegj91yZfFH1dfnzAjxWcBTbW384Sbampohh+pq600J9xyH0Na3H/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIW8o6vO;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1CB606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 14:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIW8o6vO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796395054; x=1827931054;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=MHyZVrEIcaf4q3Fxaqntn/l4W9eytBxKACN4vuyfi1Y=;
  b=kIW8o6vO7DJod3Mb/flmKd6SB8oHJ+v8CJnRw6P/4NTOVQhnJylEtZW7
   bIWy17QFtISk9sM8vWCIjr97B6v1y1XX/JSojDD0QFjNSYzxGM/qJ0NY2
   /nZMBufjQLfAIyIzOn0tyg8Is1x3n8Oh68b55x24ERxo+3AfradN4XCHg
   3o/Y9oEIH9nIB220EQIwVMgBBdoc8k9GF1adfpjJvZXi0/fQ6ZDzSbm/0
   8mM8GkOdSo2tKxj06jeZVk6RqziB36cIYiYNLGazhooRa+6c/MkHRD6lB
   WmgEydT5G4YiD1CwrIJ10YmOnU2+K3TEM8+YrLVfNezrHP4+mMZ49d8N6
   A==;
X-CSE-ConnectionGUID: aRQaYi72QnOX+xIh2efqhA==
X-CSE-MsgGUID: /yuyaQfBTHatJ5zcd8BAow==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5395812"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5395812"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:37:31 -0800
X-CSE-ConnectionGUID: CT7ZmQCzQcmf+dpPJrWqGw==
X-CSE-MsgGUID: 1MtH3CiLSa+sBGDVc0r2Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14676018"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:37:29 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: broonie@kernel.org,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	bard.liao@intel.com,
	peter.ujfalusi@linux.intel.com,
	ckeepax@opensource.cirrus.com
Subject: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: use dummy topology for cs42l43 + cs35l56
Date: Fri,  4 Dec 2026 22:37:19 +0800
Message-ID: <20261204143720.3631183-1-yung-chuan.liao@linux.intel.com>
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

The ARL cs42l43 on link 0 + cs35l56 on links 2/3 entries use
sof-arl-cs42l43-l0-cs35l56-l23.tplg as the topology name. With a
non-dummy topology name, sof_sdw_get_tplg_files() gives up on function
topologies as soon as one dai link has no matching function topology,
and SOF falls back to the monolithic topology.

Use sof-arl-dummy.tplg instead. A dummy topology name means there is
no monolithic fallback, so the card is formed from function topologies
on a best-effort basis, skipping the dai links that have no function
topology instead of falling back to the monolithic topology.

Link: https://github.com/thesofproject/linux/issues/5916
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---
 sound/soc/intel/common/soc-acpi-intel-arl-match.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/intel/common/soc-acpi-intel-arl-match.c b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
index bddeb1225e5d..837be1e6cdc7 100644
--- a/sound/soc/intel/common/soc-acpi-intel-arl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
@@ -665,21 +665,21 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_arl_sdw_machines[] = {
 		.link_mask = BIT(0) | BIT(2) | BIT(3),
 		.links = arl_cs42l43_l0_cs35l56_l23,
 		.drv_name = "sof_sdw",
-		.sof_tplg_filename = "sof-arl-cs42l43-l0-cs35l56-l23.tplg",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
 	{
 		.link_mask = BIT(0) | BIT(2) | BIT(3),
 		.links = arl_cs42l43_l0_cs35l56_2_l23,
 		.drv_name = "sof_sdw",
-		.sof_tplg_filename = "sof-arl-cs42l43-l0-cs35l56-l23.tplg",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
 	{
 		.link_mask = BIT(0) | BIT(2) | BIT(3),
 		.links = arl_cs42l43_l0_cs35l56_3_l23,
 		.drv_name = "sof_sdw",
-		.sof_tplg_filename = "sof-arl-cs42l43-l0-cs35l56-l23.tplg",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
 	{
-- 
2.43.0

