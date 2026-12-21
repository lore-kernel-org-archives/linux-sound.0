Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872576;
	b=tc0yb3tie3aHd1HUfLF9CWHMx8J+AqX8Adf1pAjPZxHQ34vNrl+kq3BkCX25r3QqShHD
	 //ewJnAPNeTddKwZQrL1ykDWId4xzkpkBNgIhHHXlTuRVYy/cBBno4PfNgRFhYGnpiD+S
	 dt6QiuOWnCBxz6i48AiZwYGDcaE8tc5OivTG8bmQBXHU0MMcOarQw9RIaLLzHELD/muWR
	 X5jaJpFh29aLJ22Xcqf/5h/cX3uiwfpaXctO48lH0cqXfY+VMKjl8+SKHhHVUpmoARM5r
	 R11X32YqluNUG5tE8q3x4jngHAi0m9WkKUz4q+ByRZIpb6+rn9YiBs3wdSIt/z4b88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dC9ytZfJwyJZO93FzN1F4wKTE0gX4UIFjRgVT/rE3Ls=;
	b=xSRlcKmwRPEGL4i55uhzs8Z+/5dLKTzppRYqfo/sNtvdnkoDhKP3vlbRVqI/OSSg5lGn
	 LYeaf02hEL9yQx+jk60dDAtYYsSeqL5r7c8JqookigRZ9G+DuYx7v5nQyKJLikwp1ulGN
	 lA6J3cJ/H7T51bj2Xd8rdp1x5ZXGZ4Zoi/WRZXn3/vYqZPK7SZXgC/XLgEVUN6P3YIJyC
	 AwLrZrPcaBgR3vkvB8+N6QE2YLNxBEKWCLDE2S0sBsbpS7ZWSjfzoguF463qgshBjPVis
	 IxBLalr4MqKGib0P9bUeRuhopMl0V0F0F/fekxF8hsgeXPOvNtZ+iWyvzhaYY0FVAag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OfyWhh/9";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C1A606A330
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C1A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfyWhh/9
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56077e737d8so15684361cf.3
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872575; x=1798477375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dC9ytZfJwyJZO93FzN1F4wKTE0gX4UIFjRgVT/rE3Ls=;
        b=OfyWhh/9Y9nPzn+jxJJnvqpR6LamxrSxHQ2oKh7wutBNkXdoaNyzFnut+7zeY5PaOs
         LTO/NMF8vVPd66egFBuj2mKDXtUJ9e9REPlWYe0gZmuCLnKOD4nmyBMFRchRVNyPxQge
         NWXZIANb4Xa+eE90hAoeQDpYDVYVAMGpCGwOqyTCjLIjO33bJCMkwSI5YNYB0mUU/W6W
         tGVCVChEiIromcOdrSVyreJxj1S5wc7lj5oTy589ou1BuBIqIu7mR66pBu1eSUeTceo8
         xcyrfI41wV0fykMn/kpD86CyomFM3zm4zvz28RJSILJ5dIpiryRCiyXgJsd1b4zfWzu8
         SwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872575; x=1798477375;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dC9ytZfJwyJZO93FzN1F4wKTE0gX4UIFjRgVT/rE3Ls=;
        b=n+m0b/JShBeaWrMyek+I1lISE+JjmDC1ke2Za2uKDAYKRtBxycuSTeh4irUS/UGOul
         UiA7aIijzlJR2yrMPC4642Zq6FYtzD4p705sObyq7ZBjxIvTYZLLe9Smn/NVkYUUVtLM
         A6aKWTXQJUmUwiT5l/iXGx9mGsMLDcClBdn2jBL4ycYtn/0MOLD+QSuTvyW671Z03AtW
         aGph5gZspM/dAjQCnbcxP2ivGikVzNfi8zBCMcbVIl3CHYHMNSqJdwqklkMl3BRmMjJD
         kbvuE7V5vb0NblmqBxyc9GJW5Dvx65rNUZq0dvxnK8PWmahynfJgqsq36ZmuQSSFi+nM
         9Ljw==
X-Forwarded-Encrypted: i=1; AL+hErHH/sx0a7h2PYpim0aBsGS3Xq+tcFpg/7CQUcQMg2/5vD3vCDrJPBzhSMaeK5Ijulrhc/fFG3w7mzEi5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgzPJf9ZaAmTwM1ol3y+lTlEeC1u8/I9xPScnKa5YdON1txarp
	o7o/k43VYns+uC+gsy1zBHZC6BUdcyShRdlyncpm5EI8W6/PNhzvZUi4
