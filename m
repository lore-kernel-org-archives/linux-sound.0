Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816231;
	b=KIPk8lyRw5p4XhMSC5XhAAql98DYBX1e4XPR4U0X5S3w3CEfmcoBT8VUVtoMoFlJRrCx
	 I1Ql37QbSlQemK8uHKYY+28fhxhiokspTNqIJ/007iGEUOLy/nm1kc+xWABrKkUjmq9Ly
	 BsZQnXPkkEXVchHvuO/yuI3psacoNKpe7I8ax7n0XJ6lrTLd7k+hAmfLxPLtCvyVkhMf1
	 V0vfgFHXvcpFZTLzLBwGx8UotjHjODGhtNjEL6yIydUQQIr9f0If5RLwGmy40ADGfi4yE
	 FCnGn6v3B7874XCpKgrA5TX92+F5//fjzHK+YD5TYBPg5dBLrbCF7cjJOGiZPG+DG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
	b=tEVm53WdKESWsOQtph6eWpg1eSN/ubZp6LuV07GSxdi6MQUJY/RTsI2hk9x+JHA034NC
	 hbSBKOXloDnvYTdLh0wMHU9FQUvWWJE7WXic5+U7eVeFFTYkmcnimVsyotRRhTLMpBh15
	 aKJ1+Nlb9ki8tWAY/wGZTKNFHDXZp/uj5XDHE5DTFfTrFUqvmvWhQi6QUjiI+2jXFAKiD
	 1/0ZdRnjb8tfFGQU9xLRWIAMG+El6Y+yfWMvEe+6jkzJ1WeuEvPgxUwIKe3bCzbsus/b3
	 rf852TndIppCIRQsGEsVd47EeNEIl2A4xUGifESDgCkxQq5rJPXK2ayWbVFJCZe3QAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7F0606A33E
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7F0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924912b2c25so2922586d6.2
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=ZMisrIyrXX27lNm5kgs6AJ4zoC+yKl2W2cpJXgazJVVYcVz/9NZQher/vu31SnLIpV
         5eBvRShN0Rgain05U0hIhygCWrGtHxkkOdCBf/F1bIhyBeGOLiCa8mdCy+Z4gmUdQKlr
         7SQg9SoZsQGBTXIBM1DY4iDf2w9Xnx3ve0RfSRm8Wqu1xXjUJ3hBxbrjJLB5dY3mXP43
         YN3cGBYaQS0l2KximfJVjmhQ8X6MAEpU7k8jplu3ezJooDqR/ESm0s+MjhWyAe1lGSC4
         VuNdq9J024dGP/jDcpBlHt//Hxo/EjOglTWG5VEMDCmv9q01IRSzoBB0H4IiCQAsdHU1
         25wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=ODvk3fZ8+fRef+cxvdvRj83gDKMnc7CRXhhbgJq13EFkAKsCv6Sp4pKUjtDEXh7lK/
         Xc0ISUS3rbi9m+ROKP2Ur2r6TeRj0yqjAZXRflMlDEqwcNC6+IyMyFOORJgsel7JF51v
         +jggvlHlW8gn+beHJRPUd66UXWgz1VXMgO3QuXkz8Ycxq4Lpi2xNN67CPNnFyj3DSwLk
         lqMASX6XHb9umhlKQKasbo+5noesl++6pRrSK/DuYt01TujPhnLEvIx4tOTuFfQCVVF9
         mSdQ5vNE58FxtFb8lELnLm/q4tc/StfIk271UDvUIFknZznjH3BVkR8HixGzcWHRuaj/
         /PxA==
X-Forwarded-Encrypted: i=1; AL+hErGiUfcRe/MoR2GrUxzRBTu05Ptxra7yUteikCpwRlTwCDo/lqdOU9VT+oyOZrBIJTaJQcz1I0T30/polA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgFjq8mhezUCyYbLwTN3an6HRAJNHj0X3Rsjub3C/xNkr2gUYe
	xmXsUoglXaTNE7dzU3IWLiDjQ2WLSJI6SVld0WhNyye8cBLxN5E0YUi5
