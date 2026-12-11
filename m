Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989609;
	b=xrriOUMdrtT/s8NEtyqFGqF2uinNbQ1IUYc8yk7Ep1P70SP33HKH86ZGntYBG8k3d6eI
	 p/Bm3Ul/N04BCD6fPMqM8kTncQ2P9k4v8EB9fzUZLCw/ZM6O/6+PP0xaCUFe9gN7Szpjz
	 +UC5bk3GmL/cEJZAsV3tGYp5HjXXMjCSEXLxbJ4Qt4n5HX8usXCS9y5Wy1aQ8OKIqptiG
	 zwP30AxC7R+eZ95Nsg/8jSoB/s7a/2K/0Ge2kE0Yy3q1cJ/cdOAXqAv0zTm6gEu/79Wnk
	 g4qyKgKi50BjOK5q58VGsRatKLas1CqZtDVPBNmnTVre0WppeuFXpx83daPLqdT6yeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	b=ORd5YUP7X+CTqt2nYyesSCHjcjSsMHbmsEKm6ANN7umKUj9X+0qI19Aq1iAZQ7reGEHi
	 QdW3YbZY2FhjtBM4uKnEzQ6w6Rmw9QbrfvXv8JotGAoQgC8EQHxSRCYWfnkJim68q/J6q
	 R4HeH+sT2awXPLpMc3It+ZtRh5xDdCb+ncGrOQSRiOKogm/gl+S5CdpEgqUWhdNnMaDWG
	 nK6TpUpExHxOq9rhYLAydM51MSr5/eAY0GYdE4opuFS6D0AOi5DYkbmwAFyyvCvqRu6j6
	 Ld/7Z7SHUsVBI6FPLoZbN7l+XVEZPr0++N741OjOpT0tDaHEv07AzmotRppy5biD94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiQ9qMgv;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0C4606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiQ9qMgv
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso4450405ad.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989608; x=1797594408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=UiQ9qMgvOoahi08P6uqP9z4Yl9qBMBSGaEhOfglgUlVXjASCjjIX0BsXZ4Rr9LdrHJ
         v/n4NDyiVd9Qt+0u5unPMEIYW9S+mynF42gIfmBALG0DOzmiizEis6HozXQrZUAS8Spj
         efZ3SnIdMutCIYSw2w0JgQoNrfCIdgPuMlXDbVyOLInkaxfmyNQPjI88gPkrdMY6N5Iy
         oLlDnJdTzuBejsUWkoHWKHmosWvaJovAwWg7JxK7XAPxgqKxNQRmy+vHHV0Y5z+ugiI/
         FMH6jEEIysahhMOpUKM2oRL03YSH3l8/uqV66F7Y+oMPMddgwq+4p5GadeRMzwVpambU
         ihXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989608; x=1797594408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=s7JwcBFG9vBdMK6t1Sm7lwTiE0bXWSj5B+gFiZzcljrAFN4tUXZsq+GCTRbyKcMvEq
         PC4y4PPvIBYq7Nmse01e9Bt0FRxYNWTYO2fHzUDUxBuF2dIR+EVsvku0vzdxw3FvAYi1
         fmH0I+8xS0qXrLi66UU8EHog4jFCIgDBSFQXbXr19C+GPLOwBsq7DgejW7Os4VrLXj26
         qPBPM2yJ6pT0qb3KmBblt6hyq4p38tWnIP2XOSHxJmK5dbisTBv4PkFwiBYbEuN6qKch
         zKvhM0EoaZ8EP5dUdkOZFVeWXKrXV1lIxibB+U15KzE47enrqVqUl+rlodVpEUTWwlnP
         urow==
X-Forwarded-Encrypted: i=1; AL+hErHx7y6aAaLal3teAROonh7c5vD6gnbV4TFfernd6JmsrJcGBW7d64NQTq7kK2Ts9NYHReU62pfY/EegrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBBWf9MslywpMUzc0oUj/ueAdJxrVJMVT11ak/DbJPiuZagdws
	Wn5bZBrgbyHBpIcsMhxmABuUqKbX7awW5tn2bqwmA635/DKNMyMT+RMn
X-Gm-Gg: AZFdTZcWty8CzlcmscmHWusJSe7HOq1YU6V+uAHng8AnuAQnlL7tMRH0+aVaJHQpovh
	L/FQnzVVtc49GYcepEn+BxMlwTD2/q6xEGy8o0EcA0VhFLlqmwp7ZGIqyisoMNFF8JAu1hwDbg4
	n3Br53AzjB6wtKxWajl5KOSUFd/Y+tfMx6R2GdMmywW9X+9UfRBBLA4FRXGgUFI5KTpsLQdtPtg
	kLCkjv5+I0L761LKxDQMb1WWXEfjYKdE0jVsl9zON8Dq0/VHSiMZXChQah6+ikBPMJ7MwzYJ86Q
	1F3i5853ApCl39sW7yl7v+N1T619GYUMzXXVRX97Ca8w+xrThuppnitjn8S+lvYI19wWU4rF1kY
	WJVn57xBKPUAwwR1C6lTzRZ+36Nl1oXsnaqeKw/yRKr5Sx0iMV9yUGd5QiER1eVFpgVWlPU/BMX
	vAPc6c1J3ouZLF+yeU3cTQMHMnpjROPbIRvZPZuz6ZwjxSP5BiN5ih9lmD/pu3OpUpVNV0vqREt
	kBOdFYlNyRnFOKGyc/pEKUnexTpsbk/7MnwxJvKS6BQIJIEUvACfGu69DcqW7QHLbCPdMJ7uOjI
	SVpnO4zzZzAVZsQ31S77lmnwcG6aiF7TlyMHMHSEEQryRcCkQYQxN+6oaMq03MxEwa+C/S61IRP
	frvzChUhkeNAEk41oVh2g/qKoSR1tJiaOqEE1emdGoxxE
X-Received: by 2002:a17:903:3c63:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f47bc38863mr23737465ad.21.1796989607788;
        Fri, 11 Dec 2026 03:46:47 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:47 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 2/5] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Fri, 11 Dec 2026 18:45:59 +0700
Message-ID: <20261211114602.787526-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, the clocks enabled by the manual call to
fsl_micfil_runtime_resume() must be disabled by calling
fsl_micfil_runtime_suspend() manually if probe fails.

However, if registering the PCM or the component fails, the error
path jumps to the wrong label (err_pm_disable) and skip this step.

Jump to err_pm_get_sync instead.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 00711900b2c1..976cac4ba383 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1665,7 +1665,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1675,7 +1675,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	return ret;
-- 
2.43.0

