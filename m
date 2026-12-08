Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762078;
	b=RbIIa64BLNWNmaFv9iolm7tUjUGzW5tmax3uw5EeHUwlJFNmZiNtpG3ezNgozBzXiLaj
	 R2Er1WER+WYiZH1nM7tDyLEtF+XjCxytynIE7NYTE+7OyEhoWHQsoyI8/YFRde0rNc8Rl
	 0RULcErUhof4YsjC6oYy29FIXXdfyetb1uGC7WXe4jNb2hgUe19bGas9IfFdrDTFqjNo2
	 4Ub/ldouBXt0iOkD0BcvL2mm1vdeqr228Csqmr3Rkx+FdTDMigjIOqGalL7rBCX9hImUa
	 Jsu5WBqR1GOiII1KIGPr3nSjLkInEFZOhNnI9VDCyCH/Y0/aZCa4yi0bBHbmruPYwNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9HePELAi9T+bf4HbU4d83MrCAhnvPjgMtL1r+JEmhzM=;
	b=zSkDTmzwkL8s7rQ9fgi1Lv73G+9t+sjY2QzlYbN8XnR/GYQV83ZZUTXBBTUFGDsfWcLp
	 9dvFVK3c7Y2Mrbu0EB++Nkhd7Mx9l21npM+XtVZVv2OkjNOWeAv+RJnmTyYgla3jmPGlG
	 yGMOzUnNS32gsV3xsCQrbJFLuP7hvpyJXKsrQTjcVOsYo6at/SaOlmnsVWNNLqZY/7XvO
	 fXVi+H7wpBPzUJL9rJHY/JUI5nudY/LBP7L5fn0MOWwUoC0PkZ+ZXGIXrY6VtCGoMSpu8
	 6BpJc+wL7HlWsLBBMc8ieO8BGK8NaREupLIrTzZeVsN5Im8+oMMF6jxhcLtYdScbKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IhFKXPVf;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA68606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 20:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA68606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IhFKXPVf
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so148419e0c.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 12:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796762077; x=1797366877; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9HePELAi9T+bf4HbU4d83MrCAhnvPjgMtL1r+JEmhzM=;
        b=IhFKXPVfpprHbjDLuO9QKpmmFQufkJ93APfFdGKrIGrxuWZOYuvKaR/fdsbA5Ib5fr
         w57opLEqbsHJlLqh8UrXhWaZSNrK9aNr3iwLF5SGAjrFVyUsdP10AV/v68FA6ZRFHbyB
         k/2av0nuopt7774JCXNtV8OpvQU6cSPdBaQHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762077; x=1797366877;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9HePELAi9T+bf4HbU4d83MrCAhnvPjgMtL1r+JEmhzM=;
        b=L3PAipN0eJzkvMlafu92QmxXyafn4KrHIegP6pZ4RZ29bTGYxkO2z72ylKtWn1cS6+
         W8QcRKNcYA/F7xF3q0zStiuRxvn6rJaS6wuqUSzgAsCtTtbaYscbi82tgIN0FQnR95W9
         cERCLSN0GeUkdfSJVUo4hHmg8DNndSMt5f9eO90cJoCxsx/zo3hQgoWw1aB91elHfWnf
         KpLgwHGa+ms5V1TW7L5ClCEGCqtYEE+tYRaPKcsRZgaxJirSxceDk5J64CuVDAQVpPl3
         +I8riwGT0WGWVCcQxYPwBIms719RaSSTePu8B7WooseJUYSm1O+qod3vZo7eqCz9xTqw
         PiYQ==
X-Gm-Message-State: AB4q+uEFmoyyqGrRGcaTduS2avk7madnrof4jluBvELSUn7vatCrC2u5
	0jFAaoJEyCNkmbs5dbAEGJRyJmgSqTSzcDZ0f3kKcKMKzCg8I4R5eS08xDGgdLbR8SNIBF1H3H/
	uGYkNKKQr
X-Gm-Gg: AZFdTZcy3tbzUj1REAq6ZtNWfn75tr+VWe3zATHZkCa4qMDDuFrIULX1myoVpKIGYgH
	fm4tBtFjjXDVuIWAd89mVr/UtftEiRPIuX5I1G03mVmJ+hOTt+GsTXY29Q/1QTibKLVLM6y9zLy
	pWmXMf9aBCFI6z7aDt4CtKCL+yRvfrQ8VOeqx3+IP8DWQ5aD8mwhISKyUsGq7MnPHQCPorZRzMk
	jWqRGOfsLqqNW9EzLEje3kGNg++DOZEAkDUPBn/WNvdam29kMZJFeVAczXQqSEVdBqE0veMPoRa
	cOZtJ2DLE8xHE7V1G3D0hFEJIE8Epa06VWSr6AgtB2LyHXoZrY+haPZJZuV1aVSdfoJSFZXfBb9
	xmRU3HJU7gelAowNcJhNXPIMBu51Zhm3j/pQLwtapyLy/MAkOM1BOFsqqGd/SoU5o/OiHWmVn20
	nFnlGNJrU4YtGtimyWfmeBgipVezm3AR1SSnYBVL1ruxGhTJGr+vbeR59mQGl1JquIzk8vYaN5R
	oGaRxG4AgOPCEwUyp/LrdxGr46N478jQNNrAbi1sxZsJeevt80gSWRDezGDV0Q6TJWGJhZFm9Z9
	WVb5BHWTDJpoqLfRt7Nptel3prVwz9cSpaBcwH1dCvu9dHAnZq2X/oDqRUukB2bX9BlcOnQd6Qq
	wI/2JKp7woT+ESFx3JM0=