X-Gm-Gg: AZFdTZfObDhAIuEZqHPPLwS8Pn2oIMY1H7VsBg6IABH3z8MO4VyGKBzkX2flmKba3zr
	ltd7tTANSRRwbK/7hX5NN3z/C3XD9dQPdmm4FbjDllgwyMyzd/xXxNFAGpGyDB7hdSsYLyFsiZa
	6SvJiN7JybebiitLJ3CsZqhx9sAecJd2gJpr3ad8T1EwJ6HxTznCpK0MaPSZF6vrDGI89ZHAzBI
	LnnHYhUeEc3RF0lMdz8n2wp6ehLVBlcrvB018qF16Z0nisGWUHD0p8UDSXY6O1jrKEGbQblSBoM
	/3s8/4oYu2h60poQAy+OIGG0T6opRe9yedeOXSIyRRFfEVx9o0vf8iN0Ly36YTE7xBbSAkIq2Am
	eOXvXGnxcIe5ape9eMw+hdBxb7cXSTArHi9jutUwio+ToOvQbdHUeWmVlq+AULuAVmDoTPnnRCI
	ld9JScsNLkOfARKJcQ4p5RZKxuPl8xpIZ4HUB0PAh6etgPPCIURtnmxvfqfOHgzoUPHyYtHF3cr
	TzvLVSwNzjgrZS2W5iSd+iC1PlTyofdaSWfm/tK+JOOUon9fzUFTBzKzsHXuf5LL/3D6M/XTG6/
	5Cumkav0RlCV9Pe+ROeSAw5PfCG2IotqwIzniMyW4AfG7uKDuYxX1U1yvwIXr26BJnTNG8Wn8mO
	151DeS5m8LaP3vup7kG/bjCDmhGo+LOg7pScD/OGfNqIfbj/A2sY=
X-Received: by 2002:ac8:5715:0:b0:55b:f621:e7ce with SMTP id d75a77b69052e-5606a6e0986mr134769111cf.25.1797872575289;
        Mon, 21 Dec 2026 09:02:55 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm68384631cf.12.2026.12.21.09.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:02:54 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: hda/ca0132: Read the DSP DMA channel-start register at its chip address
Date: Mon, 21 Dec 2026 13:02:45 -0400
Message-ID: <20261221170245.11553-1-jdsangster24@gmail.com>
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

ca0132_alt_free_active_dma_channels() first reads the DSP DMA
controller's channel-start register to see whether any channel is
active, and returns early if none is. It passes
DSPDMAC_CHNLSTART_MODULE_OFFSET (0xff0) to chipio_read(), which is only
the register's offset inside the DSP DMA controller block. Its chip
address is DSPDMAC_CHNLSTART_INST_OFFSET (DSPDMAC_CHIP_OFFSET + 0xff0 =
0x110ff0), which dsp_is_dma_active(), dsp_dma_start() and
dsp_dma_stop() already use for the same register.

Chip address 0xff0 is in DSP X memory (XRAM_CHIP_OFFSET is 0), so the
early exit tests a DSP data word instead of the channel enable bits.
If that word's low 12 bits are clear, active channels are never freed;
if any is set, every channel is checked whether or not one is active.
In the desktop DSP image (ctefx-desktop.bin) that word is loaded with a
fill pattern, 0xa1a2a3a4, so most likely the check passes by chance and
the per-channel loop, which reads the right register, does the work.

Read the register at its chip address, so the early exit means what
its comment says. The function runs after each DSP download on the
Sound Blaster Z, ZxR, Recon3D, AE-5 and AE-7.

The bug was found by desk review of the driver source with an AI
coding assistant (Claude), which also wrote this change and message.
The generated code differs from the unpatched build only in that
address (W=1, no new warnings).

Tested on a Sound BlasterX AE-5 Plus (v7.3.9 with this change and
temporary read-only debug prints): the DSP loads, and playback and the
mic work as before. Read at runtime, 0x110ff0 follows the DSP's
streams (0x007 idle, 0x00f while playing), so it is the live
channel-start register. At the clean-up point chip 0xff0 held
0xa1a2a3a4, so the old check passed by chance, and 0x110ff0 read 0
(nothing to free), so no change in behaviour was seen on this card.

Fixes: 8cb12b94c2e3 ("ALSA: hda/ca0132 - Ensure DSP is properly setup post-firmware download.")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/codecs/ca0132.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index 252e2c14d..e6f8b784b 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -7560,7 +7560,7 @@ static void ca0132_alt_free_active_dma_channels(struct hda_codec *codec)
 	int status;
 
 	/* Read active DSPDMAC channel register. */
-	status = chipio_read(codec, DSPDMAC_CHNLSTART_MODULE_OFFSET, &tmp);
+	status = chipio_read(codec, DSPDMAC_CHNLSTART_INST_OFFSET, &tmp);
 	if (status >= 0) {
 		/* AND against 0xfff to get the active channel bits. */
 		tmp = tmp & 0xfff;
-- 
2.56.1

