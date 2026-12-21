Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=GKYCbRJmD/gdpUvVGzOynmKgvVblnE5J/VvVSLEezCKis3lusC+ARJ3psxUqnb62fIEB
	 wBJCf9Nsol7urSKlscmtMmCeMs5CuJ4DPmwxEvYOqq0r5trIC5RULR9vRIyCZbVFxYhxc
	 CDSLJYjTq2n/qoS/ELxbh3ij5IrFCyRAfqgvQlL/+RRTOmz5vJGH2qxolebmMvwo5IzBw
	 3oyUfpCFdrFPMAQVfckrAVa56zrSiLeRHVca/jvl9wEMIBEcV4kLW93hX/VgfLhMKNFZF
	 9Tjg4VGN904kv2WXjz0PGfAQuC2ZAImywsFuQBK6cNsKTRiU8G8BMg2dZ13w7ImNIxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
	b=UA/5UgURM44H7JzUndjYfLLq3XifsfyIgDuQxS7Yzr4FpxdRGn2ExIxDTcnoleF6xUW3
	 EhexIHNMDgN9O/0Ksk3Zxetp3HI6cxGJtvNXS9iuKUoPtYXSlDp4T5v24KxxnY5X6x8Se
	 bZgDQJ03CLqaG1rdpOa9/Wa5hOSwDJfCQAz1xXUWXd/tlKqXD+bkdtfUp7RpozTDE/uKz
	 A2lKtyx59qACOoK/brvhkNQX2yxwDIzg8K27BYVZAbv87VFgKrKMFis9E9YCgGxrft7oo
	 7jVAIzQqzsWAJc3w2qMLXppKMwidZ1Ka0Qv3WgsjO2Ysc0cpgqT5bRYx+oxTe30Z1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY4raAsE;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EAC606A683
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EAC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY4raAsE
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92489d5040fso4456596d6.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816231; x=1798421031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
        b=lY4raAsE4NSLJdGAU6c79MmEBpQplnx1f/yOkl/rcPZVlCzhNKebcWGykydyuJwlXD
         2C8kJg5SIvlyJNvm5V0P0IJ3PEBQu1JdrXXCWQ14X8BU9puxKGS6KJq1tFSU7nd9pFyr
         lg1CIYF3eDc9Gm9hbSEDhVLgYA8WBIp4DtaMqPx5yOn0YweP6NQX4KN9Stp1d0zNGAcu
         zMixeyNFwS/tSYxw5+b1EZbZh9W38fLCYWn22OnRTMGSQozr72ypvcPWvX8zE7+FWAmN
         KUZk+ni8vjQUTC0Def3obL5+9252fM8N2x0xQcmbofNU6blTBRAodL3u1y//R7I2B5gk
         MVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816231; x=1798421031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
        b=LpaT1wmqv9ZA23goFz0KLWOSXCPS4x4g5lIiqBLhC9KQuNkBnQeBFjKvp/xNfS6bUq
         r3Yu0gp64F1hkhaBeQQUutcGspya/XNliSIBLTzapEPKFcbfViXLOyD9efhOmIam6Wg/
         kgRCaBMmIXc08vp2l5odhgw5ozRIMxcJ+szpWITTWbVFbIvv0CJYWjgWicKC9LyRte+7
         hG08ad5qvmBLLqtsXWjBGB07lf2SEZJgHp3gyYwUQb6qyOyM2h5YsLeqED8u4ytbAOrk
         e/sgtRIWHTVr2aVW/xEjAeMRWKEskdn8p2CQ8Xta1iyn6fH82dB1kWAypOEUxPSjLC3W
         r/vQ==
X-Forwarded-Encrypted: i=1; AL+hErGrvm2pYkuRRVK9ulGEIgkJW7vZqBCFVKRuXzPeR5T2gyWPJ5rKZfOR3s2wTS8ZZcbG5lp6s6u4Av4FNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9zyrcrmBGNxgPJUSIf25siFYvgI5S6wJYMGzMPcIi3vapOZVl
	5eTgsctBVIGNcgXr7/E9qsw+XHe3WMY802i2oqXGv/mblt92xSwLm/xx
