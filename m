Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186376;
	b=DSLPjC1aiR9oH02toPzQf5MN9KDryML0hoM5ydBcu1iDvJEqwEai9kpS0EAO004IIjP+
	 +hRI3kZKm9EnFqAmEIxHhgqxRhka3OmYm/UMVfKfiuoYa3EqeHDFd8mUQhWxh9yy9TaFm
	 y7xqI213DuCMrBdEgbiCaJBzHSqizdzw+9EAaEsTy2ztdrcG/11AFk+unn4U7BdIcZH9J
	 wUB6WgOgPqerZw4J2SdEiQsYE/KO7NVr21+6OMA4tO4jTaZ90Cs2/Z9MgczzkblrpsziS
	 DmMdlM/smnzs8YDSICv43oJ8M3AkSVwDACYXzNIvc73WLIyZ08jlVHRuTd+a/RdBFzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
	b=w7OOGwUef4Fm15XuFhmlr1LVVHnMqNm+2mQ06SrwTHmbBO7c116kIQpO6NoQf7nOxBQn
	 d6YPk6ZXs1KzBldSAPVik+Lv37sPoaTrNgKsnOsDjkUtz8yD+IP9BSGHvkFJoqrCpiCLm
	 yBoe2myRG/Hrb39CXmqAO1sVTKJcJNaln2Nh283ytaKaEgevQ3DGKyyhXI/DOsL0vdc7b
	 BmbLR+PFnzITUK/blKDig06aygya9n3nPN/5Jii3bAAvzVDXLbTbJkVyqgME+2yDqyD1X
	 aiTMdneQbzfLaPYnZQaaMwWR9ZbDfzTuNsatGqKBY+rCutjWalbjg/es0FIj63P9OXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmXCIHhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A9606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmXCIHhU
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8f0a24ec2so33599987b3.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 00:12:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186375; cv=none;
        d=google.com; s=arc-20260327;
        b=hzCRJXek+MOzWkjsS6KrwzZRGhs6Gipmw3XDpKLSOm8fhzNn4Ego2jgwyRKNRaaOzF
         EW4d1QGcPIIYnmcvFZrSAnlqwWHHeRM73N5zzxBdGLu4nTSwnwKSHf6dCQSHi1ic3BOe
         q9t9bBeIEEeOhe31gLzO+thYVt3rhdh8Y+RDjshvsEGRmf6AehQKhPvI2UnHyKiNP6Cn
         6G6qvmGiNOETOyRZ68qKloMD3f3aPSA/0epR+OV7dnnbzKIkgTUWME8/kuFFbTUj0mfH
         +5z+yo14xczoPuGTcBBM0py+14hLUwcZywmpCG+QBNAjd1V1nEyMgfulG/qJOG3KP3L6
         Cacg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=fJi0BnGWNQSYH53NR5yldDJKQVpmDzQQKlG18ezHZUcTXD4mF2X0forJOEJvfOzahc
         qrcxC86Z8KBtVoMzZGszgWfT/ukHlPqhJN9XXnma6AeSTl7NSfHUK5sRCHm2HXkrZHoq
         trfvSkmnsCpD9bnOEFyVK++whMWDmK8hftMAe6jgATG2KR1Cr9byCgZLoZvG+ybgTdbQ
         7MPnx4Kuxab/oiaqDiM9v5wk2slz94TiL/L3c46bopRCaRUMWgL32PlidrB8509PfEwG
         DEiZ+QQ5CsqgCKDulWSx5yaJMs7kiexlcohmNE5PdoAtcOD0MudtnIPzrucLntc8TSmn
         F6sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186375; x=1798791175; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        b=MmXCIHhUVI1G7LECh6Aru+sVjuq6D9z9uoXi6dgl36VZkbZgr2m9DDt1KBUd4S+aNN
         KjiF69dMPL/tLPFt8O1VdRnTxddxSLNm2+SA9vebZuAilsRVR293MaWqpp6MX+8mLv3j
         V/p85CVfxHv91vpW+n1QjWWl1cp5vX53nAonQOMotPGRlRzutxEe1DVPltMlF2y+BuWA
         lQ0vfJeXkCCu7towFBI1QWHeD9Vvwckiq/vKPhXyJTQBp8+i3dwmpS5HefzzcEggzhCt
         BRj49YCTzq79ZhfbZ8/vsLg0zo0/sA9s7gvvzXMgGp8DleF8DXDeBFCD8NiQ8S+WOFtc
         dNJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186375; x=1798791175;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        b=k3vWtYE3B3UzDTt2GXBjNrYQzqm+uH2KesI7Syp4uSdRnxBgiZafmxWewMif8IotgG
         GTOWBRfYX4FD/8P8JRo5YPtreal2RbRdHvaWPZJQFz5aBq+RVu7MnKrbCPNMA2F0Fkya
         UJZt+p3izbAq0R1qz41OPzz2/gUGSR/nXPduI4kv8p6zM+GCXmYWAzp4KIoRu3pocTxF
         EhDH7sFdDnh3hwxXdbO5OaCjWtgD+CBUrR+FKyEEiEPwlufi/6qoSkBTgQcZepr6pyvz
         6hAndimYY9njYG5cnn5RmZkbjKNKuannZiPv2PUC2JIVqoo666AIFUzvra5H2lwK3Yg2
         BwKA==
