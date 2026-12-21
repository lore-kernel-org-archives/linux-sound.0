Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=Pa//AJ3bErMpYWTgjnq0H+t/cemkuv5ipag69g2FhXa7H8AWMn/2RgVbOurmDt375b/t
	 /Kg5ZM9+UgVTbOt3FrsVOzGtTnG14/lTf7Q10SM9572P9GVt0v8p4RQ5pFPfo4P1sLaBH
	 SEQLsOdGzxSqRZIA24l6lFA4PRsG3QVpqCqlc1DaLuBxX+FBytO7sGlewDj1QqRkbWXY4
	 BmhJXhIxuZAeF+6pP0KL+W3fFB1r7rs+eLU7esiS3VJbjE98ITZCLGyPGpzG+hcv3H6/C
	 txuMhLOG3ENUg5VXgVT0XxqnPQx/wSApTIAm9uQGtRvlQ8S+8yxu357QcCOgCwb4kBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
	b=TEfBC3L6nMbv8xa8LJtr1ezyf4BhlQP7Mkg0yDo9l/O78btNw9vMbpRshn1S2Rj+yhsi
	 REtjpEolEKEKBJUoCqx/+LkrbGzfH+kFUhuk6uUqjxooGrpnD8e39nudo1OVtS7rhB+t5
	 yw1xfdQ6sn7NwaUOG+DaDVuCbBdaEy0WZEzjTUoOLn6KnIoHolLCzTHwzv5M5uxzd3LAW
	 ihnEVXUr6agS8/Hvz7eT7OpyqNFlID8zRCkg/PYF5YaRdjnUeu0/on6ovB6G6/jd4UfwC
	 4BiCwMlin9efiUelYspZt0vNm24snW9nJPxFpdQ9wUBgEP+ts8RekRHb/ARpKe1ToBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84484606A687
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84484606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56081eabd66so2879931cf.2
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816231; x=1798421031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=r48XAuDNfjZuzXX50IJ81g2rR7dJNLYC3UjlnDaPO8RWfQ415DwItc0zj8XklZug1K
         UYYZoKUHqzypWIlcD1h+cLcA3uRcshb3WvsHNp4B9Xp4qYTzoOOwhzgdY73roQAcHeFn
         dBXlJRaeUCV9njDfVCaFQ7QX4Diaw02bgSWcScp7drl4CN82OMWSBPQbL0qEcYq64L1y
         1F8oOwaZnYLYc3HmHFK9LMr6l7njkY0iyPiKXSyWRBbaJQa2EuYrpSviUb29Y0iXkG3W
         +u4Ovi1MuJlBHV/dd4+meXTqBV1ePEg9U85oh85GJvX3sDdc4N8kAKtJvO2U/6kfzvMq
         +DRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816231; x=1798421031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=mVg9GEOLi4Mh2RTLm5nFI+G8MfYIUGss4+46FIekBRKNVAsfKWaGdLBEyoZSwczi7U
         WW7R11HYAn/W2xH3T6FJrSsiIP7obA+K3pFIO2VKN3TiMYwzQyRcwXunFz7tWTh8eP9S
         6SNRRc9YGD2UpEbXmGdJKXN0x77mvCaEo+dFBgOMjNjrYV1ayTiM9lucIbgPFOC+qUL2
         xzk7LdLirSuOzLEC9ZZfZbaPb8DA422Tc9/9B8vHYgzRvR+jsw5wYoefPScRkqr9qfEm
         66+MmL2siIASbmIRNKOIEayFiYh9MBWhQVnlf+BpoVgfvA0pdQDNfDgMYdJCXRV5cgKX
         +TPg==
X-Forwarded-Encrypted: i=1; AL+hErE1uW7IVjbGFflhMvqvD6crJ0Hm5IlhTOk3wAJfZ/6OUAaxO/n17d7e4rS1zDRCl8KaPhzErAeBEF0tUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjCFcqE9WBHloyKhHfPaXfyW1QYnkt2/8M3zMlUcrCeVi6BRfs
	GC/sUk1tj9RYNzGFWSK/JNH5/1huteZ5Yt/USxKkhbwkiET3Y0F8LXHDp8KvtA==