X-Received: by 2002:a05:6122:1806:b0:5ee:13ad:6c8e with SMTP id 71dfb90a1353d-5f0532fbfc2mr199723e0c.17.1796762077286;
        Tue, 08 Dec 2026 12:34:37 -0800 (PST)
Received: from ripwilburliny3.c.googlers.com (237.250.145.34.bc.googleusercontent.com. [34.145.250.237])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm127395e0c.9.2026.12.08.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:34:36 -0800 (PST)
From: Steven 'Steve' Kendall <skend@chromium.org>
Date: Tue, 08 Dec 2026 20:34:14 +0000
Subject: [PATCH v2] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-gauteng-audio-class-set-v2-1-fb62213aa5f1@chromium.org>
X-B4-Tracking: v=1; b=H4sIAMVpGGsC/4WNQQ6CMBBFr0K6dgxTtYor72FY1HaAMUpNpyUaw
 t0FPIDLl7z//qiEIpOoczGqSAMLh34GvSmU62zfErCfWelSG0SsoLU5Ud+CzZ4DuIcVAaEE+mC
 ao6mcxd1ezetXpIbfa/la/1jy7U4uLbnF6FhSiJ/1esDF+/8yICDQCb1pvNGl9RfXxfDk/NyG2
 Kp6mqYvX6Zc49MAAAA=
X-Change-ID: 20261119-gauteng-audio-class-set-256f769ca134
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org, 
 Steven 'Steve' Kendall <skend@chromium.org>
X-Mailer: b4 0.15.2

Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
(HD Audio, no DSP) on the Intel Apollo Lake audio controller
([8086:5a98]) even though the board uses an I2S ES8336 codec with no
analog HDA codec and the firmware otherwise sets up the DSP.
Consequently both snd_intel_dsp_driver_probe() and SOF's
hda_dsp_probe_early() reject the device for DSP use and fall back to
the legacy HDA driver.

Add a shared snd_intel_dsp_check_pci_class() helper in
intel-dsp-config that treats PCI class 0x040300 as 0x040100 on
Gauteng W3S Apollo Lake systems without modifying pci->class, and use
it from both snd_intel_dsp_driver_probe() and hda_dsp_probe_early()
so SOF can claim the device. This fixes internal speaker and
headphone audio output but not jack detection.

This patch and its initial changelog were generated by Google
Gemini during an interactive debugging session given
dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
laptops to diagnose why SOF failed to bind. This change was tested
on physical MODEL-W3S hardware.

---
Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
---
Changes in v2:
- Move the DMI quirk out of drivers/pci/quirks.c into
  sound/hda/core/intel-dsp-config.c. 
- Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set-v1-1-e81d6fd620ad@chromium.org
---
 include/sound/intel-dsp-config.h  |  9 ++++++
 sound/hda/core/intel-dsp-config.c | 68 +++++++++++++++++++++++++++++++++------
 sound/soc/sof/intel/hda.c         | 15 ++++-----
 3 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/include/sound/intel-dsp-config.h b/include/sound/intel-dsp-config.h
index 34c975910574..ec584227fd98 100644
--- a/include/sound/intel-dsp-config.h
+++ b/include/sound/intel-dsp-config.h
@@ -8,6 +8,8 @@
 #ifndef __INTEL_DSP_CONFIG_H__
 #define __INTEL_DSP_CONFIG_H__
 
