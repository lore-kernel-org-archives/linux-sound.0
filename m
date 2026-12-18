Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601139;
	b=ZqKsrDUNycaGQ2ysBQrU/okE0pG6nGyAFZAXAyQwIf1O69/6kADknWhc/ad8apmHzT3T
	 l9QTxrwbTKmiMnZS+94r5ImMtTqg8q3hSv8VQxE9+xA8Y+83nWOujvsFef+qqhVx1gwtf
	 hveS5Jtr2w+IY25Dbb5NQXzx9vaQFgQm3oxOy9x7hrjwX48yRvws1GJ32jnQ7nLTFfAaE
	 agD2pOLS+oGcyMl1lsaQbrl4tI6MTtxbOoVHyd9P0vC5vfXnVTiiYVmm9GbGfPemM4+N/
	 4kppItz02FrEKxQMkAS4nLcGZtGVEnG0IHx15505YIJyY8fYWUDQU9zYQqHpS3s7ZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cy+e8GhzD69OBTShiERp12ALZrVOqEDkhmarT8bvTIQ=;
	b=SaEzD7Qm+Mfph78O1Tu8V9iZKRV0O2iF7r41lHM+CLYo+tPROC0bFvNj5dhBtIAUor4i
	 YiC8a3brFWVG79RHB2/HVuDz16VNsMH4hoMvElnxAeBiunYUm2B7UloJOniC6SdXN8Qhu
	 +DK72VP0KhkhymDOInZinbyPc9dHGmukeLcZ6J9Kq3PkeHJEpaKzeJy/oGvn4T38GvGKh
	 JQ8PVcdvv7UBLap77zxQKBxL/IyrWjIbZauxofxK6NzXjmFFwnvXJl/kbBWuFO9+MH1XS
	 /oSBPK9Zih0/cHBfSrcyw095TpEQ/1NHuPijFKnMGZBxAXYgGRuAd5VrmRIIs4oV6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VSUQKYgw;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCEB606A331
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCEB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VSUQKYgw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797601139; x=1829137139;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cy+e8GhzD69OBTShiERp12ALZrVOqEDkhmarT8bvTIQ=;
  b=VSUQKYgwuR+KnT4NgcarNBjiuJQIKHg23pdVLuvVyxUWlYkxNuHxANEt
   WmK6HSA+5/gnlJ+puNU/gjvKWBzq8v6IolBQIDZTp4fT5O2gGwdyETJGU
   FSbwHL71hYbL0QY6yd0f0MXHpFNL/V5ktjCAwLPI3rau6AkJ03hRD1XPS
   +Fce/0JzA3EFJ8tPrFC72D1yJubdE1v3+qiDbsXnS08/FgT/FRMOUc7eh
   Gx3rCaya5rg2uvQsC0OY5ywj2wIujhU3SsCTWJYu/ccw0X3AWSOcuJyog
   afSJpxxbY9f6RQp1zM5TS03GHsr6qVJko41PYbNSZWhjqt00VhJRfFSgg
   w==;
X-CSE-ConnectionGUID: Ss+27SzWSwKthY+eAhXfLw==
X-CSE-MsgGUID: RRE2pdLIQvux7VSJdATopw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6696460"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6696460"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:38:59 -0800
X-CSE-ConnectionGUID: r5nC83K2QkSXQji2lELwzQ==
X-CSE-MsgGUID: 7t8cDMgKTBWDtBKCjDwB6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062718"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO pujfalus-desk.intel.com) ([10.245.244.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:38:57 -0800
From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
To: vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	ckeepax@opensource.cirrus.com
Subject: [PATCH 1/2] soundwire: dmi-quirks: add Lenovo Yoga Slim 7 14IPH11 (83QN)
Date: Fri, 18 Dec 2026 15:38:55 +0200
Message-ID: <20261218133856.28366-2-peter.ujfalusi@linux.intel.com>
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

The Lenovo Yoga Slim 7 14IPH11 with DMI product name 83QN has the same
ACPI description as the 83QM variant: an RT722 is declared on link 3
which is not present and never attaches, leaving the machine with no
audio.

Commit c3133906d5bd ("soundwire: dmi-quirks: add Lenovo Yoga Slim 7i
14IPH11") added the quirk for 83QM only. Add a DMI match for 83QN to
also use the ghost_realtek table.

Link: https://github.com/thesofproject/linux/issues/5882#issuecomment-7706070706
Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---
 drivers/soundwire/dmi-quirks.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index 880b41c3c911..d036071fcb62 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -295,6 +295,13 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		},
 		.driver_data = (void *)ghost_realtek,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83QN"),
+		},
+		.driver_data = (void *)ghost_realtek,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-- 
2.56.1