X-Gm-Gg: AZFdTZdWzmagtlHrbom2+7oyYe3JgX0evykUTRuSMBnr+kHDQRu18dZcHan6o+/v9WF
	0QbSHHCgUHuQlrG1mohbHv/k01xlKYV9gmuCpgzz1R5Kru2HZo3t3sA6V4QVJUJ+pdIEsf+b5QP
	GUneHaWLGFD+h+6OF+u8gONW00n2+DnRAhkPXAmgV0kBvWFpYnsusZtLy2LcksjOwerKIycjpVa
	3NaqQJ+1Bf/GMv2PBPErm3ZO0c/JVKGjNHKgYIThTpiAul5ZQJjsgBZDqddAjuSlIzcOyRjuv6M
	97ECjH+V7teoZcTTU1bVovVQF5OGE4ytU7B1KYwO9EOen9KfOk03hvZepRElPM0UZbQk0aeh1qv
	qkYxe9figyMNVwwaFqCaVxSiGef0IwiHh8p2OumiOCCCVzD5QjGbMxrlHLMoMEzBypd0kw8OlMk
	eeVVrRCpJZcaOZJMF8axGX4J15nNUp5HFLB60GngAsQIHDXEMBWYHWGVON5GWoP82pR0jgTylt8
	lpU8BygV+PoPRH9CTT4gJZFHDWENQKIqCD7W/Nip36V99DMmeqcF4g5PJ9pjsMCp2z+21izmdm/
	aC9hwYNuuG1LBWLxR2RhxfKYS3JJ5ZTYq9NKCCcSrTUckif0Lz/clsCzsNo3npkeQq0joWWwmUN
	bT8qymeJmO7JBqPPXrb42jXh3kRJnnjTwHALUlWgMlG3H2ZH5AqQ=
X-Received: by 2002:a05:622a:13cd:b0:560:7442:4c8d with SMTP id d75a77b69052e-56074424e42mr72088251cf.7.1797816231644;
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM
Date: Mon, 21 Dec 2026 01:23:36 +0000
Message-ID: <20261221012340.24138-5-gyf161023@gmail.com>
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

On an SSR/PDR "down" notification, pm_runtime_get_noresume() does not
wait for a runtime suspend or resume that is already running, and
ngd_up_work calls qcom_slim_ngd_runtime_resume() directly. Only
qcom_slim_ngd_down() takes ssr_lock; the DOWN state update and
qcom_slim_ngd_exit_dma() are done outside it. A concurrent callback
can then use the freed QMI handle, release the DMA channels a second
time, or overwrite DOWN, so the next "down" notification repeats the
teardown.

Wait for running runtime PM callbacks with pm_runtime_barrier(), and do
the state check, the state update and the whole teardown under
ssr_lock.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index e34db60d4..317473c1a 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1528,9 +1528,18 @@ MODULE_DEVICE_TABLE(of, qcom_slim_ngd_dt_match);
 static void qcom_slim_ngd_down(struct qcom_slim_ngd_ctrl *ctrl)
 {
 	mutex_lock(&ctrl->ssr_lock);
+	if (ctrl->state == QCOM_SLIM_NGD_CTRL_DOWN)
+		goto out;
+
+	pm_runtime_get_noresume(ctrl->ctrl.dev);
+	/* Wait for runtime PM callbacks running through the PM core */
+	pm_runtime_barrier(ctrl->ctrl.dev);
+	ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
 	device_for_each_child(ctrl->ctrl.dev, NULL,
 			      qcom_slim_ngd_update_device_status);
 	qcom_slim_ngd_enable(ctrl, false);
+	qcom_slim_ngd_exit_dma(ctrl);
+out:
 	mutex_unlock(&ctrl->ssr_lock);
 }
 
@@ -1558,12 +1567,7 @@ static int qcom_slim_ngd_ssr_pdr_notify(struct qcom_slim_ngd_ctrl *ctrl,
 	switch (action) {
 	case QCOM_SSR_BEFORE_SHUTDOWN:
 	case SERVREG_SERVICE_STATE_DOWN:
-		if (ctrl->state != QCOM_SLIM_NGD_CTRL_DOWN) {
-			pm_runtime_get_noresume(ctrl->ctrl.dev);
-			ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
-			qcom_slim_ngd_down(ctrl);
-			qcom_slim_ngd_exit_dma(ctrl);
-		}
+		qcom_slim_ngd_down(ctrl);
 		break;
 	case QCOM_SSR_AFTER_POWERUP:
 	case SERVREG_SERVICE_STATE_UP:
-- 
2.34.1

