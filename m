Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242632;
	b=xAdGuB4+twsIAGQxQ9hNxeqwjvBzq5R3x0R6IC1riqxYo98EjtOrnBbGr3WmXnJxRjYX
	 /pJ2aTeoa8cfnzlotGgMoV9VmulxIZudXUkCUMLhnVr7gpHJeWUeUYScw3GVod/QfH4+v
	 m1pIXAdqHeWl4tpNMq9i0QuYlfHPjSoD8Xu826XDW2HAaty2pfwgWvDUrte8Pm43yp5I3
	 atDKK5rMA6J+0caK00+cBDj2SgzDOZ3XFHXIpGOdsN34NOTqfh3SzRfUhM3EMk9GrtgWy
	 oTlCWpRnDPTLSigJ/I2hQUwbRFTZGu4zC1gjeqQJoxQlpB75hXk7q7UxCNJ1KGVPKaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
	b=hVCMyN6iB9WglKSqfmU8EgqshT5YGIo86FFaipLeVhvS9IM23ECJsXvmYkwloRpbNuk9
	 ggvCty+tOTBASqcaw5uT2OC39ARwWEKhfbpKIXd7rm4GHwkVjM4s7X3SiY/+QhwM9oqEy
	 r5zG9X76pHgphOiTDBB5zdZ8WqX/dBhiL43+FL61umq45+jUDftDfzgtRV1cJga4GUWAu
	 VQfZALvgUAMNu/1AqVJ1i69TI/NDgTyRANow/z9/dEvQVM2wOjUHaN9Vh0m1+X6040Pzb
	 IEa8V0EPCyTlyl8ydGfvpxGGzKoitydyXJurAfYTl5ULbihguPSXGpHQD4ribZChJow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiZ4OaUD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CAD606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiZ4OaUD
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67daffde88dso8107398d50.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242631; cv=none;
        d=google.com; s=arc-20260327;
        b=qma+tIrCeEbRMOQw/rVTicO/j2gBqX24yO7M75i6xfip6BJeLiVQl3ga3z560RfKkk
         mrRmtN8liBY8Fy6A528vckxVTDLeOxJuNdofbtDA21WBbMkwFi9BdQxNRfba6THZSiuh
         oLieu8NVnBAIpPNkqZZxlFaZGap7nzqMQu/o1DekDwTt+/kiY8r2RDlm5IthKeFV58Ne
         EP+J5jP7WiW19UFuETMvuNDD+LpKSlU+I/1doUSvSnquyM8iBlwQt6jRs6w0i0fa3PZN
         qSSScQZb9jfVcuXgo5Qb/NXe5v5BRS/SEDQ9JkXpCHoTQYtG1YiQbD+gjHM/R1zy/j/x
         QPng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=ZNXJh3FjbCTLNFtsgCIoNDPWBvOCN9bLgslo//6hZQvDRXxF9TOFJNc58ASUx/KoO3
         8MIw3Oj5/9Ra4hHL6CWlyofCwDm1OTAIcO+y0DyVMMeWmv9bWWgatDScd3W+mtqxzAn0
         ACmUTtY/XcVhGadzduLAJH4B3rKoZnQfCPPIjfQJoBWC+nblQFMXkYJaeqZszTEoUa9T
         OtgFBRAZgyCpqglWEEpd/CwiDw9u9vUBZsYR2OHhl9SpTQRbVmR5PCMoaQKvyh97+uKn
         UTwpmoOEu/cnGXty2lvjimnAwRUPwT0ze++I54eGJk2riSfKuRTvqPDrUrY1GnowWNsE
         bmXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242631; x=1796847431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=HiZ4OaUDALL+bDoqCngBJk8diU5i7SmcMrhVNIqYRpSwj2R1xbAxAIDC2JNzw2oMsJ
         2qFQO2Mave7MenMnqBHuPD8HykLIGE02Bj/xbzVCH308rBlt9ch/T0NX00vx1an9CFqw
         ASARDqpwqkcB24dBn10WnAF+l3feCTkRAMDN1adyjIiCzhzu8lnFfGrc2EwHBGccoYqT
         lAOVBylB3lBFD/e+SKu1cPcMXNZmQaDIcYeEiC6zfAXUm6eT2csuXej5TcEwdy5MRgtS
         0FV+ZIFfEQl0bkboLCu6IUfSU0bhLv3zpbx3ccI1+ZQuaZd/ROXVMgK9ScXkZFFBNKdn
         myLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242631; x=1796847431;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=mMUISqemD7L5EwM/zLDGAcKO6FrYXLn2PcPEHCG1cg7Xqub9aRVqdP91UN2AcgsS5F
         rUhwAevlceIEfy9PaRJ5+LfbNjIVIvnqSTAfieEZK0HcWFuYZyYoMpHjN9zXhHHV9Zzy
         ry6voZZu0Gc8kJmS+hVYYEvm0mJJBnDGYbBvslL52PM3AOw5kT/7pvzpCK2omoGpiQg9
         4RBanFJDKQgcjgYNOA4EDKb5O9PZTlXOM+j/vuid6qqJUYfgfn9PVy53mXSvxyWECvS9
         eswHqwm2cXv4CRf4P/EyYdNpDgT/fIXX0r6JoDTwigz4PDiOl83Bm2mDgbIV6nOWIFl/
         VbEg==
