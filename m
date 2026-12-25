Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234665;
	b=mBNYJMdmHxaYB4QhxIE2ofHaIecjk68XIWqL4egpCxi/MV7swTIMd+BEjRWSYTWeiukw
	 iH2sLLxWWXnos8mS/KC6hstwh8YmNraZbzfTANXqmxrJeVCOVgwf1xKLUiK3JubgHEMnj
	 HMJFs95KBuJocwrJhP2cT7aVwTMHdE5kEnDKPGmgj9oT/73mTPmc4s288bt0OA3/IDVTj
	 1jakqskrOD02Sxg8tXemCEvgwrt1PYBo52T/KXu1SoZbS3uCIE67x0wpFs4QWBIHFxkph
	 +nBjtA4MFG3Qkonnnce9knEuu1VChnpZ67AkYynsMAj9r8uLcjG25EIb3Rs55hVmsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqEBwCt6oAJQXvyN6kl8b7kBOzo+uuWLfhCm5J8j+Ms=;
	b=zThPnbMYujL5Z/vboz2ExNWOQo+17ea3IYGajqSm0vkqO+n5qECRrVuXmgfc28Q/mWGf
	 eK6MWiGKf5que+nmi8PEPqVqFFeDDz+IBb1h48dXRRGtWfAN7NsW7fEjTUEFL9LwFbBfk
	 YumMkUllgdSkc+tIlgQCoJtXbTxmYiEyH/proSgo4CfxyKMO6Wm6LTmihhkcgfm6sAELk
	 srIesFK+FmgoFNpicQ66UDLzIOQRRzfaRGgG/+B9SnOePcaXhGiZ55S1uz05nCCSN9Yrp
	 lmFrYWD56sPKEPU/UYN5DxvYQltlAOA1/OyWw0NnUbcS0G0OYPj/s2uDaucKK4J/l7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastien-wald.fr;
	spf=pass smtp.mailfrom=sebastien-wald.fr;
	dkim=pass header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cNljq46j;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30212606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30212606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cNljq46j
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1833521f8f.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastien-wald-fr.20260707.gappssmtp.com; s=20260707; t=1798234663; x=1798839463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqEBwCt6oAJQXvyN6kl8b7kBOzo+uuWLfhCm5J8j+Ms=;
        b=cNljq46jMOLYUEq+/GJObh1BKXDHTvYp0UQXhc2RTE7tuU3ikrPefQL/XuevDAGSKV
         MbZSt8Yf+qdiDBWcYCOpDwuwtvGSuQw14SaLfQgHDoUYMF2iPJmI98QnEH+jphpRFCjp
         XYHBUYC5qTapcdd/CoGnWmE/HzngqzfpK+DV4A3f49nnRj+AN33iE1zso49f30kuaJZ6
         PyregqGWJy6S+++uHuJz7BXi8Q20O1YXPIZDgJ/0FUoNgV4ywzkN+K0o2oF19Mew7Ige
         n/wGKdM4kiLIKQ9Mq5Q+VWKfTQ5yr/yePHVHAM3JYpqRnhYSH6pwU7GdRBlJVGQMLqRF
         GRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234663; x=1798839463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqEBwCt6oAJQXvyN6kl8b7kBOzo+uuWLfhCm5J8j+Ms=;
        b=URUbBvN9Kt6UPe/LLgoULFaHljHTGEydLYth/292wTdy+nRIOdece8gyHXArIT4pN1
         dsHgJdIWvb7hqJOLZXPdsrpFn5TJPcdnY8COssIgorVw8K5sTuHMzxcdVNhb0OQaVDDg
         U5NzbfctGmx2I2oM72VADn6uoCg9oD7icTdSMDgQLKAc+YCsw/noi1oAebOA0N22UQx0
         ulLJtoysEIkvVUdHAvtcopf5l/Odz4h6PJvxRAdnKrrRWrOU8dlOBNVggAV7Fo+HJxMY
         a1pjx1PuyBMRNCiXKtTnSF1W9a+8+2cZLbuwqtGGPAizXXrzs4uW8dj5Sl4BQ3SB1Keb
         TNRQ==
X-Forwarded-Encrypted: i=1; AL+hErEdcqWNsbK87hNkg3XW3yeCUY2HpfWPEN0p7AqpQEMWur0G1RIcUcfMPVx6bGpakDMQjxSSYZclVvVt/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlzfcX/8YWO5IukpzQG4X3XTUESl+MNQjgva7dOK99z/G4BXtu
	rQjPfvTqPtQ3TxQe5dJ3xcrXeWCMihIRjgKAAFnFQSF5po0eINhcRa0K4/IFrvtRb7XE/WClwLf
	E8h8MnRI/
