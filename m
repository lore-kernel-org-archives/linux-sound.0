Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601140;
	b=fF9W8awFAVduogncudg135RlAqld7xYeGBJJzY/gFBfnUcj1NbcZ0hKyUomtnqRo5ol+
	 KQiOIILSXDvaP9xFg0xPx/Xcn2yK/Hjytx8XMc4a+TsFK09ty5IccW1+e864LDIoLP616
	 Eu9ql1U/npsfhDXE128b2eDetJIxAr6KdBbW8mHmYZd8prmRr/P8Hz7tlz8p7sR20y+BU
	 5DaXzua3S0I+4ljP6wq1itOaqGjs+VK2LJQrs2A9j1dmT/DDN6j4uWjc6PFFE59ucOUzo
	 /xhHKeBjiVdNGLAELZVqMlJ/1rbAhyTAVKUtpjTmeFsJmbEUqhX93A9FRIIO3Qd0YKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zt8WxVcoIlsHCxPylMV8x4wn3PK/o8wMCUQ14Y3vOyE=;
	b=fouXxZXB+zsGI3lJRCnAWC07HPbupWQgby6Pq/gCHANGjnRDysvhwJRkjPZSa7uWotWt
	 oPzp0n+37/BuTZuQmLSXDs/1J/5gt82NrtLHZgN3QZVpoUyjR5/GkSh00ebp8ma4GOLu7
	 epogubntewd4A3A8kVRYGnfKF+V94jqBzg9cVpeWerqBu/i/WTSmHFblWKmy8MFlh/0i3
	 UsRW8s9IOv+IFQ84xIzDWk4NRETl51yrUPXlotO6h3AthxGewvJa+H20GFvdGd8pDNkSk
	 PHqwiS0sNTRsP0NSB8SALY02SzT3gfuawU+Goh91GP3O/0iVU6DjxPJBVw/dNkBQlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ItpyzX4A;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71104606A331
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71104606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ItpyzX4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797601141; x=1829137141;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Zt8WxVcoIlsHCxPylMV8x4wn3PK/o8wMCUQ14Y3vOyE=;
  b=ItpyzX4AAFH5rX95pqjGTzX/kzmDy4o2zCvFU6Osf41vh9/Y6Bp6ocBe
   WzgBZI9A4m3SG4BoF2wZPPsecj/N6QSz7gI29fONH/iM7UhXMqhOkpwi8
   bqPJP3Qn+TvVnMHJ5zA5zXSzoNUuFXR1bHkxoooErrAXWDHzIDsQL1f3l
   gyTEbicpgRADBOiSHBs4YZOOQMImUijM/4vRepBYApFSi9tLtiliuHsaT
   Ow9APvwb/aaHh/TxTUiYkjEiCJf85bR0fMq3gz8UoHsEIOkfg4qaAAVvu
   3yoHcyNCUzC3GfZMbkHibqq9xC6FhjfFmaI3UP/FeZLDWjtmHeCkG+qm8
   w==;
X-CSE-ConnectionGUID: YN9OMgygREOTln8rAx6D5Q==
X-CSE-MsgGUID: OZGrs11OQXmDcm/Fjr4zrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6696466"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6696466"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:39:00 -0800
X-CSE-ConnectionGUID: XMd9SJn4Qsm1PWl2XTdwGA==
X-CSE-MsgGUID: IeIiTROcR4unkwrD05UhBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062720"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO pujfalus-desk.intel.com) ([10.245.244.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:38:59 -0800
From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
To: vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	ckeepax@opensource.cirrus.com
Subject: [PATCH 2/2] soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7 14ILL10
Date: Fri, 18 Dec 2026 15:38:56 +0200
Message-ID: <20261218133856.28366-3-peter.ujfalusi@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218133856.28366-1-peter.ujfalusi@linux.intel.com>
References: <20261218133856.28366-1-peter.ujfalusi@linux.intel.com>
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

The Lenovo Yoga Slim 7 14ILL10 (DMI product name 83JX) reports both a
cs42l43 and an rt711 on link 0, but the rt711 does not physically exist.

The same laptop also ships with the DMI product names 83MC and 83NM, see
commit b2f7fdb7fb7c ("ASoC: Intel: sof_sdw: Fix DMI match for Lenovo
83JX, 83MC and 83NM").

Use the ghost_rt711 table to disable the ghost device on all three
variants.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---
 drivers/soundwire/dmi-quirks.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index d036071fcb62..4819083d6ef6 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -332,6 +332,27 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		},
 		.driver_data = (void *)microsoft_sp11_intel,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83JX"),
+		},
+		.driver_data = (void *)ghost_rt711,
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83MC"),
+		},
+		.driver_data = (void *)ghost_rt711,
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83NM"),
+		},
+		.driver_data = (void *)ghost_rt711,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-- 
2.56.1

