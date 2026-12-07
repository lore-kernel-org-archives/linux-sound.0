Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643734;
	b=JfghgF/Z+ugNaoUADYDLO10XKH/rZNixjdYEH4yFVvi2YLqBgST9GY5bgNPkJByTj/0l
	 xsSiReEkaIhgPRhjE0ZQSH7SAcRlXN+Ses2qbo12PW9gnsOTcBcfPJYrIz8MT9Gw+M6R3
	 /bCAq5JPFBDHToQfnKNs0OuJjKIHozG6oApOt2ZMOW20yK5tk/MMLglOP+AIglcCa8DWk
	 jhYa13mMlj/nEwppy3XYGl6EZD/XC4bvSsyPtVd+HPDZC100afkVM3RNT7ulpoHk+uxFb
	 n6b7jWfpTdsBGOGuYDu9WAi4Nh1q22Y7AOzmKfz1N0quuEF5XPT1QOyRUsMJoKCYIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
	b=hvKwsqdx/0NPGB0pfhLQ12a2vYi3XRPuwWOW/gw7GOQIGm4XvCIPRxlxnBAEHENShjVi
	 IYDIQpfSpZzaI/O9RGWZ/M0kvC4tDEC+omManV+YZcax2NVDyFerB8OxIrpxcgltN+Aku
	 EU/jpbxa3KyDi431kGx0EF17xYq0EPaEuziUazGs2mgPsxypmnCGLID2O+5OIYzIQm8KH
	 KeRcIRf2IWUoXThJ34AzLaumQTRJtEZ77y9s0sH9y4nA9zPKQ/zhx4ZKOiZI0wmp3Nd9f
	 5yQTNHnU7I0E8ot3FtvSGQwDP5aybU9mZdpWtfbQDiONNug67B3bgCSrJX15eytap2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pa0fIH0K;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D655606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D655606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pa0fIH0K
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03920c477so28084665ad.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643734; x=1797248534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
        b=pa0fIH0K4OlfNehDc0H/p54W1ix+79PY+8XvfOt5qtM2GHr1BF+NjzH5odlVg/wGMk
         FbbOMeaxhATtzRP50RmT8ZUeIdwmFKe7mCqiZJfXKZktjwUlHvoRqlJuHpFhWT0pXOqy
         d//8maRpS1fjiUlugSzN/bwBdRC5h+CmW0s10h7FAgbjmWOa/CHTuFA40ZcfiUGzjMBr
         xa2iXS/4m7cTBLZhV6gqRCnJNhjg84RjM0MVIypWCOlKt5mLxdFwVRYsqv/nhYCkYa3y
         ofryE2VkU0YcjrwIA4c16RkXn6AGCP5SK/R9Ee4iUw5dhFDeCm4Fg82Fx8F559dstKVW
         rejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643734; x=1797248534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
        b=PEOZiqBZbXw3G/UeM7E3OjNwiErTN0FM6n6q8nYkGhFio6xyEJxew+H6O/GRrGUl+W
         hUOOWUTZmOlgE3vjDobVVS28M0UHbzYD81ERF2Fbj2EB68zmuIknup74c3u4yYyEORHq
         3MZWyLY+yMiL+qs6PCBq/zciy9DkczoZRAIKzQvwmsGPfKd3Gqm6UsEJ0hGXRK2S6b6l
         X50SxzsHmVuuEQLRAgBkahvDz4kq9W3YvvQ7vH+0T/ZNOuSPxgu6nR5Kat/R2mWLMNzu
         9m/t2g0dyKufAuh/xDa63kAV5oojISuvSyVvew94mfWhUlg7xQXs/9idQoOGNaIwQ3+E
         BSCg==
X-Forwarded-Encrypted: i=1; AL+hErGi9K6IfYwvCJzHA8QGdbeVSGXbKm3+uMxsjDYmSNkQV7TcqLOD/u6WvkBjmL9DCpLwa/VnkItcXDtIVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0YnBCV9ZH8uzO8LLFJGY/QBecvQ4mv0T7Qz24VIh+Bzp2Lwtl
	3wNHTp4SL2DzFCbbYEJ3ksq04JXSTovj1+EH9vmHiWMfB+pWdW3zTq+q
X-Gm-Gg: AZFdTZcnpDR2H0tO2N9Jkev5zom9IREHniJ/XclbmgcxrmUNDrEML3Jk6HsJrM9h4Dc
	oCACTbxB+SWYky+5onrSOOlJ+ShLLDTVCyWZPT5zg/ZlhLI3g7jM6GnsyIx2WfPWjYU0UuyLYCX
	5vpDFNYgN7dw7T5Eo2yJkS8SVVVmpiDAAHy/HEGh1RPJvJJNF8FNXMaNizmQiMdY3mJRwuWNFbx
	rtc9mlnRgN+PaUKEZgTDHchGhpz+gprNitnEtRZF2c21WZUvy8QpQO9CU8I7bqAImXYuavfFrc9
	OAT3QCY3npFQ8GRDWfSw/qFAlJ/BKtZQYDCtP28e5yy1SCZeXZ1pEZNwZcTUl4pREOn4ywBqwR5
	FsmYQ7KhSs0eB0G8nO2/LsgXGWL0ohEuuLYzTxaiG4kTF90Uy6n02Xgjjj5BY5e6zJ2ms5PNI2O
	0IDH6mJDCY2CxIcX4zX9b6RXWXM/q0RpZucnnAUPh/PcR+zPauDGplDdPqC1XO/ySEZ7iNAJtSq
	ri6ztY9dUldhkiELsE/Z2JZPFjEuDiqc8BJFWVcwbho/L9Ux125+FmAD6WLmBnuEpkJG9PS5vhR
	rUCTA1Kb+aLlWfdjAKFH7rh1PHmGDefYmsh8E+1Gk3fIuQBPhpJ1fwbgPdRUtJAf9dmrQOQsRr5
	Uc27JOZIQbTWlE2Wr2IMjzuSpzDwn6qC1TQN91GOW3Zux
X-Received: by 2002:a17:903:3c70:b0:2f0:4df4:8985 with SMTP id d9443c01a7336-2f1ba1d99e4mr101953695ad.42.1796643733682;
        Mon, 07 Dec 2026 03:42:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:13 -0800 (PST)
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
Subject: [PATCH 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Mon,  7 Dec 2026 18:41:39 +0700
Message-ID: <20261207114143.491580-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

Fixes: 17955aba7877 ("ASoC: fsl_micfil: Fix error handler with pm_runtime_enable")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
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

