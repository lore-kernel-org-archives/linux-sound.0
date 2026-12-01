Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135679;
	b=LRaZh7TNyMyp1JoGmPkDeABB36KglbndrWpyOhHqaeOeAS2wLGWtQysOq1/H9qATYNOH
	 LGYDsOsdcO+UgpEcdezC50z0SMpPAH7dDidUk4e0Zdp8oHDfOmj/NnqThNRm4rMHiJuRl
	 TlAFd7p3oIBvJEvFnsEW5FwYdCEIjt/dPsVG6uAEIminU8Bb6myDvnYQrPDuRFEIEA+5V
	 m4jgju5k/WyQzNNSNFkeoZ/xRpuNveRQHlanWRUZ+i7JURtWhOAcmkR/KKM+WGDT4GqcF
	 NtbOPIP1nitiNpVw2nye0UO2hrIdD5OWn8uhjdsmZbk/BpKdDBUbTBd+gxGlzV7oGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
	b=jHoEVkOWXXele0XiJB4MBZXuwwflBMRACTFy/+8Jkz01eR8QAEInLRImVz+t3uywH9Eo
	 aUfOzOhYWGJotWY+Ie9gLWxE+gxIoD/rVsmYrRnQyE/8+5mfBzzTn/v9LEE69jZ3ZVRE1
	 ro2C+iKlZmE18uEYy6i346MuH4pWrwzJIBL05sHYk5GDU3UxlxJspLEzzdL6RtjQae+F7
	 PyUIJjRPuj9qrHd1EQAi5XOduU8MCFHajn/Mcf1NVyrGbnxkCTWfx2PUKmR+QDDHBI+L/
	 JD5yhQIRrEqtfTgH1R8kOpNSYQ8L6Zd7KA+djjlxqCpVnuoIYFtXFROkZf78xALpODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtDXUSR;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD3B606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 14:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtDXUSR
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso1462712c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 06:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135678; x=1796740478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=cJtDXUSRBxUokY5SxEJthVTS3hSttAxtOxT3i9uiWao+DkTlLQyj1KJ/HLubR1HvpI
         A0/o2mNlEYdw/ocV3arQ69CVy7kSjjg2/NeT+S+boGseO2yQpkeKnddWRuWhx5yf1JaF
         wVcX7syUZWxRarxnj+y14CtJHc3hHeJ3pCVik174wNsVcg4oYj4Vy9DKqMl16b8aoDdu
         fSf6ENERtDubKx/L+SgLMdLRVpIjY8XJB0NvF5Tl5b4MeZNPV94LZ9aEx8nA1LUZkl4p
         RxmbxBcPvigPpm6HjmqK0AINy8PKLlObUw+VRRvBi+LEGtqgnymW8SftDJta8l6slEor
         7icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135678; x=1796740478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=oAUIeTiHVGxHJ2VJu5nO91ouxPT0oQ0DTZtS5r2lfWU6rXDrI5AyiaiiWJ+mYadvkc
         kKTUQoSylvR6b4ZCSg+Ereu+6FWQCN2/UY2lIynjOw2BttxwsRjpRrUjkmUOmJKMpp94
         897qd0XDJSyxGdgASZ8o5w0Jkgp/PTA+hNxSpl1SmJtXP/adfeZyvv8cTsbyPxI0wCFd
         IfOLqYeCYlcVL624RBlpNj6Ews+Fs128vlP+uUoiWBRe+vN9hqwPPwWwXUt3cZ9WNu4m
         z3DCUYJGAfd0CDjJ1F3HTZEzRLxxMPkJDZC4GMZMo9RzkiyQ+OSgpuEOsNxwhRxpoa1+
         4/MA==
X-Forwarded-Encrypted: i=1; AL+hErEqSAY6pA+9CWmYjigHNM7/E4Drxb8geHio6NqSxT/S5SjxMy+B3IpIM55UWEqo01Dz407j2STFbWYCiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6c/H5TsLIs+UkB7WrpOZfdsnKoQ1kMX095sJAP/EhphZiCv2J
	9ns+lK69QoR4wAOv73g4WXyNbhVM+Lb1Gv6SQ8oACj6UDeTYVr8uuF+i
