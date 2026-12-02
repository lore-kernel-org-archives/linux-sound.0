Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242243;
	b=2fqmy8Yjm4VQse7U035I7TLQhM6g7+DNcrUA0he7RhVbrIJw7ZRO8KaxepszAXF5XzMd
	 AtqQQu46Osjc4RDKbOGZVb+9cqzp4TMpEs/pJpdEFbz+lDBswL+QX2MZA6f/TMiwzFVoo
	 ThUM5skPMhzrG/gaTa8eGCDcXW1tH18mAXBBaAQqB0Qpjxv4csIRTWGCBuXP2FuybK7V3
	 Rv3z6m7Rw009V3YT+S9oc1vOConOiZPTZUXuMJyYfjO8x+KnCsnVVAY05VU9yRz/na3oi
	 wM8L9qetqETglMeP777/KxNToPTLA9wAuWTlDRmQZ5E1+A5BB1pprr0xcmafkcVm+1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
	b=DaOf1T90wRnOuNj8I2IFOy07vz4QntwxGD6/B4GOPTw2a7ngIvB4jRU4Fue9tyiuw888
	 dJK1w7Pty6HPUls76DKmri7fpB6J12QX+a00A4dY8too54tx67wEK1V4n8p9XSuZxvU55
	 EE6M/5wKhZOXWGkL6SlsUQqEXDJKqTVuS6Yi52CjJ8kQ3FclMhA1TU+S2sLWGt5Kad4QX
	 szZVJN5iS4/cc55HuO8vibbzlZ7uwEIiG31GPxUvyIapkp5leMO7tA390mGp5jLgiPGx0
	 5CvB57iDODC/cnMIFJbNToBS3qWXRXLmgtDj5Czcv4aEZyYPm5dzVAeM+MYK29clptA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N89XhZl+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF2B606A68A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF2B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N89XhZl+
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b335eeb340so117770517b3.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242240; cv=none;
        d=google.com; s=arc-20260327;
        b=VOe9xC9wwF8/Guprcgi5Ljvg5sxuVcDPUfobI69yVW/gGstjOXq+cXW9s9T+J5AK1V
         ZJbTo1vnzvOhqUog1sBawfYy49XHXH05FqRfnA/XPxJEjswrpnSK6UCzz4cQZu1EZdsF
         ZcXzDmZSGLquEMQ5WrXG3UTVfwCzXCQ+uj+Anx5/VL/M+OMhJSB+ELb30VIMQEC/eWrb
         lMrdSPb67OS9i7ExluIlXJCHof3dUY3UiSKC+hZD3qdMYQjfg1EUNxeJ0m3YkqHgUp1q
         Yuurvtq2tBKAiwGYRDJtblFb8PR+1OEhs6QuIVPOR240nLlEIiM2e08scYY4yXTEcbgK
         HcwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=WStTD4WFyWye33QnC7hl8/1z3oVlqMXOe58I45ACtOjrO4Sg5sMzxnYuDoILkKPvZF
         35YOS64TBH6Wq/tKEZ9Z6YIVtB901OTYrYCPONIEut+L+eWsr9ZG1av+sVqv58K+qjnB
         7B3JSHjA9ctvzx83rd5GHwShsoFI/ZyGqb31BYMHbrYgPiHAukeWSZJd7mR0r+hgR+Hd
         QDI7s8IXmp7S8+O9ceKTyWDE5W27yJir+1aLMeRvUmOKIZuzv30LHmWW0+G9q9QcBw66
         VoXazsxpb9LtdbRksgoUcvAs8g8TgyhXuRoKX6Nl5rDNuqR7jnlLVDEjB0hvwuVzu4hV
         hKkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242240; x=1796847040; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=N89XhZl+ZEvzEyku61kJqPB1miCKwsYebEocFiNU5BnnTDgPXOo+eX4BuvW3jT6wUu
         PH42tIuXhSjcggJrWbSubKqeuBbMrL9y04nOqAA2unkgal3Y4SG8bJcqU2l2AUrQsBpD
         VuVpbTwUUci6T8S6P0tfHLiEczB9R9qabz4dyG7SjpuiBiwjvRXPRiDDHuaQK3Zr9Tqd
         I2miuBJMRYiGdyZhvOM5lZA+6HV7ViMpWuX0IpkUFXCSBfn+C4AUEUYOgyOltMNm/jsT
         3fEpsC/CqBDrJfvp46evV1sXb+0aMDQTpZmg9zDuilDmyeD644Zx3M+IOUYamqkmJuBK
         duJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242240; x=1796847040;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=RcGgYdZ3gQTIeMtc9qT4YfMc1fnikFQM6v9/8apmYrE7mFZ/N9rXykYrEhug5uzAk5
         5c6cJTVsM1ZYTki5VARwcW5iVXBOikyAd95Ytvo6cMjDZ9Npoq8lRViQQ6QVnfcc4s+I
         i8CArGExnTkckB39zWQpn0+xpScTDJ+r6zB8pYU8S9p7qX8jDa43yIXzQhcZScKAmkGK
         OmFrI+pnDyRYHoKp4jxdEdrraupw9lXgcxyB1t6ZfasEWDSI+ESUIoDTmFlnfkBgxOE2
         +IVeHnsbyam/p3BJEQzSvzHpH5YqY6GWLLTbBtBi8f7vGXarcVugMhNk4kmQrfiS5Oe3
         kg8w==
X-Gm-Message-State: APuU4Z9hHU+srz0l5XQekt8vxmoByz/eC+lipHrg7JBjdEewxn2IiuFL
	5WeV2Jqvt53q5y9NjEHs1hD/w3A9jsr4FLxV89dUeWpyW9TfTwlcQ2mvxIMs2z3D/r26V3WBKkd
	+P7Lm0aIJPc5DcUxLmeuk/BEtUdii3i0=
X-Gm-Gg: AZFdTZcVj9R2Vk7nYNn08IIPbLlQp8/nwln3DFmNCkTVh6k+Lajz5InWO2PmupGJfo1
	s2mCn4Y07C3n9fYu7CaB80Hg48jSP8DHJdd/kgcS/W981sx3CP9acb5hhkUa7I49XxkVT3t0NsF
	10+YDXcrcWjAx2gx4PxtjKgzcyIiBjGVXoj030kEbCXTYH/eKyP+UZnGjQlVQUfu51CDfbx+kAD
	g9w0HlBl5wME83A/R2h4xy5dxDsHcu9OTJ/iIntHiv1Y+Ya1qc0+Ugt/M1Zd9d/bIH9ohKT2uIu
	3g8agsxd0G/hKIy00HDPt/iqraVXiHUpOo60FCl6OSBJTc50k0LYpYECIu0khjIR9lt5EoBwux7
	HovnHt3hafvhh8Jv9YEh3E36gGR9ai0z2qR06Ww==
X-Received: by 2002:a05:690c:3343:b0:8b3:4f53:91d3 with SMTP id
 00721157ae682-8b52031ac54mr172925387b3.2.1796242240144; Wed, 02 Dec 2026
 12:10:40 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:39 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202201035.40454-1-a18165943161@gmail.com>
References: <20261202201035.40454-1-a18165943161@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:39 -0600
X-Gm-Features: Aa3M54pm7CkDj6OOziAsmLXXRfbWblN0dn1WrOXEsmFI_juAPFWiBo1iyalumlw
Message-ID: <CA+gYdc1AE5_dD+Ybn7uaU-JknhENXW_-uVkQLMbtY26gCqnUFw@mail.gmail.com>
Subject: [PATCH 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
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
