Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823416;
	b=W05uqBR165QfaVdBvUuU7gRK1+exk9eZE91ZLMlnnnwM5tKqAnAoxGCgI4h/L3SvzUJR
	 ucUGTa+RvOngY3l6xLbGbRp5PKwy2e5FoeRAPU0cbZKycPhcvgB/2nQfjOgtpv6TiIsz8
	 xdN5kcNNw4fzbDIz5ySh2mo8Cmy2V2b1EA/tg2BLxr/gLmm62xzjARwwhwJvosB+3uusw
	 5H6V6VScDWApaMfmY6VB8X30Sfpvp8goKHkQZYdeqhXYCwJ7HHyC9k49my8dpkW+61fC3
	 oDxBi7GPDacMfSEbIoUvkcbdRqWcsbmPlXbKLxlXnEWE05Nrq0m3BWbQ7Jn6Xro9neA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=wHHPfc3XiM3FuoubnlVCGXbZ46GkHcYT2yN1JF+8/d1YK50gyh3srWNP0fDYRC8HR3pb
	 L7EKy6DbZe2v7K2KAMqTTd8tX3mipOvBMJ+v43SQzpP1hEpTd5Ir202bglTIGx7yl4VSD
	 qmwF1+OBqog3rnvIdemwxUdeNmOsFHPKGqhZUHxv1QZgQcUiqPPegE1BFE1zMzHQtOQgJ
	 f2o2CfP9etgefHQSelgcKbYPHg5Qs6EL38XkU3BOWqbws4grnvhSKbS1IMqrHWl6h+zgx
	 YT2dGDHWmCEuW/FGNNs+gPdaUERTYtehNhVNTnBRB7WYHQMDOVTbPVWUJek6Bssr0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgDnLc8q;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46387606A688
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46387606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgDnLc8q
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so1348124eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823415; x=1797428215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=IgDnLc8qysY4F8ZwfEz4T578XHptRqXp3fvaksvmj02OVh7IWTiT6ZGYtkcBOV8O9c
         wAqY8XsWFKf76U/3cFEGe5+/2fR5gDS+Rewmr2gflW9U91ERQ6e59iz0d+4KhE5cKnYG
         wb0AdZfcuLrBRiePrpsMnx0XAhoOYgkcX0TCX2YPhpX+rMcx3vG3jeVgd2wd0l9akCFj
         4QPeLVbECyXoQwRwzoKNhyfTs0fop8CKsSjCoeWi+mBpBO+JrSH8eQieF+CTeZ5xIDZ7
         /f1UxxUqDm0veeQlgkUO4E5ClOUX9/f7EuW042fXazVzDKC0ZAHpACKqUuEODH6nxa99
         spsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823415; x=1797428215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=0K2VFDvQbMzn4rcGwmnobLBOY/eCJMqnQSV5In+cfIiBkD2/u8xWAVZ6Ae9wsGtvJX
         wX7SHCmwEP78f03LynrMy7I0c+hOZQ/27vVCq5IaBcDZyLEAmS4Ks/fAB83DhuVNmeWE
         3g60Klta8coglZlKmOovpHczQHom8cPgwh/16gG+JkyX4LPXH/HQDRm2+SXFRgey9MdM
         glNJ3dgxfUsAOHGqq94LAB0+Uj5iemcwi2V25gv1OVsQlwu4gIIEgrLw/gdExdDxaRle
         5xd4qYu+jfQHsdhbjfQ0tt8Xbr6QcTg6tA6QRBQrxVfBNlrOyC9YjU5TzX3uOxVmQ88B
         99eQ==
X-Forwarded-Encrypted: i=1; AL+hErGoTcDmwZvFZH0YMXNK6aSkbGotYBTZPqn4eJLK2wKERCJvUNESCklVXs3hF/rJEg8xMdDyjgc6VCAViw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHs5nvjF3wy4UVUYCtrxmMzKLsN8F6zNfmSY5IenROsqBzOl6tL
	Daw0efxwTxBxiW3mWOtlvTHzfYZvZdWlg7bkxXW/T3+lzKH+1TFNosud
X-Gm-Gg: AZFdTZcR9zsWSrJeLtOr9glCsaWPraC7mI5GE9+kUSnuHKqXlcFWErefDOh4WQ2kOwM
	zyl7FTKpVfR8262QK7lZYKUbgBydlArWTJGtD2iXTlH5p5JxFIEq6tpVh1eQXFbdJxOT//i7IB4
	Ahb++Tt9WU6Yv9i5GHxt3VIXWNcvh5f1lmxG6uI2o6U6rfJomyNpdLTY4OCu/1kEtPoBQ55WCI/
	iDOhq6NDFZ7F3gGIu65LD2+NddP6qM7yXvqVP4/+gsVYRFZrV1m9famQK7+mVjbTqTa5PsdUSiy
	iZG52V8GBvlGOAfWeWjO9aC3akm4HcdRcCT+3j+Bi4KaN71cvGtBnCnKo7crIW7PSHjkPQDMrib
	y+TdqYtlg0PN9kMJD+BW2onZnSIgHpZ9yr0dz6LppXC5P/5cVbULe1nghB1pOMGCGpQqHLmpkMz
	j+m5VXGJb6HCxdEcS0uiOjS1ahzMukzl6N+8Y5Uajw4+JkS05qz0eXW8EtCU2jsvlJ58dyTQnSa
	WDXvsyoF3db1uHiS0wBK7ajeS1xmplUAOJ3bT1QjKm9VeISkrEKGOwSfKvfkHi6kcENRvmvEOq0
	LzvxH/8eHrlmVrN0OlnjJPqLswtPlw0tm6J7j//XU/L1DtD4cg/Y7ID9YZ6KAqWwVAnTZLNnTGK
	92rIPq8Bf2V3Zy0u2pEcE0HNo+Gslqc8lmTFvaBqL408KZA0CA2J2SAX1B6gtaES0a4VPr8v3tO
	eF
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389bc39c3d3mr2705857eec.33.1796823415415;
        Wed, 09 Dec 2026 05:36:55 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:55 -0800 (PST)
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
Subject: [PATCH v4 02/10] ASoC: amd: ps: Simplify component registration
Date: Wed,  9 Dec 2026 20:36:11 +0700
Message-Id: <20261209133619.1215-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 13 +++----------
 sound/soc/amd/ps/ps-sdw-dma.c | 12 +++---------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 6e2e08c097a0..bb5e79c6f519 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -397,16 +397,9 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_pdm_component,
-						 &acp63_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_pdm_component,
+					       &acp63_pdm_dai_driver, 1);
 }
 
 static int acp63_pdm_resume(struct device *dev)
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6b78b2d49b12..94f5264d5c89 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -681,15 +681,9 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_sdw_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
-		return status;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_sdw_component,
+					       NULL, 0);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
-- 
2.43.0

