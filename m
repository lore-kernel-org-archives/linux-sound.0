Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387848;
	b=Hyv16/n2RCxVBib6/MvsqVusNSk97WMvGiLSe1kQV6XV7gxmkgCbQwziVPv2hSSW6+J9
	 NXurYSVUJvDrxGWhox33V0X9axau+TWpvYNOkILLMYAwADb/BknpIxRhLPD7YBqSvwgqG
	 0I/NJwaDMahvs64+GWHQRrWiGG7ShHrq6XsXfD/GtgPuvOek9L3f40VrSjGP1/3d5BfXO
	 eqcNjvecBdbp5JEu3Y8gzBU24j96PRN+u8ZcCf9Zh+FY7UEp4v6o6CAErvkGmzI7PoAeL
	 SQVGnuoKqq5KjZNflgnbXlReJOtdD79yyZvftqeap3fphjO/WqnznBjGznrs/g9XBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387848;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xouNb/HQPgdvK0eoXXTExH86WWv7smQkxdnDyqdsdlU=;
	b=aETQHN58zvIhI5Ywhj8Y9B8wJcw6+GevNUsqQn0CyIsajyBPy2fNbVe5mIWbjbDQzN9U
	 +OX3VKDarKM1wC09U3jdQBtzg9hBDtob3y9+m6TxMVOep8Zc9NWaTcMhsHylukEPlDMyq
	 ov4VNU1G5hyUOZihnWIN9TxmoM7d9Urrrrb8pA08HBpXDNd8znZhvFX3xJyESwnK07FNx
	 iVNeifzav6O97WbFfi9jsiI3hCgdaHE8C7zmtn0rSe3SGvoJlwZIqAJ19bmmbVavmvFSz
	 nSxfJYh/UFxU3cfIhyhgg12C4JavD9JMVyhTIzB/kzLdP294fRIdIxoASgA2GTfgmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYv4csxe;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4851606A334
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4851606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYv4csxe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387848; x=1827923848;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xouNb/HQPgdvK0eoXXTExH86WWv7smQkxdnDyqdsdlU=;
  b=OYv4csxe0w0+CgJ55qLRG1DbSs9hQBHo4WdZiL5/0T82pESLm2QIblfe
   UM1Avy1iTGEZ+mTkV0VcP5qLyki/ob+x6wmxocBUEx0ZlkrbCbpiPAtoj
   Dz7KNM5FJFqaZkXYXRsFRfpntnjY8iY/dZ6ziWvuwyVVzQKjSKG74Y7ib
   mWSAe/mJmGFgmkFrGbVaxVULtTRVbK+xSv9FDYendQb+h2bei5bbJmZly
   +EGGfDiWpM8zntZiCMg9kw3Xccj9Kw0Hbh/KZ4yNV/YvBDUGOZydpQVjY
   UNrDT98tlj+RC8s+LK6ih4a3sG2dOVFjeBn7lPblFwDnT0fF8hEryGDI+
   A==;
X-CSE-ConnectionGUID: +exGYt3oRlKc40Lvs7jZ/A==
X-CSE-MsgGUID: 6deb+2N9SfKSFfIY5ulvyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5251256"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5251256"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:13:51 -0800
X-CSE-ConnectionGUID: jRHcQwsGRuCO1OLo2DZ9Iw==
X-CSE-MsgGUID: 2Dg5VX93Skyv73/cCxe7Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15821945"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:13:50 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: Jaroslav Kysela <perex@perex.cz>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>
Subject: [PATCH 2/2] ALSA: hda/hdmi: intelhdmi: Request resume when skipping ELD notification
Date: Fri,  4 Dec 2026 17:43:30 +0530
Message-ID: <20261204121330.785676-2-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204121330.785676-1-yogesh.gaur@intel.com>
References: <20261204121330.785676-1-yogesh.gaur@intel.com>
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

When intel_pin_eld_notify() skips a notification during system suspend
or hibernation, the jack state is not synced after resume unless silent
stream is enabled, because relaxed_resume is set. A monitor plugged in
while the system sleeps is then not reported.

Set acomp_requested_resume, as commit c0933934d5d9 ("ALSA: hda: Force
resume if acomp notified during system suspend") does for the generic
path.

Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 sound/hda/codecs/hdmi/intelhdmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/hdmi/intelhdmi.c b/sound/hda/codecs/hdmi/intelhdmi.c
index 46dcc3e50fb3..e3c69675902e 100644
--- a/sound/hda/codecs/hdmi/intelhdmi.c
+++ b/sound/hda/codecs/hdmi/intelhdmi.c
@@ -163,12 +163,14 @@ static void intel_pin_eld_notify(void *audio_ptr, int port, int pipe)
 	pin_nid = intel_port2pin(codec, port);
 	if (!pin_nid)
 		return;
-	/* skip notification during system suspend (but not in runtime PM);
-	 * the state will be updated at resume
+	/* skip notification during system suspend and hibernation (but not
+	 * in runtime PM); states would be updated at resume request
 	 */
 	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND ||
-	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE)
+	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE) {
+		codec->acomp_requested_resume = 1;
 		return;
+	}
 
 	snd_hdac_i915_set_bclk(&codec->bus->core);
 	snd_hda_hdmi_check_presence_and_report(codec, pin_nid, dev_id);
-- 
2.53.0

