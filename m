Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816233;
	b=0U2wjmPHSQ3wVZiJyvxO6yY0X9sA7izYmZ2s3lb7ld/TIVoG/WFwh/KrQSDOe+GyjAlw
	 Po1owzBI11CbcMU/vZyse0/1kC9vO6ujEjUNiVFTglRAjPg0Hz1Gt6u3fgidIrjd8FOtU
	 7bhpFCtou4mlDOiR89/U/hzCXUe04yfza7UecjmlmaePvMJUhu+vFtKyEohq/Ycmi5Ro0
	 f8LS8onTmkrPsGz7UTsQh/Pc1/ei4WFdtoeMj4l4OKHZ9ZwsyMoDPxhYSygc3zrpMX+AH
	 I4S06gqYVWePnTsyuejcjwTA6w16sTmdpMj9sB8xIwhFaJkj9zcawjwT+Gcdya1nIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
	b=YBrWfLeh/WCqNOBCjmsDV6d+0EekSVPZusw2bt6DclyIJycx+49iSKKUjE30QzT/Bchq
	 w+yiz9xkd6WZrfhRzEj+RqI62b5JJbqdnA3IpC1QHf5XGNsNUhRanpO83c0mnM1uIT33M
	 r7XXCH58sGIgckhPi1Qr9mQ1i1XD6n3AsacWRWokOfGmSfUlWEjLibMnC00B2RoSPrmL2
	 vb/xhhF78i10zUur4I6VFNyIfp50pVovClqWv4+bCNK5qGmGDvJ8kzCsEk1MpdzW1Zck1
	 LR8SSPywMUpUdQsLTs0CLwP7UV5rX25uXifzGms67GFFXNzV3GF4TEjzDrgWnyulKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS5fbpWn;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1722B606A32F
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1722B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS5fbpWn
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9215934a14cso44716196d6.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816232; x=1798421032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
        b=DS5fbpWnCBILDaZfS8nXayMxaTRt0XKfhb53WXYml6V0VVkOgDA+muGjjYdNrxa+2D
         wuwflcAOl/13vx2d4Ix6HIhx7qT12vvmu5X4lXiIpHTF6m1/LrTLbXg5EHJnMZw7ArJm
         wrnT1c5hxnRAQ9aDxQoo0YpHxEz0K+M0svk4bai/ktsqRGJyiQtfVsnD6QQW9T1Q6iOZ
         DxwJ25GzpUuKTzoK3jQv+/P+SyrJ21TEwNz69+5O/IUFA/5Tdi2/yZjXEk1zeC49pI0r
         xg9pYMp7wAjv1kuOTau1GoTWsqJ7VCk30RqtG8H1nkd3CZyZM6x1fs0J+iUOb0z7DrdP
         xRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816232; x=1798421032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
        b=plBki1atU/nB1jupdtXPKRJQfr0Bd7PM6OnnHZ969qETGOs59WEmhsTi/mDvsrwo0Q
         2InCJJAZcS/d0fsdU7xPS/q2OV3q66OKxWtHXQO7qFk63gZBhznVik12U8t8Rm2lYNCh
         /BvmC+SgxM6vo/1O1DAwV8AlMhRDW8RMHiifd/ui0coo9deHSYFhPZQnI4imeGppO/6i
         AwRsbxJW3guotwW4QdP6TST7MnR7JLET/J9a0enLMTTZBVsrh81CWxwcPC/JKn30qkyD
         8UpVisPaJQ5CL0I4N0+46u+l2aY4Voyvw+fIyEY1qWM8RUcBZvb89u5TDyxBP9eeruSH
         /O3Q==
X-Forwarded-Encrypted: i=1; AL+hErHZ46/kMfTWqiMP24QjolniuzYxJL6KQjawvg6dLgFQn2FEd4tBpy2LveNeZwsLUo/8FcriTymxRK+qRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SSDni1POGr8hmtcULBsZ5aMmSmbKimIt/vGAXvv26/hfv1cr
	RCph39xlU+IViOdP7zC4cLEty0vvqVI8CkcauY9bZ5iq/s+LZzYYTXZ5