X-Gm-Gg: AZFdTZcpF1vt7RJl/MkKSf8hID2T/f061sy58BnScFLPBRBjKWkcR7BEUwfID2EjCNM
	lNd7p1PU8v1nybeDa62cZFzYYnhBrvlLXOnkRKAkOzFpWAXPxu/mypfgqw+JG1j9N82ui2Mf9HC
	mQ1/cv/IJnikOL79rgBcyGON/iYNTWYxcTPhDNH/GZOTVANUEzW93sPC+MAHlYY5HvRYq16tKTD
	U1D5r41L96eTghrZOjFJKZXbfmKRqBf8tQ4Y67FyZDTTVl0LuSQvFiaLfKtLpRbol7gTNTyLqLp
	qcpsOGTx52j4JJbrE7FNS7kKvgXSlNOJxDHdb1QI228AjXaP4mCD+YjEGOjHV/Bwgjt3xODAQJf
	lQ+mTWt3aiXlAgyQqLXXMBmYIgRejVZw3Dmcvw2/7jyQyNCbs2eyY6/ZrEn87hKWndrk55+ox5O
	HqQvCoUL+wM4EQlkvSQBcRFt9eYlwxhD7MDBvlGUhY7vuhURwSv1gVFdrXydCH0AVR1YDrWKdEv
	T+IUxM3qVLNPY+zcvD0g+GzCW+v5u74nz8cvIMMTGMLD9ctmTy4ulLdMn0FSs79AxgQy7dhJjTA
	04+AZ8HnBrZq54YQ1Tt99jmyFfzmjMOO6Zis70IkYPtcRpaTEXbsEXwr07njsrcIl+NQ62deLvO
	Tq5beU6ipHoBskZ8Z3T+3h60e7QEJzA==
X-Received: by 2002:a05:6214:8627:b0:921:7f60:d54f with SMTP id 6a1803df08f44-9246eb9f4a6mr105459756d6.25.1797816230980;
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 3/5] slimbus: qcom-ngd-ctrl: Disable the interrupt before removing the NGD
Date: Mon, 21 Dec 2026 01:23:35 +0000
Message-ID: <20261221012340.24138-4-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The controller interrupt is a devm resource of the controller device,
so it is only freed after qcom_slim_ngd_ctrl_remove() has removed the
NGD device and thereby freed ctrl->ngd. qcom_slim_ngd_interrupt()
dereferences ctrl->ngd first thing, so an interrupt in this window
causes a NULL pointer dereference.

Disable the interrupt before removing the NGD device.

Found by static analysis.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 1f07d49bd..e34db60d4 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -157,6 +157,7 @@ struct qcom_slim_ngd_ctrl {
 	struct qcom_slim_ngd *ngd;
 	struct device *dev;
 	void __iomem *base;
+	int irq;
 	struct dma_chan *dma_rx_channel;
 	struct dma_chan	*dma_tx_channel;
 	struct qcom_slim_ngd_dma_desc rx_desc[QCOM_SLIM_NGD_DESC_NUM];
@@ -1695,6 +1696,7 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctrl->irq = irq;
 
 	ret = devm_request_irq(dev, irq, qcom_slim_ngd_interrupt,
 			       IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
@@ -1779,6 +1781,8 @@ static void qcom_slim_ngd_ctrl_remove(struct platform_device *pdev)
 	qcom_unregister_ssr_notifier(ctrl->notifier, &ctrl->nb);
 	cancel_work_sync(&ctrl->ngd_up_work);
 
+	/* The interrupt handler dereferences ctrl->ngd */
+	disable_irq(ctrl->irq);
 	qcom_slim_ngd_unregister(ctrl);
 
 	destroy_workqueue(ctrl->mwq);
-- 
2.34.1