+#include <linux/pci_ids.h>
+
 struct pci_dev;
 
 enum {
@@ -21,11 +23,18 @@ enum {
 
 #if IS_ENABLED(CONFIG_SND_INTEL_DSP_CONFIG)
 
+int snd_intel_dsp_check_pci_class(struct pci_dev *pci);
 int snd_intel_dsp_driver_probe(struct pci_dev *pci);
 int snd_intel_acpi_dsp_driver_probe(struct device *dev, const u8 acpi_hid[ACPI_ID_LEN]);
 
 #else
 
+static inline int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
+{
+	/* Assume DSP is present when CONFIG_SND_INTEL_DSP_CONFIG is disabled */
+	return PCI_CLASS_MULTIMEDIA_AUDIO << 8;
+}
+
 static inline int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 {
 	return SND_INTEL_DSP_DRIVER_ANY;
diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp-config.c
index f0a44fd111f3..d11fa89c5553 100644
--- a/sound/hda/core/intel-dsp-config.c
+++ b/sound/hda/core/intel-dsp-config.c
@@ -678,9 +678,63 @@ static int snd_intel_dsp_check_soundwire(struct pci_dev *pci)
 }
 #endif
 
+/*
+ * Gauteng Education Dept MODEL-W3S laptops report PCI class 0x040300
+ * (HD Audio, no DSP) on the Apollo Lake audio controller ([8086:5a98])
+ * even though the Audio DSP (BAR 4), NHLT ACPI table, and I2S ESSX8336
+ * codec are enabled and no analog HDA codec is present.
+ */
+static const struct dmi_system_id dsp_pci_class_quirk_table[] = {
+	{
+		.ident = "Gauteng Education Dept W3S",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
+		}
+	},
+	{}
+};
+
+/**
+ * snd_intel_dsp_check_pci_class - Check PCI class for Intel Audio DSP presence
+ * @pci: PCI device
+ *
+ * Return: effective PCI class (0x040100 or 0x040380) if DSP is present,
+ * -ENODEV if PCI class indicates legacy HDA only (0x040300), or
+ * -EINVAL for an unrecognized PCI class.
+ */
+int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
+{
+	u32 class = pci->class;
+
+	if (pci->vendor == PCI_VENDOR_ID_INTEL &&
+	    pci->device == PCI_DEVICE_ID_INTEL_HDA_APL &&
+	    class == 0x040300 &&
+	    dmi_check_system(dsp_pci_class_quirk_table)) {
+		dev_info_once(&pci->dev, FW_BUG "Overriding PCI class 0x040300 -> 0x040100\n");
+		class = 0x040100;
+	}
+
+	/*
+	 * detect DSP by checking class/subclass/prog-id information
+	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
+	 * class=04 subclass 01 prog-if 00: DSP is present
+	 *  (and may be required e.g. for DMIC or SSP support)
+	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
+	 */
+	if (class == 0x040300)
+		return -ENODEV;
+	if (class != 0x040100 && class != 0x040380)
+		return -EINVAL;
+
+	return class;
+}
+EXPORT_SYMBOL_GPL(snd_intel_dsp_check_pci_class);
+
 int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 {
 	const struct config_entry *cfg;
+	int ret;
 
 	/* Intel vendor only */
 	if (pci->vendor != PCI_VENDOR_ID_INTEL)
@@ -703,21 +757,15 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 	if (dsp_driver > 0 && dsp_driver <= SND_INTEL_DSP_DRIVER_LAST)
 		return dsp_driver;
 
-	/*
-	 * detect DSP by checking class/subclass/prog-id information
-	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
-	 * class=04 subclass 01 prog-if 00: DSP is present
-	 *  (and may be required e.g. for DMIC or SSP support)
-	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
-	 */
-	if (pci->class == 0x040300)
+	ret = snd_intel_dsp_check_pci_class(pci);
+	if (ret == -ENODEV)
 		return SND_INTEL_DSP_DRIVER_LEGACY;
-	if (pci->class != 0x040100 && pci->class != 0x040380) {
+	if (ret < 0) {
 		dev_err(&pci->dev, "Unknown PCI class/subclass/prog-if information (0x%06x) found, selecting HDAudio legacy driver\n", pci->class);
 		return SND_INTEL_DSP_DRIVER_LEGACY;
 	}
 
-	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
+	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", ret);
 
 	/* find the configuration for the specific device */
 	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
index 9fc95806697e..42309d632f89 100644
--- a/sound/soc/sof/intel/hda.c
+++ b/sound/soc/sof/intel/hda.c
@@ -760,22 +760,21 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
 
 	if (!sdev->dspless_mode_selected) {
 		/*
-		 * detect DSP by checking class/subclass/prog-id information
-		 * class=04 subclass 03 prog-if 00: no DSP, legacy driver is required
-		 * class=04 subclass 01 prog-if 00: DSP is present
-		 *   (and may be required e.g. for DMIC or SSP support)
-		 * class=04 subclass 03 prog-if 80: either of DSP or legacy mode works
+		 * Detect DSP by checking PCI class/subclass/prog-if
+		 * (see snd_intel_dsp_check_pci_class() for details).
 		 */
-		if (pci->class == 0x040300) {
+		ret = snd_intel_dsp_check_pci_class(pci);
+		if (ret == -ENODEV) {
 			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting probe\n");
 			return -ENODEV;
-		} else if (pci->class != 0x040100 && pci->class != 0x040380) {
+		}
+		if (ret < 0) {
 			dev_err(sdev->dev, "unknown PCI class/subclass/prog-if 0x%06x found, aborting probe\n",
 				pci->class);
 			return -ENODEV;
 		}
 		dev_info_once(sdev->dev, "DSP detected with PCI class/subclass/prog-if 0x%06x\n",
-			      pci->class);
+			      ret);
 	}
 
 	chip = get_chip_info(sdev->pdata);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261119-gauteng-audio-class-set-256f769ca134

Best regards,
--  
Steven 'Steve' Kendall <skend@chromium.org>

