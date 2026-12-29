Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552046;
	b=axHvFxTp76/Xqcq8pIsj6k8woPVqwPoiXJmFfCPFTvXXTwj266p+CJXK68D3pSVnN/v1
	 T0suvHyyYfLq+o4fpIWJv16hOVobRnU38fuayZ+B17bWO6Xvz1XEYHymChz+y/ZWuLizl
	 ck5ZDQNMqnySjH30XKOQ1aeNVHYY9riivt20Jv4S2GRtla+j1GAo0qtbfI1tWnejVD2cg
	 nC2wjZ4mUcMf6tfUrr4ZZQXUdYXCIDMPXwq5Yijn0So8udzauohNKNjpyVWmI26zYFDso
	 XBs7qkuWWYB5pb1ytBdFDbK7k8yd2RSdFzN+euMAMvUfzwmau1jXHaXhTHazMAP7r/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TpC/CvjYi2pRK9j8PWM06Hp/0MXBw8NcuFlgaPdBtQI=;
	b=VWTdvizMxUE1Ln1D2R4q2wNINkduZiXOLX351dIZwE2tsEP4wW/AvL0QlvfygEx/J2B4
	 QhT3vDyOAMWFwStL8ZzcpFQxr57L8VZMiIT4cGCA8IVpIZ/voP9KL2Um81ZZ8B37NEd5M
	 /1WuHNyV9aAK+mz+R/COEu55cLXv35c1Q2l8KwAHobVY/BzaxRtD2ghUBl3ha9R6FYJW9
	 Xcgz6V6zQP5AmhI2P/Y49KzO8Q4STzlEOFKmQlJnGchoPbJ96hqYfXbYHX9DDmALk9kJ3
	 J20q8ABZXu1puNyy8RMiY0AhjvfptM53xnx3jSeZiATwSdmd8r/h2SbFsnwPptVHN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=goIQI427;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51933606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51933606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=goIQI427
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798552046; x=1830088046;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=TpC/CvjYi2pRK9j8PWM06Hp/0MXBw8NcuFlgaPdBtQI=;
  b=goIQI427XhpibJZO9I5VMTprzQ8So+saxb9/BpEfy/2UzrDRO1E9K7kC
   1ZtUYw0M2pWtkIwu6IvGeOszMNEG1NdK+s6ZtrFFMDbju3a+Pq94MrL6h
   dV9F94jfvS1wVyCFz04Gb9VhMDucy8Ogr8tdFua6sObjTxj9n+TLr+7UK
   ZUcRBXAWv72S+zJXwg+F1MsRZ5EzJK5Omk/0oagDLQt9moFM1sAr8uuK4
   ChERQQUILeCl0noDeqxp8thrGEqexNxkIONFfx40lyiAH487E1BVW8fJk
   CXyespQDlLcQu83Nnpf/00on6hq/vEgGbF9GZ4p2Pvk+W8J6OxYrdtQlh
   g==;
X-CSE-ConnectionGUID: wtcpGakRQKq+41EeD32VFA==
X-CSE-MsgGUID: fESfRIHUQ/WvBn09XHjQKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7472344"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7472344"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:42:31 -0800
X-CSE-ConnectionGUID: UN95/e+6Rmyrcj23nkW7Zw==
X-CSE-MsgGUID: 2MgYE+BAQAauvqvpp+pqhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20616630"
Received: from display-adls.igk.intel.com ([10.211.131.198])
  by orviesa007.jf.intel.com with ESMTP; 29 Dec 2026 05:42:29 -0800
From: Jani Saarinen <jani.saarinen@intel.com>
To: linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	intel-gfx@lists.freedesktop.org
Subject: [PATCH] ALSA: hda: intel: Release HSW/BDW display power when delayed probe fails
Date: Tue, 29 Dec 2026 13:42:28 +0000
Message-ID: <20261229134228.1155669-1-jani.saarinen@intel.com>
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

