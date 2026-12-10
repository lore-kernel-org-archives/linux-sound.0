Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903333;
	b=rgU32U2jq8jF9t+r44fBqzW3UZP2WHHYVGftO7B9YCy+TWBUyCz3Z0uzGgcGo0BEEXRc
	 rEnGmIT/nGotRKWP1n48vh0KOvtAPn+lyXqsovZrdUu7ekuzR82Glb944l3NZYTypkPHV
	 oMQhAr1P4GrxFcq6Ug3yz0zKRwTE8fsCsEgycqdaHfVDmDwtwTwkwSGE4/rY+vHgogFin
	 vB51pcWwClRc1UJ3RiEZNumEtJQnms4rpBCoh/QkB2+mgU9+5DBD8ylj2QJRvtmKICQas
	 jm61VyXjYM49RbkwvasOZ1mlaBlqmSQh8ubqfcg6BGdYQ+l/0Vdn3d18n8v3urbGqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
	b=3h8rSTL/0mFfd8N2sWM/4z14MUKXgTTbJ/YvqBCfsjUCBkTf+tT7ElbqRRQGmb2tLK9f
	 i1QufY/s+2giILpokVw2XSbA2sIU2U7E8lWgWhtAUFUJoFedeq2h2+7DwVuZIOPtHQ5jT
	 n66Clw1F1T6m2OjN3yptmi9IQN9fNepzo0gro9X6Y/fz/9O0Qv2VmdyGC3T2RneJ4nXdb
	 ORcthyihA6qehs5CV1yYTpimHfbvv2rmKegW1zLdpei7g6m45GOVH1PHnFqmADu7fcOgR
	 ysRdTC/ElO/mxeKJiAxoRGGeIKB2fZ2qm76mBkxzxtC07/66nWHcQj9tjWyFHH5BIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW+8w7WK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FB8606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FB8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW+8w7WK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so14104225ad.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903333; x=1797508133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
        b=gW+8w7WK/06iXGd/jWHivoFIrVL1r8EPDnw8eKxKr9b/HNEzSEqTPDGY5oUyNkcaqr
         CMpfU/TtvfF93ykadrJAc073+o6q+b4ZQ/KabHPJcBDHWxJKNRfYLuULSKuy7/bwuvlR
         X0HTv7Zfj1E4GHAzfccn6AE5FGBJ6m8jx4Eq9bjeS0qlDGHYR5ZzG5FIeir+j55uNmMB
         RuQqjcRVDbFM71dG0klVmIG3oehxpPnjm4NrMtDF66VZY2ewvf6JtqFIC7h4j5NJJBZv
         tqFbKCDy1MmhJCNN+1cCIZo9FXeTs5SnHkUjiE4+fcjcVxTDEDfupURTRU88JuPVi4ci
         Tyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903333; x=1797508133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
        b=s7PFO4MdXbprwyWzoNZYMEmyiWZ14m7IimoydzTpGI88NGUCiA6pUpsc8k3swiNWE8
         lTjvbxDGMrMeY5/s2tNqEsXedBY5JEuzcSuwiFw22YWG9FH4fJs2mli5O1WfbWYghLh2
         sjzN8rdxchx3LTRvDPYA54D/JeuI/ldevrepah/FLrYI9b62T6c5fo4e3aGVch/b7x8S
         2hOnXkBkh3Ho1bCNzdKNHzQFMVvMRaXbbno0UISJEr4gMGK2q+P4r4FfgM00/vNoyw/C
         fHj5tBUdEeo1mKM4yhVdZgedxXSGcwBK6477b4cT3LLahHfwUEb4kdYSbymfKerIMsBe
         5rKQ==
X-Forwarded-Encrypted: i=1; AL+hErGYmWLuFLYYw6NIk/nZaVLNnhM5qX5qNFRwkWsKnjcUYgwi4qqsDrjYbWOR1qtvoH12cX+cYvhmxwr+ZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH80BvBchw+B+hOZt93bJLyCf2rLFTMHxMhHkbe2jkRi8NY6EZf
	Z955Hqr/Y3rDY/cbIC6vTE5IdwggtiOhOg+XQT/veEZHf5yu9eD7Eh9V
X-Gm-Gg: AZFdTZfULae2pMljBLAbvquspUFMDFdvvcWajR57ISElYi7H/quS+3ZAo7B5w3RSqaZ
	jCYq/X2PKytUaNsbs1NmMxSxARCnp/Vsf5pRifwllBdq/62wkfbSCejLgYwfDaD00pNtdtI94rk
	w4ie11JWmTehZmojY/1F31UX6LHrfDEwjS+eopZjH8DNx3kOXVzEu8ahBjhzsL52akrdZWHz3wD
	MoXY5oNwQ0nqUD8GmuNoc/WtNSl57SPT2E8P1+RlnolC7PtbJ6bJHR6zGuWiaMH/J8Lh4+7cCYj
	9qx+7jIZ3l46FW6bsieGbA2jbX3SMevBNjNW9JlrFyXjngOtw8/jIsm9l8w4j8JD4RQHk20gV2x
	v8KBteumC4vQPppxNSQ1x4z7+MmLS1QAtm2GW+S3bF7EhI6SijsiIdAh4DIx1jeLfizP/7wuF2a
	eUJxMEW+y5wO8mjU27XbCM9ZLJrNOjbc8+K/8FU4SOYMIyjo0Li2tY2V3DWj71rPq65dM4789F8
	CSIN7yq3YXSANMqQVEESCY/rpPL2ZxzXSswug+R91imrLDqt2fg8E4KHfwJCwMc016V9JGX+3/a
	6FX5UzLbluuE3SnaBkZyXj3OVEB+hIYlaq/8epNpzCrMYh9wJh/V6EWIMzMjd/ruoeK1k+bTHPe
	PbJZDxUJrz+gnkYwfzTtGz6lPPU2QtxtwS76k3qa6JBq9
X-Received: by 2002:a17:902:e741:b0:2f0:a814:80a2 with SMTP id d9443c01a7336-2f42c550c51mr58110305ad.47.1796903332552;
        Thu, 10 Dec 2026 03:48:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:52 -0800 (PST)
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
Subject: [PATCH v5 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:48:00 +0700
Message-ID: <20261210114805.355101-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..7a3e8fa3c191 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,6 +422,15 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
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
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
@@ -436,17 +445,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +497,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

