Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882041;
	b=BXvcx5XUfgz1xWvYqgYkYV8BN5uNOVv6oCMLXMmHUB/cRwbXl6uwwLDg+0IPSmMcNrUZ
	 YyzPhP/wkkvTxdd0p3MQubn94kVhLcShh2MOjIlP/CDgCxtOSHHHdiW6cpCkMpejOnoZk
	 8EA2yQIgMPaAaDGG3GzzDuc0N4ADVaOUXlxeej9D3Emi1R1tTXvy9CbJ7PZq8CkJ21PUr
	 s1LYxbXtETna39Qi7GDRcpwm8liFah64moZ5RiaNdm/3bJbIPsvmVkFmGmSbAvJ08KK2o
	 EksZ13J5ihJhPm3CrrNU3IRf85X7gGi1rVFW+/WH+6Az7vc8dS68O8XSvJCXwlNERfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882041;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8EcJRrYzdPEvIf5KWX2COTbTmHdjo1XBjwV3KRO0H4c=;
	b=vpujlQFvl6r5Qh9a2LAMuEnOJUPidfUB5H7y+TsSXSBW6iemH1fl8na8iLTuTVcOm1+/
	 SeDyh1P1DXN7PfGVDuU9gVrhWdqcKaIimhsS0e0E2cAlk2pjxJb7tKDQ0RaUrykmg5Lbl
	 S6qUPHm81WdOtPZ6fkQCcqIc5vgD6Ztz0g14i4X8yLcsiZhN3kSXiNxAoH0TAMVNCE5oV
	 MOjt1yB6H+cjyULuwO1fFVzXNr1jNz/aAt5+Xf2HTMQLJmDwJNJVOnGE15PCl6mW132Rx
	 OO5Mi4jDrvew8sr7fYRUly4eFBFS3gma3b5f9CUgswiDgasjOLMgi46Ei4W2KtCdF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fby8Mxlh;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39796606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fby8Mxlh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796882041; x=1828418041;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=8EcJRrYzdPEvIf5KWX2COTbTmHdjo1XBjwV3KRO0H4c=;
  b=Fby8MxlhXTFCftzuHloHkKekiclCUBbaAKGtlbaOKtAXD+QxtyYMOC3Y
   kApn9Pmu001FcwWM1YAXJZJQCnTJTGFOlxdnf3R7cd0UY067OPkPRmtWw
   shb1qOBoRhGDB1q8aZJYIZt8Dyk2pX0B9TATkdm2NYqtfrk1AkOowPwGT
   P+BnQ/D7C0lFZ1UgT5tSrsnTDceeWi3zj6HUNTbF/+HgFOv9U6CMHh9UC
   VIwKknPmZJKtWeim/yEyfg56UPLF1+9WYHEzAucJhBUqtEkMQxzU6spV3
   8Fj5wfSc2h1JCY93/jlzkUZvuUE1b5d2r8MAi/tju7FpllKBJnrL+CT9H
   g==;
X-CSE-ConnectionGUID: yeLZIQHNRLCutnQG0uYx0g==
X-CSE-MsgGUID: hlNlk6ghRLGpPWlojMvlqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5883787"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5883787"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:53:59 -0800
X-CSE-ConnectionGUID: sdVLFB5iRmGVs14cbZM3lA==
X-CSE-MsgGUID: vPlMMWUMTKC+I9uUv6+vAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15372133"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:53:36 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: broonie@kernel.org,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	bard.liao@intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH] ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D
Date: Thu, 10 Dec 2026 13:53:24 +0800
Message-ID: <20261210055324.3908422-1-yung-chuan.liao@linux.intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HP OMEN Gaming Laptop 16-k0001sa (board 8A4D) reports DMI product
name "OMEN by HP Gaming Laptop", which does not match the existing
"OMEN by HP Gaming Laptop 16" quirk. Without SOF_SDW_TGL_HDMI only 3
iDisp DAI links are created and topology loading fails with:

  can't connect DAI HDA3.OUT stream iDisp4

Add a board name based match with the same quirk as the HP Omen
16-k0005TX.

Link: https://github.com/thesofproject/sof/issues/11606
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
---
 sound/soc/intel/boards/sof_sdw.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/intel/boards/sof_sdw.c b/sound/soc/intel/boards/sof_sdw.c
index b3e88dce0c25..d8411cfcd2db 100644
--- a/sound/soc/intel/boards/sof_sdw.c
+++ b/sound/soc/intel/boards/sof_sdw.c
@@ -454,6 +454,16 @@ static const struct dmi_system_id sof_sdw_quirk_table[] = {
 		.driver_data = (void *)(SOF_SDW_TGL_HDMI |
 					RT711_JD2),
 	},
+	{
+		/* HP OMEN Gaming Laptop 16-k0001sa */
+		.callback = sof_sdw_quirk_cb,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "8A4D"),
+		},
+		.driver_data = (void *)(SOF_SDW_TGL_HDMI |
+					RT711_JD2),
+	},
 	/* RaptorLake devices */
 	{
 		.callback = sof_sdw_quirk_cb,
-- 
2.43.0

