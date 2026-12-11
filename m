Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.233.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003955;
	b=w5LR1EQRk2Ac3yXNt8MqhqS6qpyE/lh640a60Ikol4KKLbLdff0jXZ8Tz5ds4ceVrvmN
	 ggb3spVMd8cH2trziU0ZUMmrRIGIk/n3C8wnytCUA1bS0SIo0VLIpvOdPnLQTHw4prBUr
	 purHhHo+TUSPAJDRBMliYbhF1kPFof0+YtiHb4v3GIhjvaH8V9A/BifoEWvUzkSO16CA1
	 tYMFB8bf3sj+jvcRt+hR8QlAwZGhonfKEML4mUcRC/ekK2Z9/DI1DOfsmofMt50P2LxGb
	 z2FpvLIb1jM7+XV5MEtVRSlEhCkzu/w05WgcV14UzkpxCIYTgSREkwVrC6xpkHXKE4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003955;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:X-MB-ID:Feedback-ID:
	 X-NS-SCAN:X-MAILBABY-ORIGIN:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Received:
	 DKIM-Signature;
	bh=eDnyDrwS+wfoA5I+gYk2qIMRuQHh44ChM2GWCu2JeVI=;
	b=ESEtR+cz9tiOLtU4iwmeKwocFA2NGG6AIIDTyhU+Wn/6AUux4maLbYd94GncHWGmNLfR
	 oWKGIWuqAYllP5sRTT8rERUpJIj+7wexfGWbAPXGGgR2sl/E0Wi91XbKwSN9rpiTigmhk
	 POmOXgfubEiGynNI1pzQbwGr1mcPF69Ae1KUDNmNsbQcCgFXt5it7P98MPaphs6NMeoe+
	 4vMiuCCgugMvhb1kQt5Ko+wtY+BV0e1vVIJ5A1tDhZV/6MseVyZj2yxhGVlrV9yy1erEd
	 yCeoW+mC9NzC7aOoUWzlclQgtnw1we1h0kM43euSEIBtagNdZpO4AR86dpk+zAcuYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zoysoftware.com;
	spf=pass smtp.mailfrom=zoysoftware.com;
	dkim=pass header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b="UWS4ARs/";
	dkim=pass header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=D61MNq0E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.233.20
