Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654157;
	b=rxTikdm+JtTLctFcYmmJfA0AyzlJygKrgV4FwfPBNmEfDamvlsKPVsnnAEOmYyLfgSPq
	 YxhaoFKOYf0HGcA5vFwj0ozeJo4nEpUNt71quqStm8Tk2jBrTQU49QFotoD7Y/scujL2e
	 svRmcogZz0Atow1BS1GgygEG6bO3xzKNIE4LqHMah7X4r96gpjKE9uvbiFcdH9KB1X3St
	 jP84yBo1J4oPu7/rqCqV4tm7Qi5uVfcwfq3+q0WmwP4y30SIweo3zoNO1eLKXo/l/5UFj
	 FWLfXcKoRb0W4gK47VHdjgyiFgaa4nAB59eWNa6VxLy8180Z1JnIQaCtVGdDlj6V/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7LESbsVhapBaqMSIBX43FIFjVpoTwk/605HeKakLro=;
	b=FfLJRCHFtOzmlIrYbwcONolxzetrXhkx5BllCvNbwPqtBtYY60jhobGUf3CyNapcNwRt
	 mnlsFGRkIDkyQlt5I9G2QaSD9C9uvPer2RVneYylmKnO5qhPNTIfOcOLqSHVDgiB0O+Ss
	 W/3JTBz0A08rMr+ONsnIZGbVPu8p9ybM/4FGXTReGzt42BnaeophseoQlJzRTai/VL61s
	 4WzojDg16WKDwCtG+kcAgx9In9exCFvv51N35xGy3dPLCMg6KRmIGxU46dXW1Ycy3GJeE
	 dyzPGb8xosxgvJCOq1vhc2Nj5gcrP9Yhe2XJOYQ5II44rSR1l9o8mhyRuBWlMhTuylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u34gB6q4;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF02606A322
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF02606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u34gB6q4
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2139787b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 06:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654156; x=1797258956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7LESbsVhapBaqMSIBX43FIFjVpoTwk/605HeKakLro=;
        b=u34gB6q47OkiXcpBWYnUm+PpsPlenIfEKbO0vgXnPxXAi1v+9sp7M1wJ0ySGDmy32b
         LBbAwPaz7W7ilXWUXxIfRLPneZXFyG1mcPI10ZxVLgaM9ntlLMAuVW03IXhtTT3jDdvq
         Tn7VBF3MlXnWKBnOoWVU5qazmHD2ES+jvMNQ25HWNdldl6154PhD8NTY/kpjCE0CgfE5
         fwq7BXXVwfNv1yW3S2EzoWL/2o1AWTlN3OJYVPt7F6b80P5MzaA20ULxoVwYKSw79c0r
         yOA8LQSdHaaNqh6u/5W1KbwmlIzO17XRNEtnO2i5/lxaq7NqRBpE8OPk/z3IYYyhtGQd
         cV1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654156; x=1797258956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7LESbsVhapBaqMSIBX43FIFjVpoTwk/605HeKakLro=;
        b=Eq86QQwOxIBnd4QUSoGO0l+S2oJEtycWsPbT3tcRifztvumdDUIejiL1d296YtSBX7
         lTTdjG3+ZWhnYm4X/FK3naXalAwFmngPoPar2gxsLR3dUnUQXM7qEOD87tLp401v3pxp
         gDnM2s/INTqJ7X4Vt8vyLFQar3MlSHQN3qrjCOJnKodIFr05vxlLH0SYWzUvmdi6xAQN
         pdd21vccVbk9rJ5gzrRESPZpJenwwPeYCQFrvHinw4R/vai5cGKqinJfbbx4jO8PVayM
         Y22OyeNTuwPSGviSp28R+vXGsz2ERgvAehf2esKa94i2IpSODjSozGUw01JCT4jBxTuz
         4u2g==
X-Gm-Message-State: APuU4Z9SYEI78xapZDAEwhDJbm5LBiz8/YW0RFEt9R1u005nSZwCeD/Q
	Meg/PZP8ggXU8w8CxKbHeBvqiRSyeCWBr4GbxiU83kQeI6JIYtdohxk3