X-Gm-Gg: AZFdTZcA9hj86+CfYeoj4CkMKE0O0WlE9f1Ibvt7E9V/4H0oFXeFE/75q0uyKCOF56G
	aP6Gs0gZdqT7iiJNOhGA/IOXXlpkEOFUttrEur3pyciZ2pr8aYf61N3+0/oFtJsDXX/Y7C+K9gY
	pIrw5COhvErakLHt9dDpiYzBJeb+3DI2CD2jJdA7zdXAOKycDQ3ElSJ5OhAbrj7Gc75IVk7Xzma
	55lwhVQ6bD6gmrix0zyj3IpvGiiCHmH08X/h/UZaa4tPmmcHw1Yhmpe7wfFxg9JzZuheG57Zap8
	JQOjNM0FJiZntpd4isUN+TMybRI9Poq93Mt7cz56qGA9dJbZ4o1QGfjYQqWHr4KL8JNqUYgEos4
	US9qf8zYR93EiiMm+44DtnvFNYUsqeLKfL3YXwg42i3xTFQDOLrauN1kZcFordU4bqStkGgi1pZ
	5CM2NoPa00EOjSZmKH2G8CGhVSjH8IRWc02EGhN/7kB3qShTGOm0TuGER/cwsK13xZipCN78L+g
	FvZXSFUcZ2avUMnTs0oqvDRwei8pzejS1Z8NZ1gSpztdCOIFYQCqFHMkni5zNuWviUy7UOxFamq
	65INl4flgMjAS1DlT8jwRyLgfrYSEglTbCiUFfpNVkAzEd6VmAcUWt6Z5d2jmVm1KUlmwcJCUIz
	saPDD5oinsU9pWpljlKVHhj2/yctUExNphlXptBsU
X-Received: by 2002:a05:7022:e886:b0:1ac:2f6d:e1c6 with SMTP id a92af1059eb24-1b5568a4f42mr49154497c88.6.1796135677783;
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84738042c88.1.2026.12.01.06.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: shengjiu.wang@gmail.com,
	broonie@kernel.org
Cc: Xiubo.Lee@gmail.com,
	festevam@gmail.com,
	nicoleotsuka@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
Date: Tue,  1 Dec 2026 23:33:57 +0900
Message-ID: <20261201143357.2034973-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
the firmware, and leaves it set when the request fails. The next resume
then returns early without the firmware, and a down-sampling hw_params
reads the NULL firmware_hdr.

A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
Only set runtime_error on suspend callback failures"), so this now
happens on an i.MX8MP board without the firmware file. The KernelCI
kselftest-alsa runs on imx8mp-evk hit it in pcm-test:

  Internal error: Oops: 0000000096000004 [#1]  SMP
  pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
  Call trace:
   fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
   fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]

Set the flag only once the firmware is loaded and the coefficients are
written, so a failed resume is tried again in full.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
lab, for example https://lava.sirena.org.uk/scheduler/job/300907
Each time one open of the EASRC PCM fails with -ENOENT and the next
one crashes in hw_params. With this patch every open fails instead.

Built for arm64. Not tested on hardware.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/fsl/fsl_easrc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b7a429170794f..1765e46ba5a47 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 	scoped_guard(spinlock_irqsave, &easrc->lock) {
 		if (easrc_priv->firmware_loaded)
 			return 0;
-		easrc_priv->firmware_loaded = 1;
 	}
 
 	ret = fsl_easrc_get_firmware(easrc);
@@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 			goto disable_mem_clk;
 	}
 
+	scoped_guard(spinlock_irqsave, &easrc->lock)
+		easrc_priv->firmware_loaded = 1;
+
 	return 0;
 disable_mem_clk:
 	clk_disable_unprepare(easrc->mem_clk);
-- 
2.43.0