X-Gm-Gg: AZFdTZeRvmjt12AHZLuv+nUqTgI6ra1cdqJggR2zVd5eXwHIr3e7IuRRl9M17rScxsF
	mnakp2h5H8Yhap3UWuLqI9wtMb7Ale60AvjaYgiulN40xbqB6lyTsHfYq0lRWbLZRpIyCPfpthC
	aikWLOG9IP3xURrQ5sX+oMB9PIaDmIkNL/u+Ta7ZPXg0dzCVaMU2GSalHRdaNmpzie9qp4Kgd0a
	50kvv8niF03Q9SqynCvqwRuqljRRwImDa+6GH9p60lE1x/dqy+ya4Qc3ntMy0F7h8BkAjTwlvos
	SPSPHIirOgnJUj6vZ2cvBqyhJolSoyyD9Gl9gMFWQIGtEo4anRj/HHPyAMXlcBNKP7nsYEdU/DV
	5ALO18uVntcasXRPtHcVH+RdLortyy0h+0NhHaMLmGmhriQmWZS41QoZP8IUenMysVo1qg1oCBJ
	CBuXbO82DwDrYXC2HgGnI8OEw5ObyN7Ry/9XQBfM4WO+vz9Lw4HD6Ibk2m6KKePtQcLMYMB2G0G
	qpFOamKtSF6K6TrbRGqt4Jl//xmRgLpl+cKQiUjvei006gYa4FGs4CJ7qqWXtFh+MKErbCIqlA3
	oc3jO3WdkmQzZ3iMgrqbsviZ8/eXkadsplf2n6XUDxGsDAAhwMpxbCBL8t94T2Zk5WN9GjmmCOK
	NoSgcfCe7Ep8o0N5K15smgB0KykEYX1iXhHB7fU2hZb+YMzvoEDnXaLlnYgdQY8EhOVXrd9c6K3
	YZvk53VzmhUiQa+CGcNckL93pSfI4Cfsq9I5CFpsGKMNZd1XEXm3JrVw==
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr212896055e9.16.1798234662991;
        Fri, 25 Dec 2026 13:37:42 -0800 (PST)
