Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903354;
	b=WmqYJulGir0z6BApJKFYQ2LpFy21KFLiJPtF59k/Oui6/GuQmaZGrrbYKw8DX3acPbKM
	 g02ytOz18pjQNuzjMvay0o35QUIcFRRpi0E0Xbf9Yfshcpqv3/uBSIUyYYa7Unw/hcXLp
	 dv6Kzrq+hZhuSfwuIkMuBy2ybPO/rT3udB2AYSTp+PX3ZNiSs9qcQ2y++7JRRjDz4Iqk7
	 K8PUC2KpI8phLE4Eycs57Hr5o4yIRYDZGIQcoQSfEWA/lF0bFA+5O2HKRwbaZR+2CIf3y
	 42ocJ1CwEu94Y7Ywx7DNU3dPLv/XbRTVMacWl7/ibvPMnLgYAm2wAKR3WcvxSQZ8i0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
	b=wL3TzZdDw7oThHLtmCkCN+Nii11Jba1QOe1anyz2Em+AntqgT7c+8W82KIVzGJaBfk5V
	 tQt3IBvPo6zwK6j9sUcjqRsCuJz/8QngYdBPfDykD0X0Dc4ewln770jDYtQtA4twSjywb
	 l9wVhKEroBo+oc4GbchfZXdurHD5jOwCZ067duVW/a2/i6VrL5+EJCGVvUopK/3gmqtkH
	 uwGvoO9dCoIjHTpkPT17USVFEgfz/rqjieRHVJZY+KyjW0+s998MSYdBLDPlQQx47Ycc7
	 +1ObtxTV4AZidp9o4j+rXVi3Hcbp6oyx1JgDtND6UkINeUfepQd0eZk2/70CZpp2txg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWzDXJ86;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35011606A32D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35011606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWzDXJ86
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so14105915ad.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903353; x=1797508153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
        b=QWzDXJ86SaWI3nr7U+rBouw/c5x33IeTzJPEisegBl146sj64h22eCDZOlI4gi7pH/
         +TrQLT+lcKmLGPkS45BYmkhbor8oI3Za6/U7u57W9Nf8oJZ6DvsprB9NI2nvFJI9UfbS
         xJ0/fOCEFcbAhcOmdkuAsWG6JnuwwVlffi/K50Zm1K3ht2iaPKbMawzWcBvugbKQmEU8
         QJdBfjPHJOkFX1/0NrVS10MLj9DgY8x+BMbX/7tDJrmZZPBmzQ0ZOZs6Vc8y1hsC5y7R
         LuWEsUUTHH7ok4cGHPuGUVbstJbzQecOTwsVYLeg3rGNl2Ycya+NUo9Tu+gERcLzKux9
         bw7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903353; x=1797508153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
        b=XfatgHhSJzU/MKMzbor9IaltSo7ESUvx2rdKeu9Ly23d40ArM7jDlcFBZnli/3refF
         QDVRm14Vh0k84u/F0SbKYvT/Nj09pKDAPOMik4glVt5YtG4spwN9+NReQPI5ewKAzBvk
         ioKC5O4TrQ3XH7D4Rm1m8xE8OpNRmQQBHmB+jUEB2nC/orxiSf7uHzVxxXO0LAKN7erO
         4eAUqdH5HfAMVtUZ+PrAOqPzTAesmu/JegiJJsP4eUFl5sddMuVPhUj5WxFUTw91KB/m
         d1XPhW7UX5eFdmLSFPcLzMDFhAPVqIVC57on4y4EcIHi/O0y6ks28rp2dcS0HX/U9cGb
         jmSg==
X-Forwarded-Encrypted: i=1; AL+hErEp6YlFJzSrtVMew6gOCT9BORUSWtXNrNfPUpYu8vxsR6JQWVTHAn7mg9s3JQLA+Xccky0qrenEjOIIkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uELH2sFaPaaF3/AAGzuWDO8RkKiAzPbmkmS/QKSMi+7gUjgUNZc
	4SGF9pmjkZZptZl6hlyLvDt8WdvfanlHa0ui5xhc4z544IIRFb61LZXq
X-Gm-Gg: AZFdTZcKdtzf61sE11xVYl8cIePcPi00HFU4mfVG0jdMuf98SpLKBK4gYbUW7F2mMxM
	rZKbCbQ6nfAQmkkvNDSsLVf80sM6XGXRsQP3vhsTYEaBFjn10k2IahNjuEesbzpXGge6woWdTEo
	WLPZzODxosPFPAcNSNdG99E2/R4uSZm2Oh4EG9N9lSJHAZ2PO4o8GPn2X/VWCVBZmKzHfy/DNDf
	XBE9M8z3ytR+i4Az5MzVfwlkPMC/YgfPfsXsVUy0j7GmUoKjuQbxhBTLsw0SwPiMT0oBnHqui7I
	g33O3c/UtjyE7HIxa/20RbY2RO622dhgd49fFI0S/lNImPNVYO6GDwD0SiEV86F25R5D3+Nppq7
	QA/xfX2TmsNZAB6c2f9+79Uxuoh2blDwSlZDlF4AmtuD/iVPM9IaZB3bkUXZ/5jOzzNQkZqPcLY
	cSS+iWZp61q6Bqcqtz6tpIjrifnRVHU1MxUoNWOqQY7JWYtKvLwRvuKyDUFZc+BoL1tCi6O5KN+
	wuTphlyUvhBh3f2JkxmhKCmmZGr/nmA/Fid6fdn+uxT8VqgPBsCiJXGaxvK18MxwnRMrraKCC+a
	X8qYx0ln8nxTasre+IECrvRo21+4koC4MYVXSnJ0+oMTUK1U33NmtLEEeS38z8uqXpxOR5OwgEN
	9JBCLQHtwq+tUmK3gVk7ypq36cr2N/PIod4xoVQXiaBc3YZ9XL7eVk/TdK/ug199zxw==
X-Received: by 2002:a17:902:f641:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f42c56a354mr54700775ad.54.1796903353593;
        Thu, 10 Dec 2026 03:49:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:13 -0800 (PST)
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
Subject: [PATCH v5 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:48:04 +0700
Message-ID: <20261210114805.355101-10-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Enable runtime PM before registering components.

 sound/soc/amd/yc/acp6x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..99977b44bc9e 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -381,6 +381,15 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp6x_pdm_component,
 						 &acp6x_pdm_dai_driver, 1);
@@ -389,17 +398,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +448,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

