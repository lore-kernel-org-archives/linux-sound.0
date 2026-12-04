Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383048;
	b=LKia+qi6lHCSiKMSp8b3qqLH2Fn+0dObYcgpKN3v2d3dKwdqpBlx4Ow6rwHn17LNuWZ3
	 e7V1HMRwe8/JKb30S7RjY8cc0jYBomVcUyi49+2QOcWxhzbpPO6wxK17o3YgWA54qhpeV
	 IK4XpE3yBqqgcwOFcPMxSalhEw8XvFXNtqA7ydL9WVPBU/8xkGIlogyWhZsFh8rZcupRf
	 ewJqW7+zltVySs5RAiwrtySw1Y7HykQbHUyy/dBZOauHsAUPtuGEKtzCt+UBfpKvDJDaw
	 7lRY0721LaXgW4EX3quWybR2xmBmKbSL+GPtG4AK5WcBL7JQWgr/UMAwMNM/uaPqvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
	b=oN/H6hOpvsool3zzrjKLt2yXol3uEHuNaEdB3G/PFd6aEhGigCMOPtElcnopYWGLrqxz
	 CKop3C7jDbE/Wo1YPapRZg3NHRoQXVR4bvhNv9/q8xaUWvI7RZnWyWF15mEaet4he61Ld
	 ft8p2TIHkpglNmWbBPt9aSwbAt/JnRI/Y2Bpunafndk9gT4wUx9VRSCDjlYxu9iSSB2WL
	 TszGhiCZVIAlaNXwLqgYsk6yfvU73PNuRRA/ZV3xo2rE10kM4VvPiOoGUWzFsxICwTEnW
	 LD8rFVH/BXOMaNi1LZlh2qZNPYCpxxJpvsrV/QWtmuxy+F6a1LEMQ/vv3l+nR73hRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV62l1K;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF9D606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV62l1K
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso380363a12.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383047; x=1796987847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
        b=VsV62l1KuGyPBGccYd+ACf6StpqrCX91GcM5CM3wbdluG69mD55Wvc5vZy5vcaFnw5
         pzgROpVnthVrU1QbQcBQSMCOw29s5hFdN6kBgS4rVBoryqjk0akzSVrc0PmiOu4HQqwI
         B8DUJpuKksN7JuWFfveA7tZWUiDfqOExkV2MacIzkIE1OVX6+SZnK/VjOHxgiNVvmuD4
         9qGaNOLG7KZc4vo9y641rjVaBuFU080psHWDSPb6c3YXRrkbAYmVYUPRvk+Jwu3HD0aB
         1LVy37t/3B62WRwfofeiyAb6nwXhw5s1tnRkWl74RbU56NjuN7Un+YORNCXrUu9zT0MR
         tG9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383047; x=1796987847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
        b=nK2Tt/IdcT3rf/5kT1No6gSVQqVsKGDIxzjp2IN41plvToyPItM0peif3UfEA/2MyC
         82ySHYhACiBs3YadqWyo1rlb5B62KaisbP5PpGYMgQ75wtyeJmsNpD74jSsZ+TkfLOB3
         GsfSO/NpkZBpDwMzQcnXHBWPGZp2n2qT9OU/Kx0O8OMtphWxkEIrIRVk4QSfL0xDllv6
         PCv9/nQJ+aAFo/R5dDcWsOQYSwcCIqWuy9xyRUIZDA2PDqHY2QqyWFnesO9t399oF4ij
         qbQypWHSrHjRNKsW/MlJsXs7jq5oOx/gOgxipVf5iFhLuf0BfpWM/LohY+0Z/EuzrIgV
         wDXQ==
X-Forwarded-Encrypted: i=1; AL+hErGLZaifSzvrNUQzbbtxqIROzhUzQS2bGKyBOHd9XXnb1vdknu1fIZi3ReNkuR1yPlbSF5h2JXFKuVdAVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFv17c3XCPOEIN2fUDVnea5itB9+Jy5hE+Xd1vT47fRsgGwe8VT
	nF9sTPgdBm/BzyO3ifdrJ7FelGTRcJMpkyFwlDIrmE5b8/NZvNMJGIam
X-Gm-Gg: AZFdTZcR17Q7YHwfxDeApUV8Cr7tZYxyCGLxh5n2MUulPffygVkVE/RNzums0EtqmwN
	80zH9JMm+ZStBLswYRB8AZb+Erp0+gC3uo3mv3qEe4B/drJez/++7QCI5LTIJ8Lg9yrD1bgM6xx
	qEE9xueLEX1N/1NLOffyCwWHCSxfUmNqQaVXRFTFV9wI+euykgONKezjX7Jy5dQ+pMDr0NpyHH8
	nSKJ3NnJJ+MLuRoWHzbBqoKJlqfQUKp64OCz2NYoJLlZifFA+vlUWfHZzB7gtu50Y32U/RyZFqs
	ZOCey3URrVxDftf5qQrqa5guYr9Yxj74pVfVp9/HpVAV2soEqUTahtALeqIN9Wno1igqlvqYAjR
	MlmR1g9dHcQPNqqCnaRbVfbHYxvn0ZtApp+XiODlCpr4SeHbO0MDSAKikcXq+I4/+yhQ+4ZVIga
	+bOdz19YpuFQne7A95fT51Ch0ntIn7KPlNaZHthHa3XfMLKB3O2Sh9W6fKd2CqFNITEbW2XpPPC
	nym/2vvz2jdOGKX7Z+1fj7Ma5GtEl25IKbXhiX2CtGgAxGH6RQ7j6GsbdOm7EjupUSLkdAw9/cm
	Qei3PcfdmRdFDVaXCU5Y6nBsrZeyhMZtErvrr9ma0jnzBFSAuqejP29VGgoxRFg+ScuGUfmxdtK
	0NOlQBhPt6iAZU+sy0jCZe1HCSKwcS2AUsJpvoxKxZHsc
X-Received: by 2002:a17:90b:5306:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b5e060052dmr1377295a91.12.1796383047405;
        Fri, 04 Dec 2026 03:17:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:27 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 6/9] ASoC: amd: renoir: Preserve probe error codes
Date: Fri,  4 Dec 2026 18:16:41 +0700
Message-ID: <20261204111644.63432-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Also remove redundant error messages and simplify the probe
function's return path.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 84ee9b931858..148b7e1f2c61 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -433,21 +433,12 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 
 	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
 				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp_pdm_component,
-						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp_pdm_component,
+					       &acp_pdm_dai_driver, 1);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