X-Gm-Gg: AZFdTZdeCgl0KT0J0mraXqIhFI073rKkOP+t1XtMzQinJ8QvxmiVuF+sZuoGzZbUEoW
	aXw1rbC4+P2TIk87GZ2Vqey4j/pci+zdp+5QsUnjViHBPo26Utu4qubmRtbbSzXjLWn0ZKPPkDz
	/uqxgIQFkCjmFq/F4jgqSMpVITIRQ33lHxEPmCe5hpNmpTW6G1NGfiX1UuIiZu9uz0BA/LHMjyg
	iD/3Qp02KtwEF0nOh+EU2lG4N4LNKp/V/ewbV4cv88uEmCZyMvMTRJmA3Ob3DHTEgOncUkLa+02
	V5vzIKXBxzYZdz+2Vn6fE0zqQ+0Q/HQwushr/yn8yvZXnCTvoH01vopw6SWUX6Cl6wyiCweOn2t
	cGDPDX6rA23MbSK3cQ9hK2boNXcqF8pm91xXRiALQFunGtj+AMMCTUm7cfeYWDD6oHBgVuIlMd9
	wIME1xdblW43XhzI+HERoscXfqS44iucjic307CCoEsiOBIR/TnrC3hTSCL6QEEbi065nKCaekd
	CnejMIzR2sM26vW5+u/n4EjPn4AQwOxSB2V23uvXyAAjLuZqUlotj2jRM4/7Z11xhbAwy9l2Eb4
	b30ir6kJZZKJjtGj8xic8orPuVHDC8aMM8yvuUMJUR5gBPtR1PjFb6kYH+eyV7b25i1zzi9U+8E
	sfJesF1Ng7+ZnBBtbxFffyacYSEdDF6LMlvnNDAqUwgrTRJ/uB0s=
X-Received: by 2002:a05:6214:3202:b0:924:948e:9dcd with SMTP id 6a1803df08f44-924948eaaf0mr9695486d6.31.1797816230475;
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/5] slimbus: qcom-ngd-ctrl: Cancel ngd_up_work before removing the NGD
Date: Mon, 21 Dec 2026 01:23:34 +0000
Message-ID: <20261221012340.24138-3-gyf161023@gmail.com>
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

ngd_up_work is never cancelled, so qcom_slim_ngd_up_worker() can still
run after qcom_slim_ngd_ctrl_remove() has removed the NGD device, which
frees ctrl->ngd, and after ctrl itself or the module is gone. The probe
error path also removes the NGD device before releasing the PDR handle,
so a PDR callback can still run against it.

Cancel the work once the notifiers are unregistered. In the probe error
path, release the PDR handle and cancel the work before removing the
NGD device.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Fixes: 2a9d50e9ea40 ("slimbus: qcom-ngd-ctrl: Register callbacks after creating the ngd")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index bfd7084c8..1f07d49bd 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1758,7 +1758,11 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	return 0;
 
 err_unregister_ngd:
+	/* PDR callbacks may already be running and use the NGD */
+	pdr_handle_release(ctrl->pdr);
+	cancel_work_sync(&ctrl->ngd_up_work);
 	qcom_slim_ngd_unregister(ctrl);
+	goto err_destroy_mwq;
 err_pdr_release:
 	pdr_handle_release(ctrl->pdr);
 err_destroy_mwq:
@@ -1773,6 +1777,7 @@ static void qcom_slim_ngd_ctrl_remove(struct platform_device *pdev)
 
 	pdr_handle_release(ctrl->pdr);
 	qcom_unregister_ssr_notifier(ctrl->notifier, &ctrl->nb);
+	cancel_work_sync(&ctrl->ngd_up_work);
 
 	qcom_slim_ngd_unregister(ctrl);
 
-- 
2.34.1