X-Gm-Message-State: APuU4Z/zbsioUmWXQCWUR2E0IrL2wn3WkAzaRGa0Qp7h6Zlc/RmweUwk
	3zI+UoPxkkR2pCS+Oub24GshX8D6Agqsz5mYU13x75jPi4J/3Hr+P2b0HWEt6J51shkJ6F1xwN7
	rWfq1i/wLWZ9xIuykC27ePKPwZxrWjk4=
X-Gm-Gg: AZFdTZfKq9Xl0ldN+R0EsWayMHg24tYmZtq4zgS87ROc1E2SL4jVis8xs2zSKB5JXIM
	8ocq7U0d8EnxPdEiDVP6+S4u5MKCb3WpOnJynR4lVuQvd9CvI2zqpVjI4bHq8wrpB/JjxVhZI/D
	7VntMm81DzrLs2CwABZ3czKTQ/7ZiCXuL5czEMPv01OPUTl76rABET2CgEYlgYifhqTuNHnaxaY
	yVjVPsFEAKPaYjgMJuzA6Ow3zti6BDIimVPHQ/LA5Mpdm002D5ZJM7+whnYxkt22oYgKxPKNepo
	QPXNRanx+l9EUEFwo7pNxBbK2Y4UszHGZ68lBU6cXjiaH/paykYakVM0oqQ/a+pzKAEDi+Kb570
	XC+rG3dMleYQT5Qc817vvrgkaoPXmj/9sP6D9
X-Received: by 2002:a05:690e:4191:b0:67d:bc89:2ff8 with SMTP id
 956f58d0204a3-67df448b3f7mr15131739d50.89.1796242631116; Wed, 02 Dec 2026
 12:17:11 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:10 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:17:10 -0600
X-Gm-Features: Aa3M54r0FL6FgAJJTQ4GpjO0skGDuh5THGuHDvZKo_QELB6pP4d6rwmR5unfqy8
Message-ID: <CA+gYdc25bC1ZgzK1=x_mtxsPOMEjg1_BYcAMTWxcESuewGb8Xg@mail.gmail.com>
Subject: [PATCH v2 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  The IRQ is released only afterwards via
devres, so a spurious interrupt in that window dereferences freed
memory:

  BUG: kernel NULL pointer dereference, address: 0x10
  RIP: acp6x_irq_handler

Disable the interrupts and release the IRQ before unregistering the
platform devices, and return IRQ_NONE if the drvdata has already been
cleared.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index bacbfc55c598..23ee574592cf 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,8 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data)
+			return IRQ_NONE;
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -358,6 +360,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Stop the shared IRQ before the platform devices it dereferences
+	 * are unregistered.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+	devm_free_irq(&pci->dev, pci->irq, adata);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.56.1
