Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882205;
	b=cb2nQaACSqO6GTMGJrP81iKMA5BpR8CxQPvDo28wpT9gg1ZAQ6k6DSN4UgLDVGVolYMZ
	 RmQBsCi/qgaONjZIBQhGr4bBISAfl5Eym3+7qu/6AegUXg9vx+4NBgHRyJS9bDeD0uwQp
	 S3wwgLzpS33QbnmiamjT1vPoxkrNmnlYLdYM3YLelZ4DhskwulN4ievmJWTbhcDvNIQ6w
	 60SjSiqiU0TO7+eovpKbvJnwXVWPzJQXipotNjBp1dCPy2fGulBsZa86i5yrmZWR/Lurx
	 ArfhVoos639hwzNEDN1wO+/L69Bb/SEx+Szkcu2sDSU1jO+aEhJqN/wLZBD5Gh91BEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882205;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=muJN/777M9rrOnZzeteJZZOYhl9GjdF2PW88coNbAX8=;
	b=jA1p2u6cri1/Dz/RQxu5iwyNalPN7BaTRCpODYa9vOeDORCASlAkp9UxpAyBI2IHWHj3
	 GOzEEdxasfRnSpr3ItTAYq+ovWJ8LRvlqiRiiOBZnvmcuq5ZQQnd/stqGARVf+OF8vwpL
	 oqRBwL7EuE8zUfR/UceW1/zPxXd2/txxChjRJyU6zNauNqxbFXAmXbZUVwpBPv8EwDhzY
	 NBMUxeVqvM0vEDTJFJrPA1EEk1STlFHM0/J4A54Q7cavnMZp2aPb5qrgVFndYQEh1jzZj
	 QOyg5mEe5uHwxhPx33uuX9b1tgHPIYaErEbo8LL2SmAawIj5+vcmmUj8nxR4h1UV2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YSx5J16B;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46FA606A31A;
	Thu, 10 Dec 2026 05:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YSx5J16B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796882205; x=1828418205;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=IIizsPvJiVfTmIkEyZ/bTMwPXxhdTuiz83KOMjlDhrE=;
  b=YSx5J16BUK7hBYFfQ+Utx7E2BqFWbwniT4zvKCmZBHbVaLNCNdEDunSQ
   cXhRP++Kneby9jxoCtxHu1eIW+Ua8BwIT9Bfb9X5aLNLRmL/ezVG3jdVv
   VUncmTKtA+ccyvZFviRgv4zjqfdPU8P4X1U5NAkhjNv2nEolt7adjKVx7
   eadoft7kXhJL7Ds9i47g5AXixQOkpq6DnLclssL5q3uwM7hOZpPsCq72N
   i1I108DEDmzNTIdcOhOn0VOvorDo6CZgA4DzEbJmwt2laseTmctoVNHo7
   2PqMrrjMixD/AI2FYBYYAYNhOSEV+quxIp9FxZ+9CcUN/sliorEaHYGwR
   w==;
X-CSE-ConnectionGUID: iEyTvZ6NTF+p3G/MWF4lGg==
X-CSE-MsgGUID: Y1AG6A7WQrSLkjMCkLXXOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="628782"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="628782"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:56:45 -0800
X-CSE-ConnectionGUID: 8M1pblrvTqiPnHNicGiL8g==
X-CSE-MsgGUID: BBv4Tq/cTZuWzifoA/wX5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15672343"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:56:42 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: linux-sound@vger.kernel.org,
	vkoul@kernel.org
Cc: vinod.koul@linaro.org,
	linux-kernel@vger.kernel.org,
	pierre-louis.bossart@linux.dev,
	peter.ujfalusi@linux.intel.com,
	bard.liao@intel.com
Subject: [PATCH] soundwire: dmi-quirks: Add remap quirk for HP OMEN 16 board 8A4D
Date: Thu, 10 Dec 2026 13:56:27 +0800
Message-ID: <20261210055627.3908502-1-yung-chuan.liao@linux.intel.com>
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

The HP OMEN Gaming Laptop 16-k0001sa (board 8A4D) has the same incorrect
ACPI description as the HP Omen 16-k0005TX: the BIOS declares a rt711
on link0 and link1, while the hardware actually has a rt711-sdca on
link0 and a rt1316 on link3.

The existing hp_omen_16 remap matches on DMI product name "OMEN by HP
Gaming Laptop 16", but this model reports "OMEN by HP Gaming Laptop",
so the remap is not applied and neither codec is bound to an ACPI node.

Add a board name based match so the remap applies to this model.

Link: https://github.com/thesofproject/sof/issues/11606
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
---
 drivers/soundwire/dmi-quirks.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index 1c3c57ebc2ea..ffaa305eac3a 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -213,6 +213,14 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		},
 		.driver_data = (void *)hp_omen_16,
 	},
+	{
+		/* HP OMEN Gaming Laptop 16-k0001sa */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "8A4D"),
+		},
+		.driver_data = (void *)hp_omen_16,
+	},
 	/* PTL devices */
 	{
 		.matches = {
-- 
2.43.0

