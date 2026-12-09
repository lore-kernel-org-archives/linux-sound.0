Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823563;
	b=yG3p3wFCO2yCg8mrwzdmGB27WQV2I6qjDwB39QM+BTXRZAcU62V9iOIOusJc3BfYL7ep
	 qYTAGSfm3+20aHOCFJlp/Coml3JP32pykLoXQcaChDLPdvEWCRTuzm3eY7UlSkSONvrVS
	 BQkqLLWZHZ1XVuSgXwgGycs0cHVV/OjpTrt6wo8hW9ndzWcukGmYY1tmshaMyfEBSWPbo
	 41inNLemuB/E6iPIqsHfd+wHdQPZYoR33XMy7hj5DSxexsagHgvSXo1+TJUxr05RxpPjo
	 8k5doRC15FCrjS2SBvuZ2rCnKotPaZGInjWGVxUA2P+bAcEk0YwHTZ277lGPCeI+Lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	b=zeLTeltT8QYPUw06PJ1gzo5pUcuJbR3+PUB56TJrDh0JYE5NJf3Ts9uImnTJYTXWW2f0
	 fr6qf96gYKmxl5dA0tQePLvL3lzZSq1Y3GIvXIh7ufDexKkOz/FWIARScXekJucV7PhNx
	 E0xZ8wlyOMx/uwU2vut9t96RYJO77sglHWRGgMOuJGT9alDSlZmxaSSCHPeWF4pV4U2v8
	 6YyD/OyBdLvttMmOP2pzyj0Qxm137EbxKj4f6AJeNqBkxgaqUEiEMpaj2rbauXsNyxiSP
	 FG5I8f58Tire/dh3oFdH31VdKSpk/TxhH1yd42hx/rVElomK4CXLtGXaw63/lI02GvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w//Liz7C";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70A1606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w//Liz7C
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389b2887035so1041950eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823562; x=1797428362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=w//Liz7Ce1+dop17FMre2fnnrHz684ii/uDAvIKuSN6/LU6NDmzmjDhNf9regTN750
         IhDZF0XBYiSHf3FzCixedv5JDTavfK8nqzf5/HMTQEhPjI61fFkp+4C9RrjiIE3yAJ82
         2lfzyU/HhSL8tQcMp9qXFmzQ82c7+2gzeilXCbb3Zn9BZNXlkpXn117lxU4vfg4YIsIS
         p/0e15zGxbfW0maOHBvC3T1eyYN2DG+u7yfU9THtqB3/TwqeZgITstOJ7h2lUJ37YxM7
         sDNgavWOmUsVBJG/+fS112ISKoqn8EkcpoDHoU6dJvoUxyOwr2jD6hbMzhpVBirakCPD
         S4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823562; x=1797428362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=Tr0dO3rK8IYnv7FdHvqz6989OG82eTtzP6fZF+kb7kGgXwPj6ORLnYYq6aLS/Mc9vs
         4eclPobUdpQGSx4tRAdUJW9tAkdrK3xvesNqeBoxAberXaO5c7Vqm77duC9dBHQKedZV
         05iWeXU8Lhm8jIlFbjhTUVthA0UnSMRhRk10BsoGR60v/U//V1aZ7/rHoOBF2oErnMrh
         PRyLrhA/RUpqgvh4vpVlKFQQZDFRZDtzH+ABFbZlZUzTWEYSBtPiwXubDyIruxHHu9Bl
         2HeIBeBSGot4ZMHlIB6o8Mp0MgYWo2XxGNf99QNxW35+sIUiDQc7vN0s4x+sQJv+l/2V
         rRIg==
X-Forwarded-Encrypted: i=1; AL+hErGmh8N/1Bcd0TDTDRijotAIOsGQVipRBsJYJTbGXXo+QLePIA7NPZHPI08LmKLVfb0jmHo7Mq8BW3FcUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6jC/l52cL2dqqD5gImZ5ZmCRD9sKokZtoIBruTha8F5lCCLYZ
	c08jd5ZANqNcBbp82OFyopQHJRkXtXtPnEIkp8ubsIzCTLbHInjstng3
X-Gm-Gg: AZFdTZdXUAWPdPqL1mG4doFZCSfgqh45rWI0NtrHjw+WZSiAXeDaCZ0qK/qUHzwMm2Q
	d8f6oInnmq9CBpuaZOG4AadsESwa2eCUfcFzF+kRtoPG/+ofRudQ2bX/z2eHSSdzIM3npnJUspf
	DTwuF/O0NOynRdGJMYmaIkeIKsXHHQCW+NH05z3qGNyYnj/ahK05EvJGNI8wQ0vWQlNE0PTrXQe
	hWX7iDkdqVpjrXNjASBMxSAiqoZiIcE7qDXVVCd1LE8e18qdA8QTUZP5ocYwDXd1m1Ew8GPE48Q
	SeM+bl4GgMdJIc168uAF9C1NgTsgOkTJ5+1asBPRiuoZQYngIW4N7hhuTypkf42zt1+3cgQ4QAE
	tmlt6GEXwgLDbmqGJT3q+OJllAG7zXlWbtte/LGgyj59abojJCsc9VJ1QYs33V+n4OiuhCuKzOw
	bF1K+K/FEycdB0bkK+VnKUjp5YoRTMMzjZctngnr4U33eXd5R/6sFvJQ6d5ib1A6QevTj9N2AFz
	lRNjfQ6Tuz3c+K32kZRDILB85FgTePTFstXHvWSlikfQI30K7K2aRtAFNF48IkWh/Ik7l7WjQEF
	fNQgeCvucFabkVhExCbdm3x50UgJ26FE9y+fgKzZoFzOFKRMLs277u6vSC9BG7QryrOP/xWQlLF
	NQPa8vdecMDceY1UMYnhKT6uJJ5AQ5QEUZWi5us/Ctp/EyfyjOnAEYfMsLqhXliwJgk91EnxZi6
	6E
X-Received: by 2002:a05:7300:c9a:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389c2f3b45cmr2212700eec.7.1796823562018;
        Wed, 09 Dec 2026 05:39:22 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:21 -0800 (PST)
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
Subject: [PATCH v3 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Wed,  9 Dec 2026 20:38:48 +0700
Message-Id: <20261209133851.1244-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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
fsl_micfil_runtime_resume() in probe are never disabled, because
fsl_micfil_remove() only calls pm_runtime_disable().

Call fsl_micfil_runtime_suspend() on remove if the device is not
already suspended.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..e5eec68d0d91 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1692,6 +1692,8 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 static void fsl_micfil_remove(struct platform_device *pdev)
 {
 	pm_runtime_disable(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		fsl_micfil_runtime_suspend(&pdev->dev);
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
-- 
2.43.0

