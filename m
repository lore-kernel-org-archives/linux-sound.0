Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137443;
	b=m8i10qjoCbN+oOy+1CVzv9wglUgFrmNG9faHcElB2m/owrBk2YZvH+jgiSd6LTM5Gauu
	 HmrUXS+dJA27FDWz2eyfCjGkeD6LHYMJBxxPMd2G5Q0TFumdqchA+6JAA/b2MO8IuDw6I
	 5JvK+S9NPcsLrAX1yr4b6Q29r2tiT+nLu8qO+KF23/GJ1GCvBAR+nvEKn1nXnC90rNQQP
	 w21WfUQNEd7pkiJSpNCDVV0R/xkitcOlN9xEmKjRe9zK8CfjH1aITwc7mqcw47pdUWD7d
	 yfQfV+3z6QpAJlEBerOdSCN7ZHZ+fcDG1THD1cp6RgA+R2Vi9zEndzCd1DJZkvq1fOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=aTBY0DVLXKhdPA557y6mS8mIKRBNxtvVv9s8ZHFv3yE=;
	b=iyTjkWxRvicp7s3Y26Hcagr0qjuKNbhX7RPiRlFfz0lhtGGN+AU+sr8C73yoczT07Lx2
	 R7MA8mXcqRFywqzkVg3itArbVt0llfuKOEquQbXzKPVOwZ3Vsp5a2wsLH9lmueF5AU+3q
	 nGVIeNiufXfAQainuAE88pCZg/cXLA5ijJ/G3d2zKqKg8/NrV057pfMqI+kqvHFXNP/2/
	 NQd83oz5nMiQfg7LLJYgvx+ITZnx5aOhobhOgOr5GT2HyMOJ9oxRSfG8iKS/bnVZqQjSn
	 lhKOoN8ij2mBYWzct8NZ9/x9i+WWFqSlFbbhIUXZvQdyUJb10hGHpfv50QPWY5SHXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JnF1W2g0;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45476606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 15:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45476606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JnF1W2g0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=aT
	BY0DVLXKhdPA557y6mS8mIKRBNxtvVv9s8ZHFv3yE=; b=JnF1W2g0IgR6afQSz8
	JMUwl9aDZ5iGTCnIfu/f25VJ4QayXLqN2SGhBMktXkN9XMFQx5qs9qG/Wm9h+HVa
	54PQoCig/s/09/Bx7uSlI8UkVhd9/8dxKzf3Mpjc+L9jcR3lQLtP/cZCBbCdjgh9
	8s7YvGTC4wvmrGcv71yaSM1qI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCXnySf4Q5rrk2zLg--.20639S2;
	Tue, 01 Dec 2026 23:02:57 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: Vijendar.Mukunda@amd.com,
	venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	superm1@kernel.org,
	fanwu01@zju.edu.cn,
	simont@opensource.cirrus.com,
	kees+treewide@kernel.org
Cc: linux-sound@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] ASoC: amd: ps: Release child devices if machine registration fails
Date: Tue,  1 Dec 2026 23:02:53 +0800
Message-Id: <20261201150253.3509574-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCXnySf4Q5rrk2zLg--.20639S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw17Wr43uFy3GFW3Cr47CFg_yoW8ArW5pa
	95Ga98Kry0qrWj9w45XF4DXF9rCFW293yrAF48K34UG34kGryvgFWrJFy0v3W8CrWkG3WY
	qr95ta1DZr4YvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piMKZJUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QH+bWsO4aEyNAAA3c

create_acp63_platform_devs() can register PDM and SoundWire child
devices. If the subsequent machine registration fails, the probe
error path deinitializes the hardware without unregistering these
devices.

Disable hardware interrupts and free the IRQ before unregistering
the child devices to prevent interrupt handlers from accessing
released resources. Then deinitialize the hardware.

Fixes: bbf3e6145ea0 ("ASoC: amd: ps: add machine select and register code")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 sound/soc/amd/ps/pci-ps.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/amd/ps/pci-ps.c b/sound/soc/amd/ps/pci-ps.c
index cf009e25307e..7490bf253537 100644
--- a/sound/soc/amd/ps/pci-ps.c
+++ b/sound/soc/amd/ps/pci-ps.c
@@ -669,7 +669,7 @@ static int snd_acp63_probe(struct pci_dev *pci,
 	ret = acp63_machine_register(&pci->dev);
 	if (ret) {
 		dev_err(&pci->dev, "ACP machine register failed\n");
-		goto de_init;
+		goto unregister_platform_devs;
 	}
 skip_pdev_creation:
 	device_set_wakeup_enable(&pci->dev, true);
@@ -678,6 +678,13 @@ static int snd_acp63_probe(struct pci_dev *pci,
 	pm_runtime_put_noidle(&pci->dev);
 	pm_runtime_allow(&pci->dev);
 	return 0;
+unregister_platform_devs:
+	acp_hw_disable_interrupts(adata);
+	devm_free_irq(&pci->dev, pci->irq, adata);
+	amd_sdw_exit(adata);
+	platform_device_unregister(adata->sdw_dma_dev);
+	platform_device_unregister(adata->dmic_codec_dev);
+	platform_device_unregister(adata->pdm_dev);
 de_init:
 	if (acp_hw_deinit(adata, &pci->dev))
 		dev_err(&pci->dev, "ACP de-init failed\n");
-- 
2.25.1