Commit fbaccb1b19c7 ("ALSA: hda: intel: Don't free card in the probe
work") made azx_probe_work() only disconnect the card when the delayed
probe fails, leaving the free to azx_remove(). Commit 49cc1269bfaf
("ALSA: hda: intel: Release i915 power also when delayed probe fails")
then restored releasing the display power on that path, but only when
!hda->need_i915_power.

On HSW/BDW the HDMI/DP controller lives in the display power well, so
need_i915_power is set and the reference taken at the start of
azx_probe_continue() is normally dropped only at runtime suspend. After
a failed probe init_failed is set, azx_is_pm_ready() returns false and
pm_runtime_put_autosuspend() is never reached, so the controller never
runtime suspends and the reference is held until the PCI device is
unbound. i915 can then not runtime suspend, which makes
igt@i915_pm_rpm@module-reload skip on HSW in CI:

  ref_tracker: intel_runtime_pm has 1/1 users at
     intel_audio_component_get_power+0x2f/0x1b0 [i915]
     snd_hdac_display_power+0x8a/0x1b0 [snd_hda_core]
     azx_probe_continue.constprop.0+0x1bc/0xc80 [snd_hda_intel]
     azx_probe_work+0x19/0x60 [snd_hda_intel]
  igt_pm-WARNING: timeout: pm_status expected:suspended, got:active

On HSW/BDW, when the probe fails, stop the controller while it is still
powered, free its IRQ so that a shared interrupt can not access the
unpowered controller, and then release the display power. azx_free()
later skips the already done steps since bus->chip_init is cleared and
bus->irq is -1, and snd_hdac_display_power() is idempotent.

The change is limited to HDA_CONTROLLER_IS_HSW() controllers, so the
other need_i915_power controllers (DG1, DG2, BMG) and all non-GPU
controllers behave as before.

Fixes: fbaccb1b19c7 ("ALSA: hda: intel: Don't free card in the probe work")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18072
Signed-off-by: Jani Saarinen <jani.saarinen@intel.com>
---

Notes:
    Tested with i915 trybot (series 182877):
    https://patchwork.freedesktop.org/series/182877/
    https://intel-gfx-ci.01.org/tree/drm-tip/Trybot_182877v1/index.html?hosts=hsw
    igt@i915_pm_rpm@module-reload on fi-hsw-4770 goes from SKIP to PASS and the
    azx_probe_work display power wakeref is no longer leaked; BAT is clean.

 sound/hda/controllers/intel.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index d08f80369f5f..6ff6bc5b06e7 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2362,6 +2362,34 @@ static const unsigned int azx_max_codecs[AZX_NUM_DRIVERS] = {
 	[AZX_DRIVER_TERA] = 1,
 };
 
+/*
+ * The HSW/BDW HDMI/DP controller lives in the display power well and keeps
+ * the display power reference while it is running, dropping it only at
+ * runtime suspend. When the delayed probe fails, the card is only
+ * disconnected and the controller never runtime suspends, so the reference
+ * would be held until the PCI device is unbound, blocking runtime PM of the
+ * GPU. Stop the hardware while it is still powered and release the power.
+ */
+static void azx_hsw_release_power_on_probe_error(struct azx *chip)
+{
+	struct hdac_bus *bus = azx_bus(chip);
+
+	if (bus->chip_init) {
+		azx_clear_irq_pending(chip);
+		azx_stop_all_streams(chip);
+		azx_stop_chip(chip);
+	}
+
+	/* Don't let a shared IRQ touch the unpowered controller */
+	if (bus->irq >= 0) {
+		free_irq(bus->irq, chip);
+		bus->irq = -1;
+		chip->card->sync_irq = -1;
+	}
+
+	display_power(chip, false);
+}
+
 static int azx_probe_continue(struct azx *chip)
 {
 	struct hda_intel *hda = container_of(chip, struct hda_intel, chip);
@@ -2458,6 +2486,8 @@ static int azx_probe_continue(struct azx *chip)
 	if (err < 0) {
 		if (hda->vga_switcheroo_registered)
 			dev_warn(&pci->dev, "GPU sound probed, but not operational: please add a quirk to driver_denylist\n");
+		if (hda->need_i915_power && HDA_CONTROLLER_IS_HSW(pci))
+			azx_hsw_release_power_on_probe_error(chip);
 		return err;
 	}
 
-- 
2.43.0