X-Gm-Gg: AZFdTZf4v7u5EdNESg1X0gpRIvRJLbAC3BVEolidwe8E1zbwh1U8yBdh0VPeP78qSSk
	2JaDArN2MbMEhz7fFRAhsHxk6wu2XuOb1ZQkJ5qpwtEwsC97+xQ5HwL/4qohejeySD4bXlsrfj6
	vwcDrirRrVEIWj/GK0LawHgLkEmw+5xlRPiX7hzZ83xb3/HwmCmJyY6xdGQCEYC/UuvPN24zti+
	wgHPk24HMBUYjbtksPPbL321pfvfKpXipuYJQCI5oGsytEB2lDRF2NudV/HalQyBq1S7nLRwDCm
	kaC/ll2Qz9sF7ZGIgAejIGYknNgTJtIzGsWyp1P0D6PQEhW9go4XCmWew+kIn3ErFT6xO3hr2OQ
	LmBMOpsm/HkQJgjzhRLaVl7SYxFZuJ5u7mwF2CxeeCiYxlsa1ikorLhjVxBMV0V6EHh6C0oZRKq
	qnKasFaNDRF0OiFXlmeGhoXH+NLFMaAGNaXKECjPnyjSkjxOgjIqGU0yac98u8avkgBXHEvPr6h
	Em8p+Bew1WtQKukpclVRMba6yLdbFubIChWHbN8KY/ST65hqwdfeK+gpcu6wyee8FA1dvZwW88/
	//QnhoVRy00M4aGN+ELVFnxNSNMBJvJlNo6anbIydrgPvjIuwql1XqRX038aZUwboWqYdjjSlli
	QCfJDw1o=
X-Received: by 2002:a05:6a00:f0b:b0:8b1:e8dc:c88e with SMTP id d2e1a72fcca58-8de2a69a7e5mr10183102b3a.4.1796654155677;
        Mon, 07 Dec 2026 06:35:55 -0800 (PST)
Received: from moneychan ([182.234.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm6049242b3a.10.2026.12.07.06.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:35:55 -0800 (PST)
From: Hsinyi Chien <suzu1dev@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Hsinyi Chien <suzu1dev@gmail.com>
Subject: [PATCH v3 2/2] ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C
Date: Mon,  7 Dec 2026 22:35:39 +0800
Message-ID: <20261207143539.19750-3-suzu1dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207143539.19750-1-suzu1dev@gmail.com>
References: <20261207143539.19750-1-suzu1dev@gmail.com>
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

On the ASUS ROG Zephyrus G16 GU605CX (ALC285, SSID 1043:1034),
powered speakers on the 3.5 mm jack pop loudly when the codec
runtime-suspends after playback stops. The same pop occurs at
shutdown.

The pop comes from the pin control write in alc225_shutup():

  - With the "shutup = no" hint, the codec still enters D3 and the
    controller still runtime-suspends, and there is no pop.
  - With power_save_controller=N and the default shutup, the pop
    remains.
  - Replaying the alc225_shutup() verbs through hwdep with the codec
    kept in D0 pops, unless SET_PIN_WIDGET_CONTROL 0 on the
    headphone pin 0x21 is left out.

Set no_shutup_pins for this SSID with a new fixup that chains to the
existing one. The existing fixup is shared with the GU605M, H7606W
and GA605W entries. Those models were not tested, so it stays
unchanged.

With both patches in a 7.3.4 build of snd-hda-codec-alc269, the
speakers no longer pop on runtime suspend (0 of 2 runs, against 2 of
2 without the patches), and the hda trace shows no pin control write
at suspend. Headphones on the same jack did not pop either (0 of 2
runs, patched module only). One shutdown with the patched module did
not pop.

The GU605CW has the same SSID and was not tested.

An LLM coding assistant (Anthropic Claude) wrote the test scripts
that narrowed this down, read the hda traces, and drafted this patch
and changelog. All listening tests were done by me on the hardware.

Link: https://github.com/omacom/omarchy/pull/10498
Signed-off-by: Hsinyi Chien <suzu1dev@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index eb8209fb0..41310eae4 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4537,6 +4537,7 @@ enum {
 	ALC285_FIXUP_ASUS_GA403U_I2C_SPEAKER2_TO_DAC1,
 	ALC285_FIXUP_ASUS_GU605_SPI_2_HEADSET_MIC,
 	ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1,
+	ALC285_FIXUP_ASUS_GU605C_NO_SHUTUP,
 	ALC287_FIXUP_LENOVO_THKPAD_WH_ALC1318,
 	ALC256_FIXUP_CHROME_BOOK,
 	ALC245_FIXUP_CLEVO_NOISY_MIC,
@@ -7265,6 +7266,12 @@ static const struct hda_fixup alc269_fixups[] = {
 			{ }
 		},
 	},
+	[ALC285_FIXUP_ASUS_GU605C_NO_SHUTUP] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc_fixup_no_shutup,
+		.chained = true,
+		.chain_id = ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1,
+	},
 	[ALC285_FIXUP_ASUS_GA403U_I2C_SPEAKER2_TO_DAC1] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc285_fixup_speaker2_to_dac1,
@@ -8180,7 +8187,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
 	SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
-	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),
+	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605C_NO_SHUTUP),
 	SND_PCI_QUIRK(0x103c, 0x900c, "HP ZBook Ultra G1a 14", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x1043, 0x103e, "ASUS X540SA", ALC256_FIXUP_ASUS_MIC),
 	SND_PCI_QUIRK(0x1043, 0x103f, "ASUS TX300", ALC282_FIXUP_ASUS_TX300),
-- 
2.56.1