Received: from relay2-d.mailbaby.net (relay2-d.mailbaby.net [66.45.233.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEF8606A327
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 15:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=UWS4ARs/;
	dkim=pass (2048-bit key) header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=D61MNq0E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbaby.net;
 q=dns/txt; s=bambino; bh=eDnyDrwS+wfoA5I+gYk2qIMRuQHh44ChM2GWCu2JeVI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-transfer-encoding:feedback-id;
 b=UWS4ARs/Ne6MZ6O7/yJnoBZM0OlQZn5NmTKxzgfNjTati1R5Pz4407BcF9wAayqhvgX5oS0EH
 wFh5v6HwWemNpFMTwFs9iU+h5PNYwtHxTs7B8ZlM5sZ0jrihigaE6WrsYj9mClGymUes73Rzigw
 oLSxwts/yA12KmB6OLEYRtU=
Received: from mail.zoysoftware.com [162.216.112.20] (Authenticated sender: mb84774)
 by relay2-d.mailbaby.net (MailBabyMTA) with ESMTPSA id 1a265c82007000c5e1.001
 for <linux-sound@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:45:43 +0000
X-Zone-Loop: 08c6916137bbe3d271b60b1bfb4ff7743aa0a9272413
ARC-Authentication-Results: i=1;	rspamd-cluster22.mailbaby.net;	auth=pass
 smtp.auth=mb84774 smtp.mailfrom=ricardo.castro@zoysoftware.com
ARC-Seal: i=1; a=rsa-sha256; d=mailbaby.net; s=detka; cv=none;
 t=1797003944;
	b=gbzOVzHD6lyByXKDpGTcgeL5oWNUZ/yNCZMFt4Pp1byr0FJkHn041Ny+0xES5DlKNdtmYQ
	XV+1oWCkb2r8PP/ezklU4WqrXbaq2Qa1Ndg3XvzIixKIN1DaKrZ8VoKjEDS0Sm61nWvGad
	ZWn4x4tWHoel6mN0jAHXWcQ0eIOgr2B2BijWeRdzbuaJD5M8pAssDKawcrQp5i2xPud9+v
	a6DDY7aRHmEwlZMbGhQ5aAYwRKp5dNfsCv8mqihLj5tJha65664Tgit+Pv4WuhLRJRSbTf
	CNPXelGBaPFIr8ZO1KeRxURKwCRidEC1WX88XLhUgbR/zB/4+Ue6SbSKwPvW/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mailbaby.net;	s=detka; t=1797003944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=eDnyDrwS+wfoA5I+gYk2qIMRuQHh44ChM2GWCu2JeVI=;
	b=QOxh0oravtNvU/A5+XmbffDDpLmfVz9reLVYvntmoY+70HPsRrNJODh/NSOyxxPBtuvAh/
	noohGBWunfn9ThzCEhZUQEt6VXbOCKV7i1p39JgyrMR1LKBqo8sTbqsmBRctbmdkzZEn9F
	y2LKWZEe5FnQ+ko3ZDVWIkIbwQszo5ahB2gHSD0shsuFlPFeOpT742RADVdg1TvLXxmWzn
	gGkQ2ZxuN5x+x0P//S+6VD222fUm2IJKOdESBZ2P1nbV5wR0bWJLWdkMDpMMhUKv7QVsBG
	vWKmm4S8/FHaHxbrIfBJltwoH9RJ06bBsCHKWlX2XAbw/tObHbF8ui8Mj2N6Sg==
X-MB-ID: mb84774|zoysoftware.com
Feedback-ID: mb84774:zoysoftware.com:587c46465b425f5d42505e5a4b59:mbaby
X-NS-SCAN: PASS
X-MAILBABY-ORIGIN: PASS
Authentication-Results: mail.zoysoftware.com;
	auth=pass (plain)
From: Ricardo Castro <ricardo.castro@zoysoftware.com>
To: linux-sound@vger.kernel.org
Cc: Ricardo Castro <ricardo.castro@zoysoftware.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Date: Fri, 11 Dec 2026 11:45:33 -0400
Message-ID: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
X-Mailer: git-send-email 2.56.1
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
Received: from localhost (Unknown [127.0.0.1])
	by mail.zoysoftware.com (Haraka) with ESMTPSA id AE9D7A8A-AA57-4904-8A3A-2882CA71BECD.1
	envelope-from <ricardo.castro@zoysoftware.com>
	tls TLS_AES_256_GCM_SHA384 (authenticated bits=0);
	Fri, 11 Dec 2026 15:45:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zoysoftware.com;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From; q=dns/txt; s=s20260409331; t=1797003943;
 bh=eDnyDrwS+wfoA5I+gYk2qIMRuQHh44ChM2GWCu2JeVI=;
 b=D61MNq0EuzuPfP/4ptH4v03XnbNVJFFaBwluDNEF6R89FfiZ5fvHhFIUmpKiwC79XdxStmEqs
 lioZdE6azZSpBy1q+EeiPER9akkCwmsvagR3QLto8zD2/zMpg+qpV/X0Zmm4t24P2goJ9H1yYlx
 VSoy8JVF0MPDR2PXpBjHuJqbPcz9IqXYgPvDO+c861cnKpu7SozmHBZBEzzekjVg+DCuVKcdrv/
 TuX5aA7sLqgNSUVvwcEvmtHdMlW98/JODilzkXLjErtfTrX6DjwDmNz7VmW+jOfuXWjWKlwxxWC
 Z1JSL6LNbylgorqu3RpGHQOfKaKnPA/sFrLIOsh8ExwA==

The HP Victus 15-fb3xxx (board 8DD0) ships an ACP6x audio coprocessor
(PCI 1022:15e2, revision 0x63) whose DMIC is enabled by the firmware
(_WOV returns 1 under the ACP ACPI node). On this board the Pink
Sardine stack (snd_pci_ps + snd_soc_ps_mach) registers the DMIC PCM but
captures invalid, non-audio data, while the legacy Yellow Carp PDM path
captures valid audio. The WOV/PDM register block is identical between
ACP 6.2 and 6.3 (offsets 0x2C04-0x2C60).

Add a DMI override so the legacy YC PCI driver binds on this board, and
add the board to the Yellow Carp machine driver quirk table.

Tested on: HP Victus by HP Gaming Laptop 15-fb3xxx (8DD0),
Ryzen 7 7445HS, kernel 7.3.6.

Signed-off-by: Ricardo Castro <ricardo.castro@zoysoftware.com>
---
 sound/soc/amd/yc/acp6x-mach.c |  7 +++++++
 sound/soc/amd/yc/pci-acp6x.c  | 27 +++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 96b0bfe..f7821ef 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -675,6 +675,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb2xxx"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb3xxx"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index bacbfc5..e0b0a7e 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/platform_device.h>
 #include <linux/interrupt.h>
+#include <linux/dmi.h>
 #include <sound/pcm_params.h>
 #include <linux/pm_runtime.h>
 
@@ -141,6 +142,26 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+/*
+ * ACP rev 0x63 (Phoenix) machines are normally served by the Pink Sardine
+ * stack (snd_pci_ps + snd_soc_ps_mach). On HP Victus 15-fb3xxx that stack
+ * registers the DMIC PCM but captures invalid, non-audio data, while the
+ * legacy Yellow Carp PDM path captures valid audio. The machine firmware
+ * enables the DMIC (_WOV returns 1 under the ACP ACPI node). Take over the
+ * device only on the systems listed below; the WOV/PDM register block is
+ * identical between ACP 6.2 and 6.3 (acp6x_chip_offset_byte.h vs
+ * include/sound/acp63_chip_offset_byte.h, offsets 0x2C04 through 0x2C60).
+ */
+static const struct dmi_system_id acp63_pdm_override_table[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb3xxx"),
+		},
+	},
+	{}
+};
+
 static int snd_acp6x_probe(struct pci_dev *pci,
 			   const struct pci_device_id *pci_id)
 {
@@ -165,6 +186,12 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	case 0x6f:
 	case 0x62: /* RPL */
 		break;
+	case 0x63:
+		if (!dmi_first_match(acp63_pdm_override_table)) {
+			dev_dbg(&pci->dev, "acp6x rev 0x63 not overridden\n");
+			return -ENODEV;
+		}
+		break;
 	default:
 		dev_dbg(&pci->dev, "acp6x pci device not found\n");
 		return -ENODEV;
-- 
2.56.1