X-Gm-Message-State: AB4q+uEFpH5zWxrZ0rwTYoJQCs8LPJaTH3h5xb8x+y2CzS4QJqKsnR7N
	H9m3/03ykkLwQc+MNDy887iYwr2eHEeTs/m8BJnthgvZCElbCLfPlYN/c6dZTTXI9oJRXcsGBz4
	LVbeeaWak5IcTt8fR3/bFUgtv+vF/8Vw=
X-Gm-Gg: AZFdTZe6CYBSAbCe24lha7HALyT3GzqbsPvFbE37AZUBMu4qeEpfZ81fsaKXLjAx+G4
	jgyhNyYdPQoEcUve2GZ5HbKkhPbL05w8v3vbJh6ccnF5bNFqez05vrYnJiYnuqGZ13bol1/Fi/z
	2xZrHQhV1qTRezKWazrGowvkw3RCIjYNm6q+UbMEIpbq0mbdYbke5xCsQoDY77v1RmwjiAU/ZVv
	ndoYESU8RhcAZzBoKbkvL33Izjrvi9XqSnzk7NhEDgeyE/oByS7QXTBHkOhgoI/UIPsYCRKGkPa
	MwSruTmQFscdgrj5Bse48q5bQUlWVpt5EW4oXuF8rxqqoLt2m7L4X61ZhDNLrhJyNaTLJ9ljUA/
	TjYjzBienq0A8dlzR0jaab3gPvemeVkKZ7Uw3qYbzTF07TR/HnscK7qExNUA=
X-Received: by 2002:a05:690c:60a:b0:8b9:318f:b0d6 with SMTP id
 00721157ae682-8b9318fb647mr15587487b3.33.1798186375533; Fri, 25 Dec 2026
 00:12:55 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:12:54 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:12:54 -0800
X-Gm-Features: Aa3M54rQDrTkaXLifoMDB7tHdBCd-QlhZGOy4JBd-KsVQCfQvaVZ0bCXcwDLF54
Message-ID: <CA+gYdc2sfChkUq2+D6V+gJLEemPS38iA+YE8gjO+AiBwB164bQ@mail.gmail.com>
Subject: [PATCH v6 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  Mask the block's interrupts before the
platform devices are unregistered so that no new interrupt can be raised
while they are being torn down; the IRQ action itself stays owned by
devres and is released during the normal unwind.

The defensive !yc_pdm_data check is kept for a platform device whose
probe failed and left the drvdata unset, but it must clear the
write-1-to-clear status bit before returning: the line is
level-triggered, and leaving the bit latched re-fires the handler until
the IRQ is disabled.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2baeb9952..499273784f97 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,14 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data) {
+			/* Level-triggered: clear the latched status or the
+			 * line stays asserted and re-fires immediately.
+			 */
+			acp6x_writel(BIT(PDM_DMA_STAT),
+				     adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
+			return IRQ_HANDLED;
+		}
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -355,6 +363,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Mask the block's interrupts before the platform devices they
+	 * dereference are unregistered; the IRQ action itself is owned by
+	 * devres and is released during the normal unwind.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.98.0