Received: from omarchy ([2a01:cb11:1001:3700:1572:30b0:43a0:fdc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm41617871f8f.21.2026.12.25.13.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:37:42 -0800 (PST)
From: Sebastien WALD <contact@sebastien-wald.fr>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/realtek: Add ALC1316 amp quirk for MSI GS76 Stealth 11UH
Date: Fri, 25 Dec 2026 22:37:31 +0100
Message-ID: <20261225213731.91773-1-contact@sebastien-wald.fr>
X-Mailer: git-send-email 2.98.0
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

The MSI GS76 Stealth 11UH (PCI SSID 1462:12f8) drives its speakers through
the same ALC1316 smart amplifier as the GE66 and GE76 Raider. Nothing
configures it, so its silence detection mutes the speaker path and the
start of every sound that follows a pause is lost.

The initialization sequence shipped for 1462:12f8 in the MSI/Realtek
Windows driver is identical to the one already used by
ALC298_FIXUP_MSI_GE66_ALC1316_AMP, so reuse it.

Static analysis of that driver shows that it follows this sequence with
one of two output levels, depending on stored speaker resistance data.
Which one it uses on a given GS76 has not been established. The
initialization sequence alone is louder than both: by 5.4 dB and 2.5 dB,
measured with the internal microphone. No speaker resistance data is
available here, so apply the lower level to be on the safe side. Do it in
a separate fixup chained to the existing one, to leave the GE66 and GE76
unchanged.

Measured on the affected machine with the internal microphone, playing
ten 150 ms bursts of a 1 kHz tone one second apart: none is audible
before the initialization sequence is written, all ten are audible
afterwards.

Tested on a 7.3.9 kernel with the existing fixup backported and the same
register writes appended to its sequence: after a reboot all ten bursts
are audible, and writing the lower level again by hand does not change
the measured output (0.0 dB).

The driver was analysed, and this patch and its changelog drafted, with
the help of an AI assistant (Claude Opus 5.6).

Link: https://github.com/thesofproject/sof/issues/10475
Link: https://github.com/pop-os/pop/issues/4157
Signed-off-by: Sebastien WALD <contact@sebastien-wald.fr>
---


    Changes in v2:
    - Apply the lower output level of the Windows driver, in a separate fixup
      limited to the GS76. v1 left the speakers 5.4 dB louder.
    - v1: https://lore.kernel.org/linux-sound/20261225095945.36544-1-contact@sebastien-wald.fr/

 sound/hda/codecs/realtek/alc269.c | 48 ++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 10 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343..141e0cb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1896,6 +1896,21 @@ struct alc298_samsung_amp_desc {
  * carries the 16-bit register, 0x24 and 0x25 the value's high and low halves,
  * and 0x26 commits. Bit 4 of the commit word is a self-clearing go bit.
  */
+static void alc298_alc1316_write_seq(struct hda_codec *codec,
+				     const unsigned short (*seq)[2], int count)
+{
+	int i;
+
+	alc_write_coef_idx(codec, 0x22, 0x0010);
+
+	for (i = 0; i < count; i++) {
+		alc_write_coef_idx(codec, 0x23, seq[i][0]);
+		alc_write_coef_idx(codec, 0x24, 0x0000);
+		alc_write_coef_idx(codec, 0x25, seq[i][1]);
+		alc_write_coef_idx(codec, 0x26, 0xb031);
+	}
+}
+
 static void alc298_fixup_alc1316_amp(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
 {
@@ -1911,19 +1926,24 @@ static void alc298_fixup_alc1316_amp(struct hda_codec *codec,
 		{ 0xc051, 0x7f }, { 0xc052, 0x00 }, { 0xc053, 0x70 }, { 0xc054, 0x00 },
 		{ 0xc0a2, 0x01 }, { 0xc09d, 0x80 }, { 0xc09c, 0x71 }
 	};
-	int i;
 
-	if (action != HDA_FIXUP_ACT_INIT)
-		return;
+	if (action == HDA_FIXUP_ACT_INIT)
+		alc298_alc1316_write_seq(codec, init_seq, ARRAY_SIZE(init_seq));
+}
 
-	alc_write_coef_idx(codec, 0x22, 0x0010);
+/*
+ * The Windows driver follows the sequence above with one of two output levels,
+ * both lower than what the sequence alone gives. Use the lower one.
+ */
+static void alc298_fixup_msi_gs76_amp_level(struct hda_codec *codec,
+					    const struct hda_fixup *fix, int action)
+{
+	static const unsigned short level_seq[][2] = {
+		{ 0xc090, 0x87 }, { 0xc091, 0x11 }, { 0xc012, 0xef }, { 0xc013, 0xef }
+	};
 
-	for (i = 0; i < ARRAY_SIZE(init_seq); i++) {
-		alc_write_coef_idx(codec, 0x23, init_seq[i][0]);
-		alc_write_coef_idx(codec, 0x24, 0x0000);
-		alc_write_coef_idx(codec, 0x25, init_seq[i][1]);
-		alc_write_coef_idx(codec, 0x26, 0xb031);
-	}
+	if (action == HDA_FIXUP_ACT_INIT)
+		alc298_alc1316_write_seq(codec, level_seq, ARRAY_SIZE(level_seq));
 }
 
 /*
@@ -4624,6 +4644,7 @@ enum {
 	ALC236_FIXUP_LENOVO_INV_DMIC,
 	ALC298_FIXUP_SAMSUNG_AMP,
 	ALC298_FIXUP_MSI_GE66_ALC1316_AMP,
+	ALC298_FIXUP_MSI_GS76_ALC1316_AMP,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS,
 	ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS,
@@ -6586,6 +6607,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_alc1316_amp,
 	},
+	[ALC298_FIXUP_MSI_GS76_ALC1316_AMP] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc298_fixup_msi_gs76_amp_level,
+		.chained_before = true,
+		.chain_id = ALC298_FIXUP_MSI_GE66_ALC1316_AMP,
+	},
 	[ALC298_FIXUP_SAMSUNG_AMP] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_samsung_amp,
@@ -8691,6 +8718,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x144d, 0xc1cc, "Samsung Galaxy Book3 Ultra (NT960XFH)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
 	SND_PCI_QUIRK(0x1458, 0x900e, "Gigabyte G5 KF5 (2023)", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1458, 0xfa53, "Gigabyte BXBT-2807", ALC283_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1462, 0x12f8, "MSI GS76 Stealth 11UH", ALC298_FIXUP_MSI_GS76_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0x12fb, "MSI GE66 Raider 11UE", ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0x1305, "MSI GE76 Raider 11UG", ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0xb120, "MSI Cubi MS-B120", ALC283_FIXUP_HEADSET_MIC),
-- 
2.98.0

