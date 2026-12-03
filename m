Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299947;
	b=LClJViiiMw5+ohYeK1JR/HkbIHSWqgfbef0Tu4qExF3odMtM26pH/+4K+N5RJ/+mvo++
	 keR5jB9MmkiJMNTHOCs+jXMCrpOotyPV8e1Mow/dbSG1yMsI7gI7frAmOkz6X5HJtkmvZ
	 TttZ0g4RiGZbzXJinEYDLj141BztIqIOmm38GuwAAiz0+WzvRpeBRkvVdPfj8WODZKH5D
	 j/EUDndiFxCwZL8l66vbx0THk4zrwRuqHwM6GOvv7rgp95qqN+QlVMg3uAkCaMQyY/UtX
	 FyS13aa4ReFYOJZONziSlNSymAAB6aRnlBifOQnTpO4yqlnG3EAeAhvF7Hh8P0phxuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
	b=qWxQlY5ndOxcX+5AKWrtKuupaVpDQwkER8VSe7Gkka4Y50KPeAcHvnd+RG1XaFOsm926
	 6eXrWwFcEde5PU1jfgZCOvTOlNkgIDKKuX68n+GizhGwl2ZgMAWXRtJMcM+QIeC4Q2sdy
	 j1g31NscB+JvHv9cZgfXsDA0ZzynVzysBlihatOu80kcmyIbpjw0o83IGiKE+QFdQbA0Y
	 PRTGBto+FMAlaUqOs50y9t8tx+r0X2voiLznAM+ys/tvo0VOWAy5QbQKe24UrDmr5uhYA
	 w3+GWUhKOr8qBrStFAkduWbmOdZjIJsnt7fcGfP3JwKbAkvTA7TUEpw7ttXyrgqqMXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDfsdvr1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7182B606A6B0
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7182B606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDfsdvr1
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4fb5d96b3so13737887b3.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299945; cv=none;
        d=google.com; s=arc-20260327;
        b=C6MR3vkld5o5htWqmtT3bOlPCkHR6rf9+eJg/yitJy0Ty/iFGp4eQfDzKQEQFUryPR
         rdrafouhC0bLWEI5wg32MQEK3kl3Fndv9rJYiCQHI5ESQ26Wbi4/dNFaejp11Q1ln0Yk
         VZmRpNuUqvQt9RK5b28LPXjqMX8OY6H5G4vo+2dpLvBIsAt87i4iz/Kn758WKgKXkZ/j
         7VtZuqUGFjJUKzTH9CLPPLyw9RSlHIlezwZh3vnZm5vcEv9OSPOwXyEi8JI3RcKs7Zko
         RaS17/bYuW9lIVo7/KyXYsRPU/uOymJL50X6LazVY1ay+8DQp8S344/b4Wt9Y9G5OTDj
         ZdpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=lValRm+a4bJS8sc1mebM3puWfSHaoISxt0Uov2bItHzh2vMWkdq6oX4UmsgK7/zpLT
         EhFX8vNwrSEjljCosrvqa+5XkOVowu+Rc+xGNAiDqIK4tMAkdACPpLADxWzPzLf7Aiwt
         3VkuOOdfB+I7hxLDnb0cUK4VXH+wn/zdZW/wtW29ZbJRQGzywJZ6dbWpT+VBXSNch9Cd
         pY2K3aXNPotx5oybaA4WUkw0qP/+dq06fnctw7LyUwyX3R08JWrrudZ3kKzV8Kz03tEF
         BBNEvJYpT+y2GBxTNgohXXb9to2ruN1Fq6KvS6SRwGmi4ewTGoARYcfXAlZ3hfXHTCT5
         qHdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299945; x=1796904745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        b=lDfsdvr1rgl2znvqRgTAVEK3aEwDBImtxRqebPy2rYtrAmVy3DOoWYO6Gct/RJoquS
         +oNPN7Pc69nDiotKP4GueIqQrPuMxHMb9EObc/ol9xGpitGqQzWZVK/pSRQcIKp58oHx
         x3kVvVKQJHe+xoODKHnvpNtSNgiOCNrmcinX0VTq/bpoZCSbOKasv79FwY+O55fBABiq
         uv2Ehwnxs7glOJPw/e5lid8kvTv8UKt9zcnsd8+2SypJzMW6MRajojll1+0Iw3eP61Y6
         CQZxUJseLvXh1YwX+dz0EdAI1iMsgK+aA/RGMT3Nk0y8cQPaEXKXcg4yQzKPD+8HBXbC
         Nz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299945; x=1796904745;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        b=XQW080uxWy0AwtB1UWrBfrNmRc/Hus+YxBL5a4ZtuWZRUI7sX5VLa0yorff1j8oqMn
         x9Yi5fLkLH02ISUQK6wRCeqQ5QUsHRJ27fWEv9lTlDHH4TQkSRWCIOmCkzedqEJhkCyv
         eU3x1B4MK8WuiKWIU5nhFwSTR8uWTxOpghVA7D5M6/lzqLSu1DVZ+CLRw7p5wptMANqu
         Bt1uwSXXmARMGNbHZTAMA6YKIGjK3Jqb8c9KlrkbtaHcnK/jTVSkWriJRVItXoj4AG+j
         bl1FGEVYQ/1/yzwXaKgR5c5i4WjNTe/IZGFgmLpPu7nCcfRlaS2TevNLYuqWajonSxM5
         1iWg==
X-Gm-Message-State: APuU4Z/tJ0JBl+ZyZx53H+OzsKfeGlJH08JC2ji2pWpzdsVYVllP6jXL
	4uw5LaK9i5VVz6/Q4dFNGnT0LTiJskMTJYD1PWvg2/Jhzq09zEwxjcoe4JA+fOHvhphpPAz3xSC
	46r1N5J0WJspM9uXmD9TeuDtro3Syu2A=
X-Gm-Gg: AZFdTZf3/mlOymyXZs7jsPN2qEp4gYGlwxabIQlsi5e9h3VJ0cGxsjgTeXufQDhdbyu
	kzwDogqw3X6VLtUFZVoEBI4YDuUwUtJLonWjU/qndhDCA2me8FmyIejVIAymiMtFa5cdM/zoJua
	eSh/672QIZu+tosgcyNXD4mkvAfu4hvNItj+MCCdJP9fnhmYFHxfjKT0zqFbP10oXhhywqj02tV
	qPvnfpTDAAPUOiG5pC4FYMoMFjTVhUl4FNghecszr/SCFlDAyBF9FO/50jJN9uWvwGjaEsRckAA
	nz8LXNep6IEX/40iCT7pux9AMPYBiTp2Va8b8NHBh1JiZOjJU1AQhM+iUmZKrxedsi/rFHSzy2T
	w/r09DnsanSdKYzir22vh4d5Prtm4maTJQ6rb
X-Received: by 2002:a05:690c:6b89:b0:8b4:dba5:f100 with SMTP id
 00721157ae682-8b5f5a775femr9192887b3.10.1796299945393; Thu, 03 Dec 2026
 04:12:25 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:12:24 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:12:24 -0800
X-Gm-Features: Aa3M54rpmmZH7YpxXTaUyh6eV-4KsggQUNhMFPHmYjeS7w1F9GGpIsDHpNvokwo
Message-ID: <CA+gYdc1maOPzg+wq8tsCwAGHXaEKhdPrH2d+4x8VFyX1ma8YEQ@mail.gmail.com>
Subject: [PATCH v3 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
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
index baf2bae..a961e38 100644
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
@@ -355,6 +357,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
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
