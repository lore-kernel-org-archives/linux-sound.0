Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728357;
	b=G1hKpQBKg/rLGuaGBaN8JhmoDMYeJq7quk2ZXFzmkc3TqJSyy8RF8Fm3W+LpG/DDEyys
	 5cw/ypegHWOIXl4K6QJd7x+uticqFJFAqofAXw/PgQz4EzogFJP9CNiBoESCNzP0vnwEF
	 RzrGKYwDw8SVUOW19SKTiUwDQ3Vu77dF/2kwt3CZCVSvfw+NRsDyC1Gof4XjKKpN1gkYP
	 /VA9euuCBGN3opcB5XCtJDTg9lWG65v0m7FY7bpn9keYBxVlFbTiwfzYb5VqwoXGEOsEU
	 JurXXo/lz9cKZEsaYQgXhlq0uxbt1gWsUYIF0Xz42+9h6fDMyMho3oy8C/EFK6os3AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	b=gdEqK8R7qtN99Sjwk2SUTRPqCUHtrdD2hwvPBvRlj4d0lq4tvqR6LebNMtLlXM30BcLl
	 A7vN6+DJNy3enoEb+pz93wE/T7WgdyBh3V7DkrjGVtD2Iikq+WAhvIPsrFl4sDJmJ5jC/
	 C56curRRzsKC3aiHS1qDi9u2+uLl4EePtQ8IhRe3ppKmT6O1Q4rHzBkCyj+crRLihcpd7
	 yg+kI1CAaJScscXb5dhq8FRT7yRZUEQ3YV3Qexa5M4fuIY3Q6Q158DDhdlRDgp8bB6YC5
	 SvLR71nhr+fNugMP6QDSByUb1zfnRzCVg6fzcuivj4+XoojicB/zvb9Z2ABwTV5UNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y2AV/v0k";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4B6606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2AV/v0k
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so2073887a91.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728356; x=1797333156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=Y2AV/v0kWLOyDMbQuh9sWHN4ULA6N0Z7K1IvgSKsrRG9kkvz+PIUZrycEP9augLmoG
         lQC3F1jLLWErVPDOupxEchnOPWFixvnASMGG2wp8v/3aDgXPozy9qmE237fCN6dFXet/
         Y1cTZlxfHae30oT+8ZoTNFXr0MJrt98OCZX+7JEBB4guWItma4I2vjfSj0JJnZks2lMz
         fcpNo83o2St3pB9EJLWovw2/isgViwc5nM4YerqxQGA2o9BR7O8i9n/QqMXoAjvkDryu
         2/B5HC4cnM+oBfdUvqW4PQISrJ6JxMIwccKBdXKSb0S4B0PLXdGDXWaN7QAGKEDpW9Zw
         UEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728356; x=1797333156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=VqtlpS0FGFeWclR+i+7vZdjHkHhTr1fg4xLYSxT73GrfI1iYw2v4HVvTqS08tzWL7a
         PKb29PWPU6FqAqb60JInx1oJ09qqUxMiPEOPfE8/OVuNPir++2XIT3XxdX60SydvLYE3
         3pdEFBP1nnk4NE1HXwjxscBhPbJF74Ec5nyEnFA4rjdVJDTymrJVWiQVgTM2lIcTr6Mu
         S8VI8xXmNex2QkrjZvnKzYSC7PGxoFrmDI+19cYCridD+Xhd638bqCQVCUv8phd35IOl
         IcWN1t04HtdlpH01ozkTwKWx79MWb9ka42ZgwwYf1Y/x7WhL8MgJVFpS+Jb4cqtapI5r
         /ljw==
X-Forwarded-Encrypted: i=1; AL+hErGSlvW9S6D6mikcVK/jcK4cRvS2h7x2nBQisfU+Il9/XOLmENCnL/zMpEseMjjbivsHS2XiWKOsr0qwcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAeVlwKT9UAoJOyxobg4K3GvJhgb23PJqGOi9XqsFjcjozHqcx
	beJ3xNWCzbYiWwku0rjB0njp29JryFPv611ChzZZSK5/e1G01t9z8cjd
X-Gm-Gg: AZFdTZfDwnIVHNaZciBWW2U3CSWqTzQqhQ2V8Ad+fSLKZQFci/X9ayG1idgs7eJoJQy
	aPpViQ3A9/FDlX0tFKzLtc4BCIJyqHCwIq6Exl+ysEieES0M+2sdbPMmLmmTgg5ZkYi7FRwpGiR
	wChTwDcIs9hWdjosr8tcqkFLFo4coFQNsNGH4fp5hSWYlV8Y9dYEeKo1FHzkZmV+YFZ9nbT+Bpo
	1I1w0rHJ3l3Z1wvYsGLf+t3BqowKi4s7tqNdrfc1YV8fAiBMLLEW48Q4hs+/PsPwhExBXF+VOQN
	wUMHcNVRuCLyZHbX/T5U5jZ6tQeTwuXEqnj6Kd4CGqMJsvtKq2UP0V1uwguKJN4aeuUnwpyjhjF
	OmFmtQIrsiJdxs3vL+4f5/hDnizLJX5fJKzxgrss5h/XmIZqB3t58snT8dUZYa6y6NyJ2r4EBJa
	+42ThgwF+7pzGnXrIFQZ5ZxIXbQ6fPdfGtm7pB5rJB28blOE/iD0wuf8efRQSPxa0GZOAByjuda
	1qsLPehLy7c8F3kXHRbUDDtiUsBuZEYOz5OKEo4bLrAOkIsgr0RlZaP0YVgdA9UZCLz6gRkQsf2
	qOMfT+czY0jQdSBj9iLX33e58smBwjOiqXahb71aPow3xhqGIiPDhI0sDx4+hESPpa+po1BGBeE
	wICg3uCyganR8pQCuTQG0qEwuv2ygmrtgnw53SDmyIEuoIxjVSJpxcOYg6FJxHRbdPw==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr11642132a91.24.1796728356124;
        Tue, 08 Dec 2026 03:12:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:35 -0800 (PST)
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
Subject: [PATCH v2 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Tue,  8 Dec 2026 18:12:05 +0700
Message-ID: <20261208111208.58926-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