X-Gm-Gg: AZFdTZcEdPWT4a7KCg0512jRUTvg8TJOLnnNrv+fC0hc5XoJulz72ur3F0kYaZV6DFd
	OqT+ndatoxt996zY2c6u0qgO2H42cZJV15zJ12S+ItlmE35EyGRVs56x0oyxt9cpaFdsGzgHKM8
	1564mhJbXEFX2ZOkv5lTKuQUC5FbCXDi6+4/7i+zgukaC0cTFmdXiT/jtvYYeBR3kv5Z0bbD0Cn
	qVYCQhstjsPX+u0zzQsYy92JMAxRN31irzgfZf0DmnszA7gFTehIi16SQULrxOXp2P4uLOkKleg
	NgSBGT+PLUl3eB6ezaCalQ9tjApz4CkFGu4RbZP6fgGgbT/DcGemvPGebjd25lG1dGOm5ypL9Tf
	sUim+Ukw8r/j4DYBlcZ0+W9Su4sASJ3f0NVskHqjsAeNKEQpRFf2WNhBHoxj1DrfncJs55QdcIg
	ktocRRNdue/ZQfCJv6jSbhjUp5/q4M5sBU64aCZW4qn2qyzAE2avKz41XijS4ISbetVPdeLMoh9
	pwb51rlm9Qfn8HJM6Q7mqOnGNbkJAfNn7q3Du0ZVD4+p8UgheuStnlo/fp6rq5qVRaq0Uv4lKOH
	/MWrQa19s1t8nazG1RruKqsH/SACme+w+mbjWiJesfJ21uFZNPCTok6J8Ts6VgeDcu6n/b09KUS
	8iqF5jzTbOeShgJ53t/tcyaweFQRw6ILOYJhZMk/axcu8dXvHrw0=
X-Received: by 2002:ad4:5c8b:0:b0:924:81f0:39c3 with SMTP id 6a1803df08f44-92481f03ac5mr70042706d6.47.1797816232150;
        Sun, 20 Dec 2026 17:23:52 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 5/5] slimbus: qcom-ngd-ctrl: Serialize system sleep with SSR/PDR handling
Date: Mon, 21 Dec 2026 01:23:37 +0000
Message-ID: <20261221012340.24138-6-gyf161023@gmail.com>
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

The system sleep callbacks call the runtime PM callbacks directly
through pm_runtime_force_suspend() and pm_runtime_force_resume(), and
take no driver lock. ngd_up_work runs on the non-freezable system
workqueue and, once runtime PM is disabled, calls
qcom_slim_ngd_runtime_resume() directly, so it can power the controller
up during system suspend while runtime PM considers it suspended. The
SSR/PDR "down" teardown can also run concurrently with the sleep
callbacks and release the DMA channels twice.

Queue ngd_up_work on system_freezable_wq, and take ssr_lock in the
system sleep callbacks.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 317473c1a..ea72f29a4 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1571,7 +1571,7 @@ static int qcom_slim_ngd_ssr_pdr_notify(struct qcom_slim_ngd_ctrl *ctrl,
 		break;
 	case QCOM_SSR_AFTER_POWERUP:
 	case SERVREG_SERVICE_STATE_UP:
-		schedule_work(&ctrl->ngd_up_work);
+		queue_work(system_freezable_wq, &ctrl->ngd_up_work);
 		break;
 	default:
 		break;
@@ -1834,9 +1834,33 @@ static int __maybe_unused qcom_slim_ngd_runtime_suspend(struct device *dev)
 	return ret;
 }
 
+static int __maybe_unused qcom_slim_ngd_suspend(struct device *dev)
+{
+	struct qcom_slim_ngd_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	/* Serialize against the SSR/PDR down teardown */
+	mutex_lock(&ctrl->ssr_lock);
+	ret = pm_runtime_force_suspend(dev);
+	mutex_unlock(&ctrl->ssr_lock);
+
+	return ret;
+}
+
+static int __maybe_unused qcom_slim_ngd_resume(struct device *dev)
+{
+	struct qcom_slim_ngd_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	mutex_lock(&ctrl->ssr_lock);
+	ret = pm_runtime_force_resume(dev);
+	mutex_unlock(&ctrl->ssr_lock);
+
+	return ret;
+}
+
 static const struct dev_pm_ops qcom_slim_ngd_dev_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	SET_SYSTEM_SLEEP_PM_OPS(qcom_slim_ngd_suspend, qcom_slim_ngd_resume)
 	SET_RUNTIME_PM_OPS(
 		qcom_slim_ngd_runtime_suspend,
 		qcom_slim_ngd_runtime_resume,
-- 
2.34.1

